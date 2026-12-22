# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-22 07:41 MST on **fluffy**

Transcendental math: **scalar default**

**8813 benchmark measurements** · **4405 NumPy comparisons**

nvarray faster than NumPy: **4215/4405**
Output reuse at or above 2.0× NumPy: **816/1070**
Median nvarray vs NumPy: **2.66× faster** · Average nvarray vs NumPy: **3.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,833.3 | 66,133.3 | 13.68× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 2,437.5 | 20,787.5 | 8.53× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,009.1 | 9,218.3 | 4.59× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 10,950.0 | 4.21× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 937,800.0 | 3,454,099.7 | 3.68× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 5,987.5 | 20,775.0 | 3.47× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 6,012.5 | 20,775.0 | 3.46× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 15,566.7 | 52,333.3 | 3.36× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,069,400.0 | 3,411,899.3 | 3.19× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 21,567.0 | 63,033.3 | 2.92× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 21,666.7 | 63,066.7 | 2.91× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 21,766.7 | 63,066.7 | 2.90× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 982,733.0 | 2,758,733.0 | 2.81× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,666.7 | 7,019.0 | 2.63× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 1,277,566.7 | 3,253,466.0 | 2.55× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,433.3 | 48,933.3 | 2.52× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,633.3 | 48,900.0 | 2.49× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,733.3 | 49,033.3 | 2.48× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,733.3 | 48,833.3 | 2.47× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 15,566.7 | 37,933.3 | 2.44× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 45,333.3 | 106,366.7 | 2.35× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 45,533.3 | 106,466.3 | 2.34× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,090.5 | 6,628.6 | 2.14× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 315.5 | 674.3 | 2.14× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,166.7 | 6,600.0 | 2.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 6,657.1 | 13,800.0 | 2.07× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 8,900.0 | 18,262.6 | 2.05× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 8,900.0 | 18,262.5 | 2.05× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,223.8 | 6,609.5 | 2.05× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 4,545.5 | 9,272.7 | 2.04× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 4,572.7 | 9,272.7 | 2.03× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 4,554.5 | 9,218.2 | 2.02× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,338.1 | 6,580.9 | 1.97× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,666.7 | 5,219.1 | 1.96× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 350.0 | 680.0 | 1.94× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,615.8 | 3,108.8 | 1.92× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 27,160.0 | 51,450.1 | 1.89× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,433.3 | 102,900.0 | 1.82× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 36,500.0 | 66,466.7 | 1.82× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 34,767.0 | 63,233.3 | 1.82× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,566.7 | 102,866.7 | 1.82× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,600.0 | 102,866.7 | 1.82× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,633.3 | 102,800.0 | 1.82× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 34,966.7 | 63,233.7 | 1.81× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 6,714.3 | 12,071.4 | 1.80× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 28,280.0 | 50,675.0 | 1.79× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,366.7 | 34,499.7 | 1.78× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 37,833.3 | 66,933.7 | 1.77× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,500.0 | 34,466.7 | 1.77× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 37,700.0 | 66,600.0 | 1.77× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,533.3 | 34,433.3 | 1.76× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,666.7 | 34,400.0 | 1.75× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 38,300.0 | 65,866.7 | 1.72× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,166.7 | 99,200.0 | 1.71× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,100.0 | 13,514.3 | 1.67× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,085.7 | 13,485.7 | 1.67× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,142.9 | 13,500.0 | 1.66× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,257.1 | 13,471.4 | 1.63× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,242.9 | 13,400.0 | 1.63× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 56,400.0 | 88,500.0 | 1.57× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 56,533.3 | 88,433.3 | 1.56× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,066.7 | 4,795.2 | 1.56× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 56,633.3 | 88,433.3 | 1.56× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,128.6 | 4,795.2 | 1.53× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 24,900.3 | 38,066.7 | 1.53× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 23,333.3 | 35,667.0 | 1.53× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,870.0 | 5,860.0 | 1.51× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 21,666.7 | 32,533.3 | 1.50× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,200.0 | 4,776.2 | 1.49× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 21,967.0 | 32,533.3 | 1.48× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,000.0 | 11,714.3 | 1.46× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,043.0 | 11,700.0 | 1.45× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 2,161.4 | 3,136.8 | 1.45× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,285.7 | 4,742.9 | 1.44× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 2,175.4 | 3,138.6 | 1.44× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 71,320.0 | 102,760.0 | 1.44× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,157.1 | 11,685.7 | 1.43× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 6,581.8 | 9,318.2 | 1.42× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 6,609.1 | 9,327.3 | 1.41× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 27,800.0 | 39,200.0 | 1.41× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 26,333.3 | 37,100.0 | 1.41× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 6,636.4 | 9,345.5 | 1.41× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 6,672.7 | 9,363.6 | 1.40× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 6,636.4 | 9,281.8 | 1.40× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 6,654.5 | 9,290.9 | 1.40× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 24,680.0 | 33,780.0 | 1.37× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 63.6 | 85.0 | 1.34× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 64.1 | 84.6 | 1.32× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 694.9 | 843.4 | 1.21× slower |
| stack: rank 2, bool, contiguous, axis=2 **NumPy wins** | 4,097 × 3 | 6,012.5 | 7,250.0 | 1.21× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 85,040.0 | 102,500.0 | 1.21× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 718.0 | 865.2 | 1.21× slower |
| Arguments: identity dtype **NumPy wins** | 512 × 512, int64 | 19,765.0 | 23,800.0 | 1.20× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 76,966.7 | 90,800.0 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 77,133.3 | 90,933.3 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 77,933.3 | 91,833.3 | 1.18× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 26,266.7 | 30,833.3 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 26,233.3 | 30,733.3 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 26,233.3 | 30,733.3 | 1.17× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,056.5 | 15,238.8 | 1.17× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 257,300.0 | 298,166.7 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,271.4 | 11,871.4 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 11,871.4 | 1.15× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 11,857.1 | 1.15× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 344,679.8 | 397,280.0 | 1.15× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 566.0 | 652.0 | 1.15× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 5,181.8 | 5,954.5 | 1.15× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 409.2 | 469.0 | 1.15× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 29,420.0 | 33,660.0 | 1.14× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 5,172.7 | 5,890.9 | 1.14× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 2,486.0 | 2,800.0 | 1.13× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 20,140.0 | 22,539.8 | 1.12× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 3,838.1 | 4,295.2 | 1.12× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 2,636.8 | 2,943.9 | 1.12× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 3,852.4 | 4,300.0 | 1.12× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 3,852.4 | 4,300.0 | 1.12× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 523,600.0 | 583,333.3 | 1.11× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,232.5 | 4,655.0 | 1.10× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 576 × 3 × 5 | 4,509.1 | 4,918.2 | 1.09× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 2 × 3 × 3 | 731,619.8 | 796,919.8 | 1.09× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 620.0 | 670.0 | 1.08× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 4,554.5 | 4,890.9 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 76,966.7 | 82,366.7 | 1.07× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,300.0 | 4,575.0 | 1.06× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 14,733.3 | 15,600.0 | 1.06× slower |
| concatenate: rank 4, int64, reversed, axis=2 **NumPy wins** | 35,937 × 2 × 3 × 3 | 924,979.8 | 976,900.0 | 1.06× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 6,787.5 | 7,162.6 | 1.06× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 517,200.0 | 543,500.0 | 1.05× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,032.5 | 1,085.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 90,100.0 | 94,666.7 | 1.05× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 77,000.0 | 80,266.7 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 76,933.3 | 79,966.7 | 1.04× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,427.7 | 8,749.2 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 26,233.3 | 27,166.7 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 26,300.0 | 27,200.0 | 1.03× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 503,600.0 | 520,800.0 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,166.7 | 92,066.6 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,146.9 | 11,460.2 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 10,557.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.2 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,133.0 | 91,466.7 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 88,800.0 | 91,100.0 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,133.3 | 91,133.3 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,300.0 | 10,528.6 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,233.3 | 30,900.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,066.3 | 90,833.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,266.7 | 30,866.7 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,300.0 | 30,866.7 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,366.7 | 30,933.3 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,233.3 | 90,833.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,333.3 | 30,866.7 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,828.6 | 12,028.6 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,466.7 | 19,766.7 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,400.0 | 30,866.7 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,400.0 | 30,866.6 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.7 | 68.7 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,466.7 | 30,866.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,966.7 | 91,000.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,566.7 | 30,900.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,900.0 | 12,028.6 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,466.7 | 19,666.7 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,533.3 | 30,833.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,533.3 | 30,833.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,900.0 | 12,014.3 | 1.01× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 14,700.0 | 14,833.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 3,823.8 | 3,857.1 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 90,066.7 | 90,833.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 90,400.0 | 91,133.3 | 1.01× slower |
| concatenate: rank 4, float64, reversed, axis=2 **NumPy wins** | 35,937 × 2 × 3 × 3 | 891,980.0 | 899,080.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,566.7 | 19,700.0 | 1.01× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 215,020.2 | 216,480.2 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,633.3 | 30,833.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 90,366.7 | 90,933.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 3,842.9 | 3,866.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,914.3 | 11,985.7 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,366.7 | 4,390.5 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,366.7 | 4,390.5 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 91,500.0 | 91,966.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 10,328.6 | 1.00× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,971.4 | 12,014.3 | 1.00× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,415.0 | 9,440.5 | 1.00× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,957.1 | 11,985.9 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,985.7 | 12,014.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.7 | 53.7 | 1.00× slower |
| Arguments: ravel multi index order **NumPy wins** | 512 coordinates, F order | 3,190.0 | 3,195.0 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,000.0 | 12,014.3 | 1.00× slower |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 19,700.0 | 19,666.7 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,057.1 | 12,014.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 19,433.3 | 19,333.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,471.4 | 4,442.9 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 19,500.0 | 19,333.3 | 1.01× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 216,000.2 | 213,880.2 | 1.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 26,233.3 | 25,966.7 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,350.0 | 13,200.0 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,114.3 | 11,971.4 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 19,500.0 | 19,266.7 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,114.3 | 11,942.9 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,142.9 | 11,957.1 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,419.0 | 4,347.6 | 1.02× faster |
| Array method: tolist | 3 elements | 128.8 | 126.7 | 1.02× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 255,766.7 | 251,433.3 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,090.7 | 10,900.2 | 1.02× faster |
| minimum | 35,937 × 1, float64 | 9,043.2 | 8,886.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,433.3 | 4,347.6 | 1.02× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 263,233.3 | 258,133.0 | 1.02× faster |
| Array method: tolist | 1,024 elements | 16,838.5 | 16,498.0 | 1.02× faster |
| log10 | 1,024 elements | 5,277.2 | 5,169.5 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| sinh | 1,024 elements | 6,455.5 | 6,316.7 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,528.6 | 4,423.9 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,629.0 | 10,381.3 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 19,733.3 | 19,266.7 | 1.02× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,497.0 | 5,362.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,200.3 | 6,043.8 | 1.03× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 8,912.5 | 8,687.5 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,615.3 | 7,422.0 | 1.03× faster |
| arcsin | 1,024 elements | 4,376.5 | 4,262.0 | 1.03× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 8,900.0 | 8,662.5 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,800.0 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,908.7 | 9,623.2 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,100.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,828.6 | 3,714.3 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,456.8 | 6,262.0 | 1.03× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 254,600.0 | 246,800.0 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,956.0 | 4,803.3 | 1.03× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 13,429.5 | 13,006.0 | 1.03× faster |
| arctan | 1,024 elements | 3,610.5 | 3,496.2 | 1.03× faster |
| arcsinh | 1,024 elements | 7,298.0 | 7,066.0 | 1.03× faster |
| Arguments: array copy | 8 × 3, float64 | 109.5 | 106.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,900.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,504.8 | 4,352.4 | 1.04× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,500.0 | 4,347.6 | 1.04× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.5 | 106.7 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,300.0 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,456.7 | 1,404.2 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,738.5 | 7,454.0 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,408.5 | 9,061.0 | 1.04× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,600.0 | 4,423.8 | 1.04× faster |
| arccos | 1,024 elements | 4,409.9 | 4,236.7 | 1.04× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,461.0 | 6,203.5 | 1.04× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,034.0 | 26,911.5 | 1.04× faster |
| log1p | 1,024 elements | 5,025.5 | 4,822.7 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,344.5 | 81,844.2 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,806.0 | 7,480.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,400.0 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,813.3 | 5,565.8 | 1.04× faster |
| expm1 | 1,024 elements | 3,998.5 | 3,826.5 | 1.04× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,486.5 | 7,141.5 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,414.0 | 69,972.5 | 1.05× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 955,299.8 | 910,160.0 | 1.05× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 1,000.0 | 1.05× faster |
| sin | 1,024 elements | 3,987.0 | 3,796.8 | 1.05× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 39,800.3 | 37,900.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 11,900.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 222.1 | 211.4 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,350.0 | 10,800.0 | 1.05× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,943.8 | 5,654.2 | 1.05× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,487.5 | 6,162.5 | 1.05× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 521,299.7 | 493,733.3 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 23,433.3 | 22,166.7 | 1.06× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 596,533.3 | 563,999.7 | 1.06× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,942.0 | 1,830.8 | 1.06× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,525.0 | 6,150.0 | 1.06× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 894,779.8 | 843,320.0 | 1.06× faster |
| cos | 1,024 elements | 4,454.1 | 4,196.9 | 1.06× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,969.0 | 1,853.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,000.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,595.2 | 4,319.0 | 1.06× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,924.0 | 5,553.0 | 1.07× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,962.0 | 1,839.0 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,614.3 | 4,319.0 | 1.07× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 23,900.0 | 22,366.7 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,225.8 | 10,495.7 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,384.5 | 5,967.0 | 1.07× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 814,300.0 | 760,680.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,300.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 3,000.0 | 2,800.0 | 1.07× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,538.0 | 4,230.0 | 1.07× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,133.3 | 40,166.7 | 1.07× faster |
| tan | 1,024 elements | 4,446.1 | 4,133.7 | 1.08× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,965.0 | 1,822.5 | 1.08× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,942.0 | 1,800.5 | 1.08× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,966.7 | 37,033.7 | 1.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,742.9 | 4,385.7 | 1.08× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,598.5 | 4,243.5 | 1.08× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,952.0 | 1,796.2 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 2,250.0 | 2,070.0 | 1.09× faster |
| Array method: transpose | 3 elements | 183.5 | 167.7 | 1.09× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 24,620.0 | 22,480.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 270.8 | 246.7 | 1.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,652,219.6 | 1,505,499.8 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 30,366.7 | 27,600.0 | 1.10× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,533.3 | 27,566.7 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,828.6 | 10,671.4 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 30,233.3 | 27,266.7 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,123.8 | 64,087.3 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,863.0 | 2,576.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,033.3 | 80,100.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 30,533.3 | 27,466.7 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,066.7 | 80,066.3 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 30,333.3 | 27,266.7 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,366.7 | 3,923.8 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,366.7 | 84,766.7 | 1.11× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 531,166.7 | 477,100.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,233.3 | 80,133.3 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 30,366.7 | 27,266.7 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,885.7 | 10,657.1 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,490.5 | 4,023.8 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,461.9 | 3,995.2 | 1.12× faster |
| Array method: tobytes | 3 elements | 97.4 | 87.2 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 11,900.0 | 10,642.9 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 91,433.3 | 81,766.7 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 30,433.3 | 27,200.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 30,533.3 | 27,266.7 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,942.9 | 10,643.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 30,666.6 | 27,266.7 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,971.4 | 10,642.9 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 90,166.7 | 80,033.3 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 30,700.0 | 27,233.3 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,106.0 | 51,543.7 | 1.13× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,862.0 | 2,533.0 | 1.13× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 27,433.3 | 24,266.7 | 1.13× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,690.9 | 4,145.5 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,028.6 | 10,628.6 | 1.13× faster |
| Array method: transpose | 1,024 elements | 182.5 | 161.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.0 | 200.3 | 1.13× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 518,233.3 | 456,899.7 | 1.13× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,709.1 | 4,145.5 | 1.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,528.6 | 3,985.7 | 1.14× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 492,300.0 | 433,200.0 | 1.14× faster |
| Arguments: ravel multi index modes | 8 elements | 681.7 | 599.0 | 1.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,452.4 | 3,909.5 | 1.14× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 30,792.5 | 27,020.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 92,766.3 | 81,233.4 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,142.9 | 10,628.6 | 1.14× faster |
| Array method: reshape | 1,024 elements | 173.4 | 151.8 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,100.0 | 10,585.7 | 1.14× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 46,033.3 | 40,266.7 | 1.14× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,649.5 | 6,682.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 88,900.0 | 77,466.7 | 1.15× faster |
| power | 1,024 elements | 6,830.3 | 5,916.4 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,500.0 | 3,890.5 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,371.4 | 3,776.2 | 1.16× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,800.0 | 8,462.6 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,814.3 | 10,200.0 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,581.0 | 3,952.4 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 89,100.0 | 76,733.3 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,233.3 | 26,033.3 | 1.16× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,144.5 | 1,846.5 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,167.3 | 8,734.0 | 1.16× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,359.0 | 1,166.5 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 30,333.3 | 26,033.3 | 1.17× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 510,079.8 | 437,760.0 | 1.17× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 294,640.0 | 252,620.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 93,700.0 | 80,300.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,885.7 | 10,185.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 89,400.0 | 76,533.3 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 212.5 | 181.5 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 89,966.7 | 76,800.0 | 1.17× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,850.0 | 8,400.0 | 1.17× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 415.5 | 354.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,090.5 | 2,633.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 11,957.1 | 10,185.7 | 1.17× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,875.0 | 8,400.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,428.6 | 3,761.9 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,085.7 | 2,619.0 | 1.18× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,062.6 | 8,525.0 | 1.18× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,020.5 | 4,250.0 | 1.18× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 42,566.7 | 36,033.3 | 1.18× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 355.0 | 300.0 | 1.18× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,533.3 | 32,533.3 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,227.5 | 1,036.0 | 1.18× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 38,600.0 | 32,533.7 | 1.19× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 38,566.7 | 32,500.0 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,600.0 | 32,500.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.0 | 117.0 | 1.19× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 418.7 | 351.8 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,604.8 | 3,866.7 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,200.0 | 37,100.0 | 1.19× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 44,300.0 | 37,133.3 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,300.0 | 1.19× faster |
| zeros | 1,024 elements | 204.4 | 171.1 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,123.8 | 2,614.3 | 1.19× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,300.0 | 37,067.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,704.8 | 3,928.6 | 1.20× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,645.5 | 24,714.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 126.0 | 105.0 | 1.20× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 42,833.3 | 35,666.7 | 1.20× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 989,379.8 | 823,599.8 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,242.9 | 10,185.7 | 1.20× faster |
| Arguments: ravel multi index modes | 512 elements | 2,420.0 | 2,010.0 | 1.20× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 44,800.0 | 37,200.0 | 1.20× faster |
| pow | 1,024 elements | 7,184.0 | 5,955.5 | 1.21× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,152.4 | 2,609.5 | 1.21× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,455.0 | 8,647.5 | 1.21× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,447.7 | 1,195.4 | 1.21× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 234,560.2 | 193,620.2 | 1.21× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,605.5 | 12,864.5 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,302.5 | 4,366.0 | 1.21× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 234,620.2 | 192,840.2 | 1.22× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,551.0 | 8,655.5 | 1.22× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 407.8 | 333.5 | 1.22× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,181.8 | 5,872.7 | 1.22× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,181.8 | 5,863.6 | 1.22× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 538,433.0 | 439,433.3 | 1.23× faster |
| log2 | 1,024 elements | 3,682.2 | 2,995.7 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,209.5 | 2,609.5 | 1.23× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,699.0 | 3,820.5 | 1.23× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,145.5 | 5,809.1 | 1.23× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 55,166.7 | 44,766.7 | 1.23× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,011.0 | 7,311.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,195.2 | 2,590.5 | 1.23× faster |
| Array method: ravel | 3 elements | 111.9 | 90.7 | 1.23× faster |
| Array method: ravel | 1,024 elements | 112.1 | 90.9 | 1.23× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,590.5 | 3,719.0 | 1.23× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 399.5 | 323.5 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,190.9 | 5,818.2 | 1.24× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,733.3 | 44,166.7 | 1.24× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 54,833.7 | 44,233.3 | 1.24× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 994,899.8 | 801,779.8 | 1.24× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,099.0 | 1,688.5 | 1.24× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,366.2 | 1,098.5 | 1.24× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 29,533.3 | 23,633.3 | 1.25× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 4,687.5 | 3,750.0 | 1.25× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,726.0 | 3,772.0 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 44,066.7 | 35,133.3 | 1.25× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,277.5 | 4,191.5 | 1.26× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 405.7 | 322.0 | 1.26× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 413.7 | 327.5 | 1.26× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 4,675.0 | 3,687.5 | 1.27× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 57,267.0 | 45,133.3 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 379.5 | 298.7 | 1.27× faster |
| log | 1,024 elements | 3,686.5 | 2,897.2 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 255,733.3 | 200,033.3 | 1.28× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 274,059.8 | 213,780.0 | 1.28× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,645.5 | 5,963.7 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,290.5 | 2,566.7 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 65,133.3 | 50,566.7 | 1.29× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 7,681.8 | 5,963.7 | 1.29× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 305.5 | 236.8 | 1.29× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 15,533.3 | 12,033.3 | 1.29× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 255,066.7 | 197,566.7 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 42,866.7 | 33,200.0 | 1.29× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,518.5 | 1,175.4 | 1.29× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,590.0 | 3,552.5 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,323.8 | 2,571.4 | 1.29× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 64,000.0 | 49,433.3 | 1.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,449.2 | 1,118.5 | 1.30× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 307.0 | 236.8 | 1.30× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,897.5 | 2,231.5 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 5,600.0 | 4,312.5 | 1.30× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,663.6 | 5,900.0 | 1.30× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 259,366.7 | 199,600.0 | 1.30× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 255,933.3 | 196,900.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 354.3 | 272.5 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,742.9 | 2,109.5 | 1.30× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,335.0 | 1,792.0 | 1.30× faster |
| Array method: reshape | 3 elements | 173.7 | 133.3 | 1.30× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,762.5 | 2,119.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,383.9 | 1,061.1 | 1.30× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 407.0 | 312.0 | 1.30× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,506.0 | 7,287.0 | 1.30× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,512.5 | 4,987.5 | 1.31× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,562.5 | 5,025.1 | 1.31× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,521.5 | 1,164.6 | 1.31× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 170,000.0 | 129,940.0 | 1.31× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 3,572.7 | 2,727.3 | 1.31× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 324.7 | 247.5 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 800.0 | 1.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 5,600.0 | 4,262.5 | 1.31× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 988,560.0 | 746,960.0 | 1.32× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,487.5 | 4,900.0 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,400.0 | 1.32× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,400.0 | 47,100.0 | 1.32× faster |
| Arguments: empty dtype | 8 × 3, int64 | 204.5 | 154.0 | 1.33× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,018.2 | 6,790.9 | 1.33× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,433.3 | 47,000.0 | 1.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 15,500.0 | 11,666.7 | 1.33× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,637.5 | 7,237.5 | 1.33× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,383.1 | 1,038.5 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 395.0 | 296.2 | 1.33× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 6,400.0 | 4,800.0 | 1.33× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,662.5 | 7,237.5 | 1.34× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 8,954.6 | 6,700.0 | 1.34× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 12,235.8 | 9,151.7 | 1.34× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,587.5 | 4,925.0 | 1.34× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,881.8 | 5,891.0 | 1.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,564.6 | 1,169.2 | 1.34× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,400.0 | 46,533.3 | 1.34× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 396.7 | 295.8 | 1.34× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 34,800.0 | 25,933.3 | 1.34× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 60,700.0 | 45,233.3 | 1.34× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 64,833.3 | 48,300.0 | 1.34× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 258,840.2 | 192,800.2 | 1.34× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 57,733.3 | 43,000.3 | 1.34× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,612.5 | 7,150.0 | 1.34× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 258,060.2 | 191,920.2 | 1.34× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,466.7 | 46,433.3 | 1.35× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,054,839.8 | 783,200.0 | 1.35× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,963.6 | 6,654.5 | 1.35× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 303.2 | 225.0 | 1.35× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,166.7 | 48,333.3 | 1.35× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,536.4 | 4,845.5 | 1.35× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 28,025.0 | 20,762.5 | 1.35× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 20,870.0 | 15,455.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,400.0 | 1.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,757.1 | 2,038.1 | 1.35× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 57,733.3 | 42,666.7 | 1.35× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,675.0 | 7,150.0 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 733.2 | 541.7 | 1.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,018.2 | 6,654.5 | 1.36× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,355.0 | 999.8 | 1.36× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,267.0 | 45,933.3 | 1.36× faster |
| Arguments: full array fill | 8 × 3, float64 | 462.0 | 340.7 | 1.36× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,700.0 | 4,200.0 | 1.36× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,400.0 | 1.36× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,900.0 | 3,600.0 | 1.36× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,225.0 | 7,500.0 | 1.36× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 65,266.7 | 47,766.7 | 1.37× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,833.3 | 3,533.3 | 1.37× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,900.0 | 1.37× faster |
| Arguments: empty dtype | 512 × 3, int64 | 260.0 | 190.0 | 1.37× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,569.2 | 1,146.2 | 1.37× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 28,537.5 | 20,800.0 | 1.37× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,536.4 | 4,754.5 | 1.37× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,536.4 | 4,754.5 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 28,550.0 | 20,762.5 | 1.38× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 7,336.4 | 5,327.3 | 1.38× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 41,933.3 | 30,433.3 | 1.38× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 216.5 | 157.0 | 1.38× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,055,800.0 | 765,499.8 | 1.38× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,350.0 | 7,500.1 | 1.38× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 6,963.6 | 5,045.5 | 1.38× faster |
| exp | 1,024 elements | 3,176.7 | 2,301.5 | 1.38× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,200.0 | 47,233.3 | 1.38× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.0 | 260.0 | 1.38× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,854.6 | 4,945.5 | 1.39× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 276,599.8 | 199,560.0 | 1.39× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 34,533.3 | 24,900.0 | 1.39× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 81,567.0 | 58,766.7 | 1.39× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 91,966.7 | 66,233.3 | 1.39× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 66,633.3 | 47,833.3 | 1.39× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,933.3 | 30,100.0 | 1.39× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,491.0 | 7,525.0 | 1.39× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 38,766.7 | 27,800.0 | 1.39× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 34,266.7 | 24,566.7 | 1.39× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,681.8 | 2,636.4 | 1.40× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,024,899.8 | 733,679.8 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 476,823.7 | 341,225.0 | 1.40× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,266.7 | 45,266.7 | 1.40× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 82,000.3 | 58,666.7 | 1.40× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 289.8 | 207.3 | 1.40× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,200.0 | 46,600.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 750.0 | 1.40× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,200.0 | 46,566.7 | 1.40× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,833.3 | 27,700.3 | 1.40× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 66,633.3 | 47,500.0 | 1.40× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 148,933.3 | 106,166.7 | 1.40× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,133.3 | 45,000.0 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 447,861.4 | 319,006.5 | 1.40× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 292.3 | 208.0 | 1.41× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,833.3 | 23,366.7 | 1.41× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 3,700.0 | 1.41× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,449.5 | 4,588.8 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 475,312.9 | 337,606.2 | 1.41× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 683,339.8 | 485,220.0 | 1.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,910.8 | 2,066.2 | 1.41× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,512.5 | 6,025.0 | 1.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,923.1 | 2,067.7 | 1.41× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,945.5 | 4,909.1 | 1.41× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,500.0 | 22,966.7 | 1.42× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,936.4 | 4,900.0 | 1.42× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,191.8 | 841.3 | 1.42× faster |
| nvarray | 3 elements | 138.3 | 97.7 | 1.42× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 83,166.7 | 58,700.0 | 1.42× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,781.8 | 4,781.8 | 1.42× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,233.7 | 58,666.7 | 1.42× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,267.0 | 58,633.7 | 1.42× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 6,972.7 | 4,909.1 | 1.42× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,900.0 | 1.42× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,362.5 | 7,287.5 | 1.42× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,487.5 | 5,962.5 | 1.42× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 83,733.3 | 58,700.0 | 1.43× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,724.7 | 4,710.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 34,100.0 | 23,866.7 | 1.43× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,445.5 | 4,509.1 | 1.43× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,976.3 | 4,878.8 | 1.43× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,600.0 | 6,709.1 | 1.43× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 264,160.0 | 184,360.0 | 1.43× faster |
| empty | 3 elements | 128.9 | 90.0 | 1.43× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 9,627.3 | 6,718.2 | 1.43× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 147,700.0 | 103,066.7 | 1.43× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,620.0 | 1,130.0 | 1.43× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 35,700.0 | 24,866.7 | 1.44× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 37,566.7 | 26,166.7 | 1.44× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,454.5 | 4,490.9 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,000.0 | 4,863.6 | 1.44× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,600.0 | 6,663.6 | 1.44× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,445.5 | 4,472.7 | 1.44× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,600.0 | 6,654.5 | 1.44× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,910.8 | 2,016.9 | 1.44× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,733.3 | 25,433.3 | 1.44× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,916.9 | 2,018.5 | 1.45× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 305.7 | 211.5 | 1.45× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 38,800.0 | 26,833.3 | 1.45× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,516.7 | 13,483.3 | 1.45× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,975.0 | 6,200.0 | 1.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,454,339.6 | 1,003,700.0 | 1.45× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,923.1 | 2,016.9 | 1.45× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 37,500.0 | 25,833.3 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,972.7 | 8,936.4 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,645.5 | 3,200.0 | 1.45× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,666.7 | 24,533.3 | 1.45× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 96,533.3 | 66,400.0 | 1.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,640.0 | 1,127.7 | 1.45× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 320.0 | 220.0 | 1.45× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 272.7 | 187.5 | 1.45× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 296,600.0 | 203,666.7 | 1.46× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 13,136.4 | 9,018.2 | 1.46× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,836.4 | 4,690.9 | 1.46× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,000.0 | 6,175.0 | 1.46× faster |
| arange: bool | 1 elements | 211.5 | 145.0 | 1.46× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,550.0 | 3,800.0 | 1.46× faster |
| empty | 1,024 elements | 165.8 | 113.5 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,190.9 | 9,027.3 | 1.46× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,612.5 | 7,262.6 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 92,200.0 | 63,066.7 | 1.46× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,483.5 | 1,698.5 | 1.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 2,978.5 | 2,036.9 | 1.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,975.4 | 2,033.8 | 1.46× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,579.3 | 4,496.8 | 1.46× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 16,583.3 | 11,333.3 | 1.46× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 33,000.0 | 22,533.3 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 92,433.3 | 63,066.7 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,652.3 | 1,126.2 | 1.47× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 7,218.2 | 4,918.2 | 1.47× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,245.5 | 9,018.2 | 1.47× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 12,300.0 | 8,366.7 | 1.47× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,676.2 | 5,219.0 | 1.47× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 297,066.7 | 201,966.7 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,987.7 | 2,030.8 | 1.47× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 88,066.7 | 59,833.3 | 1.47× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,987.5 | 6,100.0 | 1.47× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 71,033.4 | 48,200.0 | 1.47× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,300.0 | 21,233.3 | 1.47× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,709.1 | 3,190.9 | 1.48× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 148,233.3 | 100,433.3 | 1.48× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,525.0 | 5,775.0 | 1.48× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,700.0 | 3,181.8 | 1.48× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,366.7 | 21,233.3 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,485.8 | 5,066.7 | 1.48× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,760.7 | 1,868.0 | 1.48× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 70,500.0 | 47,700.0 | 1.48× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,537.5 | 5,775.0 | 1.48× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 296,700.0 | 200,666.7 | 1.48× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,400.0 | 21,233.3 | 1.48× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 582,440.6 | 393,800.4 | 1.48× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,666.7 | 42,366.7 | 1.48× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 9,012.5 | 6,087.5 | 1.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,245.5 | 8,945.5 | 1.48× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 324.0 | 218.8 | 1.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,672.7 | 3,154.5 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,509.5 | 5,066.7 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,638.1 | 5,152.4 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,519.1 | 5,071.4 | 1.48× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 296,033.3 | 199,633.3 | 1.48× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,200.0 | 41,933.3 | 1.48× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 74,066.7 | 49,900.0 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,026.2 | 2,038.5 | 1.48× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,559.4 | 5,764.1 | 1.48× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,520.8 | 2,370.8 | 1.49× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 178,360.0 | 120,020.0 | 1.49× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,850.0 | 1.49× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 468,506.9 | 315,169.5 | 1.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 18,975.0 | 12,762.5 | 1.49× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,200.0 | 41,800.0 | 1.49× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,683.3 | 7,850.0 | 1.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,766.7 | 63,000.3 | 1.49× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,504.2 | 3,025.0 | 1.49× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 65,766.7 | 44,166.7 | 1.49× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,863.6 | 9,309.1 | 1.49× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 12,316.7 | 8,266.7 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 18,787.5 | 12,600.0 | 1.49× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,916.7 | 3,966.7 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,628.6 | 5,114.3 | 1.49× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,816.7 | 10,600.0 | 1.49× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,666.7 | 7,816.7 | 1.49× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,200.0 | 10,850.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 18,800.0 | 12,587.5 | 1.49× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 150,600.0 | 100,833.3 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,647.6 | 5,119.0 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,747.6 | 5,181.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,087.6 | 12,762.5 | 1.50× faster |
| sqrt | 1,024 elements | 619.2 | 413.9 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,037.5 | 12,725.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 18,837.5 | 12,587.5 | 1.50× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,083.3 | 12,750.0 | 1.50× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 271.0 | 181.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,037.5 | 12,712.6 | 1.50× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,050.0 | 10,716.7 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,800.0 | 5,200.0 | 1.50× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,885.7 | 2,590.5 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,166.7 | 36,766.7 | 1.50× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 32,966.7 | 21,966.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,137.5 | 12,750.0 | 1.50× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,333.3 | 20,866.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,112.5 | 12,725.0 | 1.50× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,933.3 | 3,950.0 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,233.3 | 36,766.7 | 1.50× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,266.7 | 20,800.0 | 1.50× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 33,800.0 | 22,466.7 | 1.50× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 95,000.0 | 63,133.7 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 55,533.3 | 36,900.0 | 1.50× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,233.3 | 4,141.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,704.8 | 5,119.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,633.3 | 36,933.3 | 1.51× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,710.5 | 6,445.0 | 1.51× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 70,900.0 | 47,033.3 | 1.51× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 33,066.7 | 21,933.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,833.3 | 37,033.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 55,700.0 | 36,933.3 | 1.51× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 7,500.0 | 4,972.7 | 1.51× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 7,500.1 | 4,972.7 | 1.51× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,033.3 | 21,233.3 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,237.5 | 12,750.0 | 1.51× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,852.4 | 2,552.4 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,766.7 | 36,933.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,666.7 | 36,866.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 55,666.7 | 36,866.7 | 1.51× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 100,566.7 | 66,567.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,472.7 | 4,945.5 | 1.51× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,500.0 | 24,133.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,933.3 | 36,966.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,733.3 | 36,833.3 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,962.5 | 4,600.0 | 1.51× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,490.9 | 4,945.5 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,800.0 | 36,833.3 | 1.51× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,225.0 | 12,687.5 | 1.52× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,561.0 | 6,965.5 | 1.52× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,258.3 | 4,125.0 | 1.52× faster |
| float64 | scalar 3 | 130.5 | 86.0 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,250.0 | 12,675.1 | 1.52× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,233.5 | 5,420.5 | 1.52× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 12,266.7 | 8,066.7 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,270.8 | 2,150.8 | 1.52× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 38,700.0 | 25,433.3 | 1.52× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,666.7 | 7,666.7 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,312.5 | 12,675.0 | 1.52× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 12,316.7 | 8,083.3 | 1.52× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 267,360.0 | 175,300.0 | 1.53× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,650.0 | 7,633.3 | 1.53× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,881.0 | 2,542.9 | 1.53× faster |
| float64 | scalar 1,024 | 130.2 | 85.2 | 1.53× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 432,040.0 | 281,980.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,809.5 | 5,095.2 | 1.53× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 4,014.3 | 2,619.0 | 1.53× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 102,100.0 | 66,500.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,914.3 | 5,152.4 | 1.54× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,583.3 | 2,983.3 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 102,633.3 | 66,800.0 | 1.54× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,916.7 | 3,850.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,819.0 | 5,085.7 | 1.54× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,266.7 | 4,075.0 | 1.54× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,925.0 | 3,850.0 | 1.54× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 18,983.3 | 12,333.3 | 1.54× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 28,666.7 | 18,600.0 | 1.54× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,691.0 | 4,339.0 | 1.54× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 19,950.0 | 12,933.3 | 1.54× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,595.8 | 2,979.2 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,000.0 | 4,537.5 | 1.54× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,250.0 | 4,050.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,062.5 | 4,575.0 | 1.54× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,533.3 | 2,287.5 | 1.54× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 8,165.0 | 5,286.0 | 1.54× faster |
| arange: bool | 2 elements | 224.5 | 145.3 | 1.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 97,700.3 | 63,166.7 | 1.55× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 83,866.7 | 54,200.0 | 1.55× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 28,162.5 | 18,200.0 | 1.55× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,720.9 | 3,045.8 | 1.55× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 28,250.1 | 18,212.5 | 1.55× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,200.0 | 17,533.3 | 1.55× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,815.5 | 1,813.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,987.5 | 4,500.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,950.0 | 4,475.0 | 1.55× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,306.5 | 5,347.5 | 1.55× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 24,666.5 | 15,859.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,112.3 | 2,000.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,110.8 | 1,998.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,113.8 | 2,000.0 | 1.56× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 28,633.3 | 18,366.7 | 1.56× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,737.5 | 2,395.8 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,087.5 | 4,537.5 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,786.7 | 1,143.8 | 1.56× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 300.0 | 1.57× faster |
| arange: integer step float dtype | 576 elements | 494.0 | 315.3 | 1.57× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,166.7 | 17,333.3 | 1.57× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,409.1 | 9,190.9 | 1.57× faster |
| nvarray | 1,024 elements | 237.8 | 151.6 | 1.57× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,436.5 | 9,200.0 | 1.57× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,666.7 | 9,983.3 | 1.57× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 14,381.8 | 9,163.7 | 1.57× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,708.3 | 2,362.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,187.5 | 4,575.0 | 1.57× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,085.7 | 2,600.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 280.7 | 178.5 | 1.57× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,618.2 | 9,281.8 | 1.57× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,618.3 | 9,281.8 | 1.57× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,437.5 | 6,625.0 | 1.58× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 162,059.7 | 102,842.5 | 1.58× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,618.2 | 9,272.8 | 1.58× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,685.0 | 2,970.0 | 1.58× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,650.0 | 9,916.7 | 1.58× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,912.5 | 6,275.0 | 1.58× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 86,100.3 | 54,500.0 | 1.58× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,861.9 | 2,442.9 | 1.58× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,670.8 | 2,320.8 | 1.58× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,100.0 | 17,133.3 | 1.58× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,010.5 | 4,427.0 | 1.58× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,700.0 | 9,281.8 | 1.58× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 162,972.7 | 102,899.5 | 1.58× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,633.3 | 51,533.3 | 1.58× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,800.0 | 20,066.7 | 1.58× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 86,400.0 | 54,500.0 | 1.59× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 33,466.7 | 21,100.0 | 1.59× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,876.2 | 2,442.9 | 1.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,066.7 | 17,033.3 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,212.5 | 4,537.5 | 1.59× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 280.2 | 176.3 | 1.59× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 15,850.0 | 9,966.7 | 1.59× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,791.7 | 2,383.3 | 1.59× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 28,566.7 | 17,933.3 | 1.59× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,847.6 | 2,414.3 | 1.59× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 28,633.3 | 17,966.7 | 1.59× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 162,764.7 | 102,011.0 | 1.60× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,200.3 | 52,133.3 | 1.60× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 323,280.0 | 202,380.0 | 1.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,700.0 | 1.60× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 15,016.7 | 9,400.0 | 1.60× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,016.5 | 4,392.0 | 1.60× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 293.0 | 183.2 | 1.60× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 425,480.4 | 266,040.4 | 1.60× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 130,666.7 | 81,700.0 | 1.60× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,700.0 | 2,312.5 | 1.60× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 130,466.7 | 81,533.3 | 1.60× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 314,359.8 | 196,380.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,799.2 | 1,123.8 | 1.60× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 313,619.8 | 195,800.0 | 1.60× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,727.3 | 9,190.9 | 1.60× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,925.0 | 6,187.5 | 1.60× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,800.0 | 12,966.7 | 1.60× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,483.3 | 4,041.7 | 1.60× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,552.5 | 3,461.0 | 1.60× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 162,336.2 | 101,160.2 | 1.60× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,890.9 | 9,272.7 | 1.61× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,863.7 | 9,254.5 | 1.61× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 147,400.0 | 91,733.3 | 1.61× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,508.3 | 2,183.3 | 1.61× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 33,433.3 | 20,800.0 | 1.61× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 289.8 | 180.3 | 1.61× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,200.0 | 8,833.3 | 1.61× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,891.2 | 1,798.2 | 1.61× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,050.0 | 6,250.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 59,500.0 | 36,966.7 | 1.61× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,766.7 | 19,733.3 | 1.61× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,791.7 | 4,216.7 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,333.3 | 51,733.3 | 1.61× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 284.0 | 176.3 | 1.61× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,038.1 | 2,504.8 | 1.61× faster |
| zeros | 3 elements | 138.6 | 85.9 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,500.0 | 1.61× faster |
| sinh | 3 elements | 273.5 | 169.5 | 1.61× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,537.5 | 2,191.7 | 1.61× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 134,266.7 | 83,166.7 | 1.61× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,749.1 | 1,698.2 | 1.62× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 270.3 | 166.8 | 1.62× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| arcsinh | 3 elements | 273.7 | 168.2 | 1.63× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,710.0 | 1,050.0 | 1.63× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,408.3 | 3,933.3 | 1.63× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,133.3 | 6,833.3 | 1.63× faster |
| sin out **Below 2.0×** | 8 elements | 310.0 | 190.0 | 1.63× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,209.1 | 8,090.9 | 1.63× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,227.3 | 8,090.9 | 1.63× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 329.8 | 201.5 | 1.64× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,766.7 | 4,133.3 | 1.64× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 130,266.7 | 79,466.7 | 1.64× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,115.5 | 4,338.5 | 1.64× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,112.5 | 6,162.5 | 1.64× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 6,300.0 | 3,830.0 | 1.64× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,132.0 | 4,335.0 | 1.65× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,766.5 | 1,681.0 | 1.65× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 610.0 | 370.0 | 1.65× faster |
| iterable | 3 elements | 115.0 | 69.7 | 1.65× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,183.3 | 8,600.0 | 1.65× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,727.5 | 4,684.5 | 1.65× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,318.2 | 8,072.7 | 1.65× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,318.2 | 8,072.7 | 1.65× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 21,400.0 | 12,966.7 | 1.65× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,236.4 | 8,018.2 | 1.65× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 90,466.7 | 54,800.0 | 1.65× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,351.0 | 4,451.0 | 1.65× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,950.0 | 9,050.0 | 1.65× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,066.8 | 1,250.5 | 1.65× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,038.1 | 2,442.9 | 1.65× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,254.5 | 8,000.0 | 1.66× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 305,600.0 | 184,440.0 | 1.66× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 315.0 | 190.0 | 1.66× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,612.5 | 6,387.5 | 1.66× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,163.2 | 1,301.8 | 1.66× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,309.1 | 8,009.1 | 1.66× faster |
| iterable | 1,024 elements | 114.8 | 69.0 | 1.66× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 215,760.2 | 129,660.2 | 1.66× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,336.4 | 8,009.1 | 1.67× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 5,089.5 | 3,056.1 | 1.67× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| log10 | 3 elements | 249.8 | 149.7 | 1.67× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 5,150.9 | 3,077.2 | 1.67× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 16,683.3 | 9,966.7 | 1.67× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 316.0 | 188.7 | 1.67× faster |
| arcsin | 3 elements | 258.2 | 154.3 | 1.67× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 5,114.0 | 3,054.4 | 1.67× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 37,900.0 | 22,566.7 | 1.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,289,119.8 | 766,239.8 | 1.68× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,600.0 | 6,300.0 | 1.68× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,405.5 | 5,577.0 | 1.69× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,190.9 | 4,263.6 | 1.69× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,227.3 | 4,281.8 | 1.69× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 23,528.0 | 13,928.0 | 1.69× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,218.2 | 4,272.7 | 1.69× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,025.0 | 5,925.0 | 1.69× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 796,539.8 | 470,740.0 | 1.69× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,761,439.6 | 1,631,899.8 | 1.69× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,970.8 | 2,345.8 | 1.69× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,600.5 | 3,894.7 | 1.69× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,807.0 | 1,656.1 | 1.69× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,566.7 | 6,233.3 | 1.70× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 958,260.0 | 564,420.0 | 1.70× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,977.5 | 1,164.5 | 1.70× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,964.9 | 1,745.6 | 1.70× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 315.5 | 185.7 | 1.70× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,200.0 | 4,236.4 | 1.70× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,047.2 | 1,204.3 | 1.70× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 140,266.7 | 82,433.3 | 1.70× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,058.3 | 2,383.3 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 375.0 | 220.0 | 1.70× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,593.0 | 7,973.5 | 1.70× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 146,233.3 | 85,700.0 | 1.71× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,223.8 | 2,471.4 | 1.71× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,296,199.8 | 758,059.8 | 1.71× faster |
| log2 | 3 elements | 243.7 | 142.5 | 1.71× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,776.3 | 1,621.2 | 1.71× faster |
| in-place multiply | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,800.0 | 2,216.7 | 1.71× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 808,520.0 | 471,080.0 | 1.72× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,520.8 | 2,050.0 | 1.72× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,170.8 | 1,845.8 | 1.72× faster |
| expm1 | 3 elements | 244.0 | 142.0 | 1.72× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 140,566.7 | 81,800.0 | 1.72× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 140,333.3 | 81,633.3 | 1.72× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,392.5 | 2,551.0 | 1.72× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,583.5 | 2,661.5 | 1.72× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,394.0 | 2,549.5 | 1.72× faster |
| arctan2 | 3 elements | 268.3 | 155.6 | 1.72× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 235,365.2 | 136,502.5 | 1.72× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,571.5 | 9,024.0 | 1.73× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 187,680.0 | 108,635.7 | 1.73× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 334.8 | 193.8 | 1.73× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,586.0 | 1,496.5 | 1.73× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,370.8 | 1,950.0 | 1.73× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 541.3 | 313.0 | 1.73× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,459.6 | 1,421.1 | 1.73× faster |
| log1p | 3 elements | 249.8 | 144.2 | 1.73× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 140,366.7 | 81,000.0 | 1.73× faster |
| exp | 3 elements | 241.8 | 139.5 | 1.73× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 270,940.0 | 156,240.0 | 1.73× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,754.2 | 2,737.5 | 1.74× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 444,700.4 | 256,020.4 | 1.74× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 330.0 | 189.7 | 1.74× faster |
| Arguments: empty like shape | 8 × 3, float64 | 300.0 | 172.5 | 1.74× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,350.0 | 1,350.0 | 1.74× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,216.7 | 1,845.8 | 1.74× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,627,839.6 | 1,507,739.8 | 1.74× faster |
| Array method: flatten | 3 elements | 187.5 | 107.5 | 1.74× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,770.8 | 2,733.3 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 728.5 | 417.2 | 1.75× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,599.5 | 2,633.0 | 1.75× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,400.0 | 1,945.8 | 1.75× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,728.0 | 4,422.0 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 47,200.0 | 27,000.3 | 1.75× faster |
| log | 3 elements | 243.0 | 139.0 | 1.75× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 341,939.8 | 195,260.0 | 1.75× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,348.8 | 5,335.2 | 1.75× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,346,801.2 | 767,640.8 | 1.75× faster |
| concatenate | 1,024 elements | 746.3 | 425.0 | 1.76× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 345.5 | 196.8 | 1.76× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,433.3 | 23,566.7 | 1.76× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 239,144.2 | 136,007.0 | 1.76× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,884.2 | 1,070.2 | 1.76× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 194,929.2 | 110,684.5 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 489.5 | 277.4 | 1.76× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 237,464.7 | 134,597.2 | 1.76× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 37,666.7 | 21,333.3 | 1.77× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 352.5 | 199.5 | 1.77× faster |
| Arguments: repeat counts | 8 × 3, float64 | 656.5 | 371.5 | 1.77× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 28,487.5 | 16,112.6 | 1.77× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,927.5 | 129,464.0 | 1.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 690.6 | 390.2 | 1.77× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 518.2 | 292.7 | 1.77× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 234,256.5 | 132,317.2 | 1.77× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,459.0 | 4,773.5 | 1.77× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 28,575.0 | 16,112.5 | 1.77× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,175.4 | 1,224.6 | 1.78× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,166.7 | 23,166.7 | 1.78× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Array method: copy | 1,024 elements | 359.7 | 202.3 | 1.78× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,290,979.8 | 725,100.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,016.0 | 570.3 | 1.78× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 863,799.8 | 484,439.8 | 1.78× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,759.5 | 2,108.3 | 1.78× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 72,866.7 | 40,833.3 | 1.78× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,520.8 | 1,412.5 | 1.78× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 186,590.5 | 104,552.0 | 1.78× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,889.5 | 1,617.5 | 1.79× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 40,956.0 | 22,916.5 | 1.79× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,216.7 | 1,239.6 | 1.79× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,405.0 | 3,022.5 | 1.79× faster |
| Column-major output: less | 16 × 8, float64, transposed | 347.0 | 194.0 | 1.79× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 187,222.5 | 104,639.7 | 1.79× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 41,333.3 | 23,100.0 | 1.79× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,683.3 | 2,616.7 | 1.79× faster |
| Array method: copy | 3 elements | 190.6 | 106.5 | 1.79× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,016.7 | 3,919.5 | 1.79× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 424,960.0 | 237,280.0 | 1.79× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 796,260.0 | 444,539.8 | 1.79× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 260.0 | 145.0 | 1.79× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,122.8 | 2,856.1 | 1.79× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 37,933.3 | 21,133.3 | 1.79× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 41,533.3 | 23,133.3 | 1.80× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,708.3 | 2,620.8 | 1.80× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 187,963.5 | 104,532.5 | 1.80× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,933.5 | 3,853.7 | 1.80× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,981.0 | 3,879.8 | 1.80× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,080.7 | 1,156.1 | 1.80× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,429.2 | 1,900.0 | 1.80× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,142.1 | 2,847.4 | 1.81× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,212.5 | 1,225.0 | 1.81× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,957.8 | 1,083.8 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 450.0 | 249.1 | 1.81× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 44,115.0 | 24,402.0 | 1.81× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,974.0 | 25,411.0 | 1.81× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 41,567.0 | 22,966.7 | 1.81× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,147.7 | 1,737.7 | 1.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 28,041.5 | 15,460.0 | 1.81× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 256,440.2 | 141,360.0 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,109.2 | 1,713.9 | 1.81× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,022.5 | 1,114.8 | 1.81× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,339,539.8 | 738,319.8 | 1.81× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 2,566.7 | 1,412.5 | 1.82× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,390.5 | 2,963.5 | 1.82× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 41,021.5 | 22,546.5 | 1.82× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,223.0 | 5,057.8 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 343.7 | 188.5 | 1.82× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,241.7 | 1,229.2 | 1.82× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 6,050.0 | 3,316.7 | 1.82× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,300.0 | 1,808.3 | 1.82× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,697,839.8 | 930,260.0 | 1.83× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,071.5 | 1,134.7 | 1.83× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,214.0 | 1,212.3 | 1.83× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,695,039.8 | 926,859.8 | 1.83× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 347.5 | 190.0 | 1.83× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,366.7 | 11,133.3 | 1.83× faster |
| in-place add | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 335.5 | 182.7 | 1.84× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,315.5 | 1,805.5 | 1.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,947.7 | 1,604.6 | 1.84× faster |
| tan | 3 elements | 228.0 | 124.1 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.4 | 521.9 | 1.84× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,222.0 | 1,752.2 | 1.84× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 23,013.5 | 12,508.5 | 1.84× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,458.3 | 1,879.2 | 1.84× faster |
| Column-major output: add | 16 × 8, float64, transposed | 359.0 | 195.0 | 1.84× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 73,033.3 | 39,633.3 | 1.84× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 383.7 | 208.2 | 1.84× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 366.0 | 198.5 | 1.84× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,396.2 | 1,841.8 | 1.84× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,057.5 | 2,200.3 | 1.84× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 29,812.5 | 16,162.5 | 1.84× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,143.9 | 2,787.7 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 671.9 | 364.1 | 1.85× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,599.2 | 865.6 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,916.9 | 1,578.5 | 1.85× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,000.0 | 1,081.8 | 1.85× faster |
| arctan | 3 elements | 276.0 | 149.2 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 870.0 | 470.0 | 1.85× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,368.8 | 1,279.2 | 1.85× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,837.2 | 2,071.8 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,924.6 | 1,578.5 | 1.85× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,191.0 | 4,956.2 | 1.85× faster |
| true divide | 1,024 elements | 510.3 | 275.1 | 1.85× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 348.5 | 187.7 | 1.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,173.7 | 2,786.0 | 1.86× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 258,880.2 | 139,380.2 | 1.86× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 374.8 | 201.8 | 1.86× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,912.3 | 1,029.2 | 1.86× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,057.0 | 11,324.0 | 1.86× faster |
| deg2rad | 3 elements | 223.9 | 120.4 | 1.86× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 363.3 | 195.2 | 1.86× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 27,992.0 | 15,040.5 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,600.4 | 859.8 | 1.86× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,167.8 | 1,164.5 | 1.86× faster |
| Array method: flatten | 1,024 elements | 361.8 | 194.3 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,577.3 | 845.7 | 1.87× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 46,333.3 | 24,833.3 | 1.87× faster |
| divide | 1,024 elements | 504.9 | 270.6 | 1.87× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 30,425.1 | 16,287.5 | 1.87× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,999.7 | 19,766.7 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,992.3 | 1,598.5 | 1.87× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,150.0 | 11,296.0 | 1.87× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 880.0 | 470.0 | 1.87× faster |
| integer multiply | 1,024 elements, int64 | 638.2 | 340.8 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| cos | 3 elements | 229.2 | 122.2 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,995.4 | 1,596.9 | 1.88× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,808.2 | 1,496.2 | 1.88× faster |
| radians | 3 elements | 222.6 | 118.5 | 1.88× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 374.2 | 199.3 | 1.88× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 366.8 | 195.3 | 1.88× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,933.3 | 19,633.3 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 682.0 | 362.5 | 1.88× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 498.3 | 264.7 | 1.88× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,940.0 | 1,030.8 | 1.88× faster |
| sin | 3 elements | 239.3 | 127.1 | 1.88× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 347.5 | 184.5 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 368.5 | 195.5 | 1.88× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 348.0 | 184.5 | 1.89× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,260.4 | 1,197.9 | 1.89× faster |
| Column-major output: add | 16 × 8, int64, transposed | 360.5 | 191.0 | 1.89× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 691.4 | 365.6 | 1.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 693.0 | 366.4 | 1.89× faster |
| integer operator.power | 3 elements, int64 | 284.5 | 150.4 | 1.89× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 875,179.8 | 462,379.8 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 680.5 | 359.4 | 1.89× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,193.7 | 1,158.3 | 1.89× faster |
| Column-major output: square | 16 × 8, float64, transposed | 358.0 | 189.0 | 1.89× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 387.0 | 204.0 | 1.90× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,999.0 | 12,109.5 | 1.90× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 844.3 | 444.5 | 1.90× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 354.2 | 186.5 | 1.90× faster |
| frombuffer.writable | 3 elements | 201.0 | 105.8 | 1.90× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,193.7 | 1,154.2 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 675.8 | 355.5 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 349.0 | 183.5 | 1.90× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 330.5 | 173.7 | 1.90× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 2,600.0 | 1,366.7 | 1.90× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,520.0 | 1,850.0 | 1.90× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 335.0 | 176.0 | 1.90× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,124.3 | 2,166.0 | 1.90× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,416.7 | 1,268.7 | 1.90× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,214.6 | 1,162.5 | 1.91× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 426,540.0 | 223,880.0 | 1.91× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 333.5 | 175.0 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,339.1 | 4,896.9 | 1.91× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,766.7 | 6,166.7 | 1.91× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,200.0 | 4,819.5 | 1.91× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 45,933.3 | 24,033.7 | 1.91× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,339.8 | 4,886.3 | 1.91× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 494.2 | 258.2 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 200.7 | 104.8 | 1.92× faster |
| arccos | 3 elements | 239.4 | 124.8 | 1.92× faster |
| concatenate | 3 elements | 410.0 | 213.8 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 250.0 | 1.92× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,304.2 | 2,241.7 | 1.92× faster |
| integer greater | 1,024 elements, int64 | 421.8 | 219.6 | 1.92× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,508.8 | 2,866.7 | 1.92× faster |
| rad2deg | 3 elements | 229.0 | 119.1 | 1.92× faster |
| multiply | 1,024 elements | 459.0 | 238.6 | 1.92× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 435,408.4 | 226,223.2 | 1.92× faster |
| greater equal | 1,024 elements | 429.2 | 222.8 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.3 | 161.0 | 1.93× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 1,981.8 | 1,027.3 | 1.93× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,890.8 | 980.0 | 1.93× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 1,947.4 | 1,008.8 | 1.93× faster |
| bitwise and | 1,024 elements | 499.6 | 258.6 | 1.93× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,370.8 | 1,227.1 | 1.93× faster |
| bitwise xor | 1,024 elements | 496.1 | 256.8 | 1.93× faster |
| sqrt out **Below 2.0×** | 8 elements | 290.0 | 150.0 | 1.93× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 284,520.0 | 147,160.0 | 1.93× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,241.7 | 1,158.3 | 1.94× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 2,637.5 | 1,362.5 | 1.94× faster |
| degrees | 3 elements | 239.6 | 123.8 | 1.94× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,066.7 | 5,200.0 | 1.94× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,261.4 | 2,715.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: full like array fill | 8 × 3, float64 | 573.5 | 295.7 | 1.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,043.1 | 1,569.2 | 1.94× faster |
| bitwise or | 1,024 elements | 498.3 | 256.9 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 364.8 | 188.0 | 1.94× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,385.4 | 1,229.2 | 1.94× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,746.8 | 2,958.8 | 1.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 663.3 | 341.4 | 1.94× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 114,007.0 | 58,655.5 | 1.94× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,766.7 | 2,966.7 | 1.94× faster |
| operator.xor | 1,024 elements | 513.0 | 263.8 | 1.94× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,054.5 | 1,054.2 | 1.95× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 392.7 | 201.5 | 1.95× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,387.5 | 1,737.2 | 1.95× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 371.0 | 190.2 | 1.95× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 580.9 | 297.7 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,854.5 | 4,526.0 | 1.96× faster |
| integer minimum | 1,024 elements, int64 | 488.0 | 249.3 | 1.96× faster |
| fmax | 1,024 elements | 506.3 | 258.2 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,194.5 | 4,689.8 | 1.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 653.1 | 332.8 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,721.1 | 4,442.2 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,100.0 | 8,200.0 | 1.96× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.8 | 184.7 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,653.1 | 841.8 | 1.96× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 198,524.3 | 101,086.3 | 1.96× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,133.3 | 5,666.7 | 1.96× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,510.5 | 4,839.0 | 1.97× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 430,239.9 | 218,838.0 | 1.97× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 362.7 | 184.5 | 1.97× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,775.0 | 4,962.5 | 1.97× faster |
| fmin | 1,024 elements | 490.2 | 248.8 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 393.5 | 199.5 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 8,000.0 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 860.2 | 435.5 | 1.98× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,633.3 | 3,861.9 | 1.98× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 395.7 | 200.0 | 1.98× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,935.5 | 7,547.5 | 1.98× faster |
| integer less | 1,024 elements, int64 | 434.0 | 219.2 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 550.8 | 278.1 | 1.98× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 705.5 | 356.3 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.5 | 189.0 | 1.98× faster |
| operator.divmod | 3 elements | 576.0 | 290.5 | 1.98× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,943.1 | 980.0 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 677.0 | 341.4 | 1.98× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 537.9 | 271.1 | 1.98× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,923.0 | 4,496.0 | 1.98× faster |
| minimum | 1,024 elements | 466.8 | 235.1 | 1.99× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,741.7 | 2,387.5 | 1.99× faster |
| arange: descending float | 576 elements | 543.5 | 273.5 | 1.99× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 222,321.0 | 111,854.2 | 1.99× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,656.2 | 2,845.6 | 1.99× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 434,739.2 | 218,653.0 | 1.99× faster |
| isnan | 1,024 elements | 385.8 | 194.0 | 1.99× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 535.9 | 269.5 | 1.99× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 386.8 | 194.5 | 1.99× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,972.5 | 7,527.0 | 1.99× faster |
| subtract | 1,024 elements | 487.1 | 244.9 | 1.99× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,820.7 | 3,428.7 | 1.99× faster |
| Array method: astype | 3 elements | 232.0 | 116.4 | 1.99× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 48,700.0 | 24,433.3 | 1.99× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,852.0 | 6,445.0 | 1.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,552.4 | 3,785.7 | 1.99× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,133.8 | 1,570.8 | 2.00× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 433,307.2 | 217,160.5 | 2.00× faster |
| arange: fractional step | 576 elements | 572.7 | 287.0 | 2.00× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,085.7 | 2,547.6 | 2.00× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 386,120.0 | 193,360.0 | 2.00× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 755.1 | 378.1 | 2.00× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 834.8 | 418.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 658.6 | 329.7 | 2.00× faster |
| integer operator.multiply | 1,024 elements, int64 | 664.2 | 332.3 | 2.00× faster |
| integer less equal | 1,024 elements, int64 | 422.6 | 211.3 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place add | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place subtract | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place multiply | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| in-place subtract | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,803.7 | 3,401.0 | 2.00× faster |
| arange: integer step | 576 elements | 531.7 | 265.7 | 2.00× faster |
| arange: float stop | 576 elements | 508.3 | 254.0 | 2.00× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,949.2 | 4,472.0 | 2.00× faster |
| maximum | 1,024 elements | 470.9 | 235.3 | 2.00× faster |
| integer divmod | 3 elements, int64 | 551.9 | 275.6 | 2.00× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 400.5 | 200.0 | 2.00× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,457.1 | 3,723.9 | 2.00× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,737.5 | 4,862.5 | 2.00× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,886.7 | 3,437.7 | 2.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,700.0 | 3,842.9 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 246.0 | 122.8 | 2.00× faster |
| empty like | 3 elements | 210.0 | 104.7 | 2.00× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,751.0 | 6,360.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 397.0 | 198.0 | 2.01× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 149,566.7 | 74,500.0 | 2.01× faster |
| Output reuse: floor | 512 × 3, float64 | 394.0 | 196.2 | 2.01× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 350.0 | 174.3 | 2.01× faster |
| sign | 1,024 elements | 727.7 | 361.9 | 2.01× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 247,900.2 | 123,280.2 | 2.01× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 503.3 | 250.3 | 2.01× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 32,312.5 | 16,062.5 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 669.5 | 332.8 | 2.01× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 987,019.8 | 490,520.0 | 2.01× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,392.3 | 1,188.8 | 2.01× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,600.0 | 5,266.7 | 2.01× faster |
| Output reuse: square | 512 × 3, float64 | 423.2 | 210.3 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 793.0 | 393.8 | 2.01× faster |
| Output reuse: ceil | 512 × 3, float64 | 395.8 | 196.5 | 2.01× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 379.2 | 188.2 | 2.01× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,533.3 | 2,250.0 | 2.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,523.8 | 3,733.3 | 2.02× faster |
| isinf | 1,024 elements | 390.5 | 193.8 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 704.7 | 349.6 | 2.02× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 344.8 | 171.0 | 2.02× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 371.5 | 184.2 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 674.2 | 334.4 | 2.02× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,166.7 | 10,000.0 | 2.02× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,938.5 | 1,456.9 | 2.02× faster |
| less | 1,024 elements | 425.9 | 211.0 | 2.02× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,614.3 | 3,771.4 | 2.02× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,199.3 | 1,089.1 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 765.2 | 378.9 | 2.02× faster |
| equal | 1,024 elements | 424.8 | 210.3 | 2.02× faster |
| integer floor divide | 3 elements, int64 | 250.9 | 124.2 | 2.02× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,112.3 | 1,540.0 | 2.02× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 342.2 | 169.2 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 676.2 | 334.4 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 450.0 | 2.02× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,633.3 | 1,301.8 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 870.2 | 430.0 | 2.02× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,488.4 | 7,652.0 | 2.02× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 354.2 | 175.0 | 2.02× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 343.8 | 169.8 | 2.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 8,677.0 | 4,282.4 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 425.8 | 210.1 | 2.03× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 410.5 | 202.5 | 2.03× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 224,714.7 | 110,816.0 | 2.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,844.7 | 3,374.0 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 392.9 | 193.6 | 2.03× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,645.6 | 1,303.5 | 2.03× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 3,087.5 | 1,520.8 | 2.03× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,772.0 | 2,350.0 | 2.03× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,133.8 | 1,543.1 | 2.03× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 9,012.5 | 4,437.6 | 2.03× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,987.6 | 4,425.0 | 2.03× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 236,000.2 | 116,160.0 | 2.03× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,771.4 | 3,823.8 | 2.03× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 3,091.7 | 1,520.8 | 2.03× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,900.1 | 4,375.0 | 2.03× faster |
| add | 1,024 elements | 478.0 | 234.9 | 2.03× faster |
| square | 1,024 elements | 423.7 | 208.2 | 2.03× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 256,080.0 | 125,780.0 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,671.4 | 3,766.7 | 2.04× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 364.2 | 178.8 | 2.04× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,812.5 | 4,812.5 | 2.04× faster |
| Arguments: astype dtype | 8 × 3, float64 | 222.2 | 109.0 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 517.5 | 253.7 | 2.04× faster |
| isfinite | 3 elements | 242.7 | 119.0 | 2.04× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,693.0 | 2,787.7 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 471.7 | 231.0 | 2.04× faster |
| greater | 1,024 elements | 430.1 | 210.5 | 2.04× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,924.6 | 1,430.8 | 2.04× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 365.0 | 178.5 | 2.04× faster |
| isinf | 3 elements | 241.0 | 117.7 | 2.05× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,825.0 | 4,800.0 | 2.05× faster |
| Output reuse: fmin | 512 × 3, float64 | 752.8 | 367.8 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 687.9 | 335.9 | 2.05× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,727.3 | 3,772.7 | 2.05× faster |
| less equal | 1,024 elements | 430.3 | 210.1 | 2.05× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,998.5 | 975.3 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 363.7 | 177.5 | 2.05× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 249,340.0 | 121,659.8 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 605.0 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,061.7 | 1,005.1 | 2.05× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,629.2 | 794.2 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 474.0 | 231.0 | 2.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 734.4 | 357.8 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 515.2 | 251.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,869.1 | 4,317.2 | 2.05× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,833.7 | 2,839.6 | 2.05× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,133.3 | 1,525.0 | 2.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 697.7 | 339.5 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,958.6 | 952.7 | 2.06× faster |
| pow | 3 elements | 280.0 | 136.1 | 2.06× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 412.7 | 200.5 | 2.06× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,998.5 | 970.8 | 2.06× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,030.0 | 500.0 | 2.06× faster |
| signbit | 3 elements | 241.2 | 117.0 | 2.06× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,111.0 | 538.7 | 2.06× faster |
| integer equal | 1,024 elements, int64 | 440.6 | 213.7 | 2.06× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 598,138.9 | 290,015.6 | 2.06× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,500.0 | 2,666.7 | 2.06× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,709.1 | 3,736.4 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,961.7 | 950.8 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,957.8 | 948.8 | 2.06× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,900.0 | 4,312.5 | 2.06× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 402.0 | 194.8 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 511.0 | 247.5 | 2.06× faster |
| Output reuse: divide | 512 × 3, float64 | 630.2 | 305.2 | 2.06× faster |
| Arguments: bincount weights | 8 elements | 365.5 | 177.0 | 2.06× faster |
| Arguments: eye dtype | 512 × 3, int64 | 950.0 | 460.0 | 2.07× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,436.4 | 1,663.6 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 524.7 | 254.0 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 511.5 | 247.5 | 2.07× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,398.7 | 676.8 | 2.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 680.1 | 328.9 | 2.07× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 334.0 | 161.5 | 2.07× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 507.7 | 245.5 | 2.07× faster |
| Output reuse: isfinite | 512 × 3, float64 | 365.8 | 176.8 | 2.07× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 223,282.2 | 107,896.7 | 2.07× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 422,500.4 | 204,140.2 | 2.07× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,883.1 | 909.2 | 2.07× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,995.4 | 1,446.2 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| logical and | 3 elements | 258.7 | 124.8 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 672.3 | 324.2 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,871.4 | 3,795.2 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 696.9 | 335.9 | 2.07× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 627.5 | 302.2 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,350.0 | 650.0 | 2.08× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,783.3 | 2,783.3 | 2.08× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,473.7 | 709.3 | 2.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,727.3 | 3,718.2 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 746.5 | 359.0 | 2.08× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,841.7 | 2,809.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,250.0 | 2.08× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,856.2 | 2,812.8 | 2.08× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,935.4 | 929.2 | 2.08× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| isnan | 3 elements | 248.5 | 119.3 | 2.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 650.0 | 311.7 | 2.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 545.0 | 261.3 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 18,850.0 | 9,037.5 | 2.09× faster |
| Arguments: bincount minlength | 8 elements | 383.0 | 183.5 | 2.09× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,785.8 | 3,728.6 | 2.09× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 254,820.0 | 122,000.0 | 2.09× faster |
| trunc | 1,024 elements | 427.3 | 204.5 | 2.09× faster |
| Arguments: tobytes order | 8 × 3, float64 | 263.3 | 126.0 | 2.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,494.0 | 715.0 | 2.09× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 145,400.0 | 69,566.7 | 2.09× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,913.8 | 915.4 | 2.09× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,020.0 | 966.2 | 2.09× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 226,398.7 | 108,272.0 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 470.7 | 225.0 | 2.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,800.0 | 3,727.3 | 2.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,125.0 | 9,137.5 | 2.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,125.1 | 9,137.5 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 526.0 | 251.3 | 2.09× faster |
| square | 3 elements | 240.2 | 114.8 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 675.8 | 322.7 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 18,850.0 | 9,000.0 | 2.09× faster |
| negative | 1,024 elements | 404.0 | 192.8 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,451.2 | 1,169.5 | 2.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,854.7 | 4,222.7 | 2.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,992.2 | 950.0 | 2.10× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,457.4 | 1,171.5 | 2.10× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,058.5 | 2,882.2 | 2.10× faster |
| Array method: astype | 1,024 elements | 516.1 | 245.5 | 2.10× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 464,820.0 | 221,080.0 | 2.10× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,915.4 | 910.8 | 2.10× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,200.0 | 9,125.1 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 479.8 | 228.0 | 2.10× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,898.8 | 902.2 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 757.2 | 359.8 | 2.10× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 545.8 | 259.2 | 2.11× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 72,633.3 | 34,500.0 | 2.11× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,445.5 | 1,636.4 | 2.11× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,737.5 | 2,250.0 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 434.8 | 206.5 | 2.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,162.6 | 9,100.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,400.0 | 2.11× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,913.8 | 907.7 | 2.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 8,843.4 | 4,193.0 | 2.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,048.0 | 4,286.7 | 2.11× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,988.2 | 941.5 | 2.11× faster |
| fmin.different | 1,024 elements | 462.0 | 218.7 | 2.11× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,238.0 | 7,213.9 | 2.11× faster |
| empty like | 1,024 elements | 237.7 | 112.5 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,034.4 | 4,272.7 | 2.11× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 529.0 | 250.2 | 2.11× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,580.7 | 747.4 | 2.12× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,275.0 | 9,112.5 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,324.6 | 1,098.1 | 2.12× faster |
| isscalar | 1,024 elements | 533.5 | 252.0 | 2.12× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,167,639.8 | 551,440.0 | 2.12× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,448,679.8 | 1,156,319.8 | 2.12× faster |
| Output reuse: sign | 512 × 3, float64 | 898.0 | 424.0 | 2.12× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,499.3 | 7,784.2 | 2.12× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,590.9 | 3,109.1 | 2.12× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,531.4 | 7,326.0 | 2.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,200.0 | 26,033.3 | 2.12× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,636.4 | 3,127.3 | 2.12× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,669.3 | 786.2 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,350.4 | 1,107.0 | 2.12× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,174,820.0 | 553,080.0 | 2.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,166.7 | 25,966.7 | 2.12× faster |
| isscalar | 3 elements | 536.5 | 252.5 | 2.12× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 400.0 | 2.12× faster |
| in-place true divide | 3 elements | 850.0 | 400.0 | 2.12× faster |
| column stack | 1,024 elements | 1,734.0 | 815.7 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 480.5 | 226.0 | 2.13× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,275.0 | 9,062.5 | 2.13× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,437.5 | 9,137.5 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 435.5 | 204.7 | 2.13× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 533.1 | 250.6 | 2.13× faster |
| integer mod | 3 elements, int64 | 265.1 | 124.6 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,466.7 | 26,066.7 | 2.13× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,682.7 | 51,994.7 | 2.13× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 540.0 | 2.13× faster |
| integer remainder | 3 elements, int64 | 255.1 | 119.8 | 2.13× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,566.7 | 26,066.7 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,350.0 | 9,075.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,700.0 | 26,100.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,700.0 | 26,100.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,566.7 | 26,033.3 | 2.13× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 544.5 | 255.1 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 488.0 | 228.5 | 2.14× faster |
| integer add | 1,024 elements, int64 | 485.9 | 227.4 | 2.14× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,955.4 | 915.4 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 694.5 | 325.0 | 2.14× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,041.5 | 955.2 | 2.14× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 446.0 | 208.5 | 2.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,833.4 | 26,100.0 | 2.14× faster |
| integer operator.greater | 1,024 elements, int64 | 438.7 | 204.9 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 459.4 | 214.6 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 547.5 | 255.7 | 2.14× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 721.0 | 336.7 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.7 | 1,099.2 | 2.14× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,487.0 | 2,560.0 | 2.14× faster |
| rint | 1,024 elements | 414.2 | 193.3 | 2.14× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,123.8 | 990.5 | 2.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 9,700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 669.5 | 312.1 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,800.0 | 26,000.0 | 2.15× faster |
| array | 3 elements | 229.8 | 107.0 | 2.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,618.3 | 3,081.8 | 2.15× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 323,381.6 | 150,540.7 | 2.15× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,320.0 | 1,080.0 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 441.7 | 205.6 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,933.3 | 26,033.3 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,503.1 | 1,164.8 | 2.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 669.9 | 311.7 | 2.15× faster |
| maximum | 3 elements | 255.6 | 118.8 | 2.15× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,058.5 | 1,421.5 | 2.15× faster |
| size | 1,024 elements | 198.0 | 92.0 | 2.15× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,654.5 | 3,090.9 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,011.7 | 934.4 | 2.15× faster |
| ndim | 1,024 elements | 161.5 | 75.0 | 2.15× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,258.5 | 9,402.2 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 703.1 | 325.8 | 2.16× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,882.8 | 872.3 | 2.16× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 45,889.5 | 21,237.2 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 745.3 | 344.5 | 2.16× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,320.0 | 610.0 | 2.16× faster |
| Arguments: unravel index order | 8 coordinates, F order | 711.3 | 328.5 | 2.17× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 249,220.0 | 115,080.0 | 2.17× faster |
| signbit | 1,024 elements | 364.5 | 168.3 | 2.17× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,070.0 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,900.0 | 2.17× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,451,499.6 | 1,130,439.8 | 2.17× faster |
| ndim | 3 elements | 160.5 | 74.0 | 2.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 3,839.0 | 1,769.5 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 8,800.0 | 2.17× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 39,462.5 | 18,173.5 | 2.17× faster |
| isfinite | 1,024 elements | 393.3 | 181.0 | 2.17× faster |
| size | 3 elements | 200.0 | 92.0 | 2.17× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,864.2 | 1,777.2 | 2.17× faster |
| invert | 3 elements | 227.0 | 104.4 | 2.17× faster |
| rint | 3 elements | 237.8 | 109.2 | 2.18× faster |
| unravel index | 3 elements | 523.0 | 240.3 | 2.18× faster |
| floor | 1,024 elements | 414.8 | 190.5 | 2.18× faster |
| right shift | 1,024 elements | 599.9 | 275.4 | 2.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 740.6 | 339.8 | 2.18× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,582.5 | 726.0 | 2.18× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 36,312.5 | 16,637.5 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 361.7 | 165.6 | 2.18× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,460.0 | 2,498.5 | 2.19× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 3,033.3 | 1,387.5 | 2.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 3,949.2 | 1,805.5 | 2.19× faster |
| power | 3 elements | 281.0 | 128.4 | 2.19× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,765.0 | 2,635.0 | 2.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,684.2 | 1,226.3 | 2.19× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,721.5 | 1,698.4 | 2.19× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 7,031.0 | 3,207.0 | 2.19× faster |
| operator.floordiv | 3 elements | 274.2 | 125.1 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 363.3 | 165.6 | 2.19× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,682.5 | 1,222.8 | 2.19× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 404.8 | 184.5 | 2.19× faster |
| Array method: max | 1,024 elements | 503.0 | 229.3 | 2.19× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 3,062.5 | 1,395.8 | 2.19× faster |
| not equal | 1,024 elements | 469.5 | 213.8 | 2.20× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 39,424.5 | 17,942.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 690.6 | 314.1 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 723.4 | 328.9 | 2.20× faster |
| fromiter | 3 elements | 443.3 | 201.5 | 2.20× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,755.5 | 3,525.5 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 500.0 | 2.20× faster |
| in-place true divide | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,549.0 | 704.0 | 2.20× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 256.5 | 116.5 | 2.20× faster |
| integer minimum | 3 elements, int64 | 249.6 | 113.3 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,096.9 | 951.6 | 2.20× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,190.0 | 540.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 707.0 | 320.3 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,335.5 | 1,057.8 | 2.21× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,922.2 | 2,682.2 | 2.21× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 217,020.2 | 98,240.0 | 2.21× faster |
| integer maximum | 3 elements, int64 | 265.2 | 120.0 | 2.21× faster |
| Arguments: transpose axes | 8 × 3, float64 | 384.8 | 174.0 | 2.21× faster |
| Output reuse: equal | 512 × 3, float64 | 525.3 | 237.5 | 2.21× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 693.8 | 313.7 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 562.0 | 254.0 | 2.21× faster |
| integer not equal | 1,024 elements, int64 | 465.3 | 210.2 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 735.5 | 332.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,973.4 | 890.6 | 2.22× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.0 | 370.0 | 2.22× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,575.0 | 3,868.7 | 2.22× faster |
| Arguments: eye dtype | 8 × 3, int64 | 770.0 | 347.2 | 2.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 221.5 | 99.8 | 2.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 687.1 | 309.4 | 2.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 527.7 | 237.5 | 2.22× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,783.5 | 3,502.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 658.2 | 296.1 | 2.22× faster |
| Output reuse: greater | 512 × 3, float64 | 528.0 | 237.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 4,700.0 | 2.22× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,408.8 | 1,981.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,983.2 | 890.6 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 675.0 | 303.1 | 2.23× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,225.0 | 1,895.8 | 2.23× faster |
| Output reuse: add | 1,024 elements, packed float64 | 421.3 | 189.0 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.2 | 317.6 | 2.23× faster |
| hypot | 3 elements | 267.1 | 119.6 | 2.23× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 306,180.0 | 137,040.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,988.3 | 889.8 | 2.23× faster |
| Array method: min | 1,024 elements | 487.6 | 218.2 | 2.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 4,041.7 | 1,807.3 | 2.24× faster |
| Output reuse: radians | 8 × 3, float64 | 218.7 | 97.8 | 2.24× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,127.3 | 3,181.9 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 632.0 | 282.0 | 2.24× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,952.5 | 6,671.3 | 2.24× faster |
| 2D vector component-wise division | pre-existing rows | 281.8 | 125.7 | 2.24× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,625.0 | 2,062.5 | 2.24× faster |
| minimum | 3 elements | 267.5 | 119.2 | 2.24× faster |
| ceil | 1,024 elements | 407.0 | 181.4 | 2.24× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,124.6 | 1,392.3 | 2.24× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 300,520.0 | 133,900.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 4,700.0 | 2.24× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,962.5 | 874.2 | 2.24× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,350.0 | 1,937.5 | 2.25× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,912.2 | 2,632.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 604.7 | 269.0 | 2.25× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,029.2 | 3,126.2 | 2.25× faster |
| integer operator.less equal | 1,024 elements, int64 | 462.9 | 205.9 | 2.25× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 243.0 | 108.0 | 2.25× faster |
| Output reuse: isinf | 512 × 3, float64 | 379.2 | 168.5 | 2.25× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,068.3 | 918.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 734.0 | 325.8 | 2.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 379.7 | 168.5 | 2.25× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,154.5 | 3,172.7 | 2.26× faster |
| nanmax | 1,024 elements, finite/NaN | 1,875.8 | 831.0 | 2.26× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,198.7 | 1,416.8 | 2.26× faster |
| absolute | 1,024 elements | 414.0 | 183.2 | 2.26× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,575.3 | 696.9 | 2.26× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,694.8 | 749.5 | 2.26× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,521.1 | 3,765.5 | 2.26× faster |
| fabs | 3 elements | 238.3 | 105.3 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 576.6 | 254.7 | 2.26× faster |
| logical and | 1,024 elements | 766.2 | 338.5 | 2.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 537.3 | 237.3 | 2.26× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 217,040.4 | 95,820.0 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 540.6 | 238.7 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.0 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 651.6 | 287.5 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| Arguments: fromiter count | 8 Python integers | 543.5 | 239.7 | 2.27× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,552.4 | 3,328.6 | 2.27× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,682.5 | 1,622.7 | 2.27× faster |
| trunc | 3 elements | 242.3 | 106.8 | 2.27× faster |
| Output reuse: clip | 512 × 3, float64 | 1,712.5 | 754.3 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 550.0 | 2.27× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,000.0 | 440.0 | 2.27× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.9 | 262.5 | 2.27× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,154.5 | 3,145.5 | 2.27× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,915.7 | 2,600.2 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 606.2 | 266.4 | 2.28× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,934.9 | 2,607.2 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,471.1 | 1,085.5 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 723.8 | 318.0 | 2.28× faster |
| bitwise invert | 3 elements | 227.5 | 99.9 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,047.3 | 898.4 | 2.28× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,466.7 | 3,276.2 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,154.7 | 945.3 | 2.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.8 | 102.1 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 729.3 | 319.9 | 2.28× faster |
| Output reuse: subtract | 512 × 3, float64 | 560.2 | 245.8 | 2.28× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 256.5 | 112.5 | 2.28× faster |
| 3D vector absolute value | pre-existing rows | 229.0 | 100.4 | 2.28× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,039.2 | 894.0 | 2.28× faster |
| Array protocol: unpickle | 3 int64 elements | 2,551.2 | 1,118.0 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 542.2 | 237.5 | 2.28× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 440,356.3 | 192,893.7 | 2.28× faster |
| left shift | 1,024 elements | 544.0 | 238.2 | 2.28× faster |
| logical not | 3 elements | 230.4 | 100.8 | 2.28× faster |
| Output reuse: less | 512 × 3, float64 | 545.7 | 238.8 | 2.29× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,628.6 | 1,587.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,750.0 | 4,700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 536.7 | 234.4 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 564.7 | 246.5 | 2.29× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,604.8 | 3,319.0 | 2.29× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,462.5 | 6,745.1 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 637.9 | 278.1 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 621.9 | 271.1 | 2.29× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,270.8 | 1,858.3 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 538.3 | 234.0 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 458.5 | 199.3 | 2.30× faster |
| Arguments: sort axis | 8 × 3, float64 | 781.5 | 339.5 | 2.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,200.0 | 3,127.3 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 622.7 | 270.3 | 2.30× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,811.3 | 6,428.8 | 2.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 574.2 | 249.2 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 736.3 | 319.5 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.5 | 237.1 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 725.8 | 314.8 | 2.31× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 235.7 | 102.3 | 2.31× faster |
| atleast 1d | 1,024 elements | 204.7 | 88.8 | 2.31× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,970.8 | 854.2 | 2.31× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,558.0 | 3,275.5 | 2.31× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,246.6 | 2,706.6 | 2.31× faster |
| bitwise not | 3 elements | 228.7 | 99.1 | 2.31× faster |
| copysign | 1,024 elements | 739.0 | 320.0 | 2.31× faster |
| atleast 1d | 3 elements | 206.7 | 89.5 | 2.31× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,608.2 | 695.9 | 2.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,230.5 | 1,397.8 | 2.31× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,516.7 | 1,954.2 | 2.31× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 780.0 | 337.2 | 2.31× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,600.0 | 691.5 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 370.7 | 160.2 | 2.31× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,150.0 | 1,791.7 | 2.32× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,690.5 | 3,319.0 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 540.2 | 232.8 | 2.32× faster |
| column stack | 3 elements | 1,159.8 | 499.7 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 568.0 | 244.5 | 2.32× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,936.1 | 2,554.8 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 540.2 | 232.4 | 2.32× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 821.0 | 353.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 539.8 | 232.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 232.0 | 2.33× faster |
| abs | 1,024 elements | 426.7 | 183.4 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 559.0 | 240.2 | 2.33× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.2 | 206.3 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 542.2 | 232.8 | 2.33× faster |
| divmod | 1,024 elements | 5,266.6 | 2,261.4 | 2.33× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,450.5 | 1,481.2 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,095.0 | 470.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 609.8 | 261.7 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 540.6 | 232.0 | 2.33× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,488.1 | 3,642.7 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,069.9 | 888.3 | 2.33× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,363.2 | 3,585.2 | 2.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 4,082.5 | 1,750.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,676.0 | 5,427.8 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 688.3 | 294.5 | 2.34× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,666.7 | 1,995.8 | 2.34× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,887.5 | 1,662.5 | 2.34× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,333.3 | 1,425.0 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.3 | 243.7 | 2.34× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,266.7 | 8,233.3 | 2.34× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,888.0 | 8,925.5 | 2.34× faster |
| operator.right shift | 1,024 elements | 607.8 | 259.6 | 2.34× faster |
| abs | 3 elements | 229.9 | 98.1 | 2.34× faster |
| integer floor divide | 1,024 elements, int64 | 1,221.5 | 521.4 | 2.34× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,147.5 | 2,621.0 | 2.35× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,990.5 | 848.5 | 2.35× faster |
| integer operator.add | 1,024 elements, int64 | 531.1 | 226.1 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 530.5 | 225.8 | 2.35× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,471.7 | 1,476.3 | 2.35× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,670.0 | 1,560.0 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 698.4 | 296.9 | 2.35× faster |
| reshape | 1,024 elements | 515.5 | 219.0 | 2.35× faster |
| integer abs | 3 elements, int64 | 225.7 | 95.8 | 2.36× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 485,256.6 | 205,909.4 | 2.36× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,145.8 | 1,758.3 | 2.36× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,083.3 | 883.3 | 2.36× faster |
| integer negative | 3 elements, int64 | 236.0 | 100.1 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 731.6 | 310.2 | 2.36× faster |
| Output reuse: concatenate | 8 × 3, float64 | 475.7 | 201.5 | 2.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 527.7 | 223.4 | 2.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,370.0 | 580.0 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 690.2 | 292.2 | 2.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 712.5 | 301.6 | 2.36× faster |
| integer absolute | 3 elements, int64 | 226.2 | 95.7 | 2.36× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 285,009.5 | 120,549.7 | 2.36× faster |
| atleast 2d | 3 elements | 386.0 | 163.3 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 698.4 | 295.3 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 545.3 | 230.5 | 2.37× faster |
| Output reuse: floor divide | 8 × 3, float64 | 428.5 | 181.0 | 2.37× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 374,944.1 | 158,375.2 | 2.37× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,439.7 | 3,564.7 | 2.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 531.2 | 224.2 | 2.37× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,370.0 | 1,000.0 | 2.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,781.0 | 3,281.0 | 2.37× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,175.0 | 2,181.0 | 2.37× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,595.9 | 672.2 | 2.37× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,225.0 | 1,779.2 | 2.37× faster |
| Arguments: diag offset | 512 × 3, float64 | 760.0 | 320.0 | 2.37× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,192.5 | 2,185.5 | 2.38× faster |
| sqrt | 3 elements | 222.2 | 93.5 | 2.38× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,199.6 | 1,346.3 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.9 | 240.6 | 2.38× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 286,010.0 | 120,335.5 | 2.38× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,643.9 | 691.2 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 269.9 | 113.2 | 2.38× faster |
| integer operator.negative | 3 elements, int64 | 246.9 | 103.5 | 2.39× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,697.9 | 711.3 | 2.39× faster |
| logical or | 1,024 elements | 810.4 | 339.4 | 2.39× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,567.2 | 3,587.2 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.8 | 229.7 | 2.39× faster |
| operator.left shift | 1,024 elements | 572.9 | 239.8 | 2.39× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,614.4 | 675.3 | 2.39× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,726.2 | 3,649.7 | 2.39× faster |
| Output reuse: signbit | 512 × 3, float64 | 343.7 | 143.7 | 2.39× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,231.3 | 933.0 | 2.39× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,136.4 | 5,490.9 | 2.39× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,880.7 | 786.0 | 2.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,851.0 | 2,444.8 | 2.39× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,100.0 | 5,472.7 | 2.39× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,591.8 | 664.9 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.0 | 228.9 | 2.39× faster |
| copysign | 3 elements | 260.5 | 108.8 | 2.40× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,590.7 | 662.9 | 2.40× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 86,566.7 | 36,066.7 | 2.40× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 301,000.0 | 125,380.0 | 2.40× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 899.3 | 374.5 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 657.0 | 273.4 | 2.40× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,769.0 | 1,983.7 | 2.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,062.5 | 7,925.1 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,183.6 | 907.8 | 2.41× faster |
| diag | 32 elements | 1,026.5 | 426.8 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,419.1 | 1,005.1 | 2.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.1 | 223.0 | 2.41× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 85,600.0 | 35,533.3 | 2.41× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,589.7 | 659.8 | 2.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 693.8 | 287.9 | 2.41× faster |
| add | 3 elements | 255.1 | 105.8 | 2.41× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,677.3 | 695.9 | 2.41× faster |
| arange | 3 elements | 298.3 | 123.7 | 2.41× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,333.3 | 8,433.3 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 227.7 | 2.41× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 85,600.3 | 35,466.7 | 2.41× faster |
| positive | 3 elements | 225.8 | 93.6 | 2.41× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,694.8 | 702.1 | 2.41× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,112.5 | 7,912.5 | 2.42× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 85,200.3 | 35,266.7 | 2.42× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,586.6 | 656.7 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,171.1 | 898.4 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| unravel index | 1,024 elements | 1,832.7 | 758.2 | 2.42× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 297,000.0 | 122,860.0 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 539.5 | 223.0 | 2.42× faster |
| result type | 3 elements | 166.8 | 68.9 | 2.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 18,837.5 | 7,787.5 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,171.5 | 897.7 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,179.3 | 900.4 | 2.42× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 543.0 | 224.2 | 2.42× faster |
| integer positive | 3 elements, int64 | 236.4 | 97.6 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 227.4 | 93.9 | 2.42× faster |
| sign | 3 elements | 240.1 | 99.0 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 629.3 | 259.4 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 606.6 | 250.0 | 2.43× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,091.0 | 5,390.9 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,162.5 | 7,887.5 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 650.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 607.8 | 250.0 | 2.43× faster |
| atleast 2d | 1,024 elements | 392.8 | 161.5 | 2.43× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,597.3 | 3,534.2 | 2.43× faster |
| bincount | 3 elements | 258.5 | 106.3 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 740.2 | 303.9 | 2.44× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,983.9 | 2,456.6 | 2.44× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 22,170.8 | 9,100.8 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,523.0 | 1,035.5 | 2.44× faster |
| copy | 1,024 elements | 485.0 | 198.8 | 2.44× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,822.1 | 1,565.1 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 605.1 | 247.7 | 2.44× faster |
| fmin | 3 elements | 284.8 | 116.5 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 608.2 | 248.8 | 2.44× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,200.0 | 5,400.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| frombuffer | 1,024 elements | 237.3 | 97.0 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 567.6 | 232.0 | 2.45× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,766.7 | 4,400.0 | 2.45× faster |
| Arguments: interp boundaries | 8 elements | 960.7 | 392.3 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,262.5 | 7,862.5 | 2.45× faster |
| Output reuse: not equal | 512 × 3, float64 | 579.5 | 236.5 | 2.45× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,952.3 | 796.5 | 2.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 699.2 | 285.2 | 2.45× faster |
| fmax | 3 elements | 282.8 | 115.3 | 2.45× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 550.0 | 2.45× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,105.0 | 9,004.0 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 488.1 | 198.7 | 2.46× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 328,680.0 | 133,780.0 | 2.46× faster |
| integer positive | 1,024 elements, int64 | 471.8 | 191.9 | 2.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,100.0 | 22,400.0 | 2.46× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,292.4 | 2,557.5 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 534.8 | 217.2 | 2.46× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 999.8 | 406.0 | 2.46× faster |
| searchsorted | 1,024 elements | 9,245.5 | 3,752.7 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.8 | 953.9 | 2.46× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,802.7 | 3,571.7 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 499.7 | 202.7 | 2.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 55,466.7 | 22,500.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,176.0 | 2,503.2 | 2.47× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 541.8 | 219.5 | 2.47× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,027.0 | 4,462.2 | 2.47× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,567.0 | 3,463.9 | 2.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,566.7 | 22,466.7 | 2.47× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 876.5 | 354.2 | 2.47× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,600.0 | 22,466.7 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 429.3 | 173.4 | 2.48× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,433.5 | 1,386.5 | 2.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 611.3 | 246.5 | 2.48× faster |
| negative | 3 elements | 231.5 | 93.3 | 2.48× faster |
| logical or | 3 elements | 257.1 | 103.7 | 2.48× faster |
| frombuffer | 3 elements | 239.5 | 96.5 | 2.48× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,158.6 | 1,272.7 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 430.5 | 173.4 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,900.0 | 2.48× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,001.5 | 42,280.2 | 2.48× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,347.0 | 6,176.8 | 2.48× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,700.0 | 22,400.0 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 614.1 | 246.9 | 2.49× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,564.5 | 5,451.8 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,700.0 | 2.49× faster |
| bitwise not | 1,024 elements | 482.4 | 193.7 | 2.49× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 486.5 | 195.3 | 2.49× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,504.4 | 7,023.6 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 713.3 | 285.9 | 2.49× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,866.7 | 1,550.0 | 2.49× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.2 | 227.3 | 2.49× faster |
| integer divmod | 1,024 elements, int64 | 1,946.6 | 780.2 | 2.50× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 93,933.3 | 37,600.0 | 2.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,088.0 | 4,435.3 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 2,800.0 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 256.2 | 102.4 | 2.50× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,931.7 | 771.8 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 614.1 | 245.3 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,390.6 | 954.7 | 2.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,589.7 | 1,033.0 | 2.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 421.3 | 168.0 | 2.51× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 73,666.7 | 29,366.7 | 2.51× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,381.1 | 3,341.0 | 2.51× faster |
| bool | scalar 1,024 | 193.3 | 77.0 | 2.51× faster |
| round.decimals | 3 elements | 1,684.5 | 671.0 | 2.51× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 633.6 | 252.3 | 2.51× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,511.7 | 2,592.8 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 4,300.0 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.0 | 272.3 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,403.5 | 956.3 | 2.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,268.7 | 902.3 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 671.9 | 267.2 | 2.51× faster |
| bool | scalar 3 | 193.0 | 76.8 | 2.51× faster |
| result type | 1,024 elements | 173.6 | 69.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,393.8 | 951.6 | 2.52× faster |
| Arguments: diag offset | 8 × 3, float64 | 710.5 | 282.2 | 2.52× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,112.5 | 1,633.3 | 2.52× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,219.0 | 881.0 | 2.52× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.0 | 221.9 | 2.52× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 620.3 | 246.1 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.8 | 951.6 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,530.1 | 1,003.1 | 2.52× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,357.5 | 3,709.5 | 2.52× faster |
| less | 3 elements | 258.2 | 102.3 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 617.2 | 244.5 | 2.52× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,208.3 | 1,666.7 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,984.2 | 785.6 | 2.53× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,183.4 | 1,654.2 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,750.0 | 4,250.0 | 2.53× faster |
| floor | 3 elements | 237.4 | 93.8 | 2.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 756.2 | 298.8 | 2.53× faster |
| Arguments: interp boundaries | 512 elements | 2,000.0 | 790.0 | 2.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 754.0 | 297.7 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 218.4 | 2.53× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,450.0 | 2,940.0 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 639.5 | 252.3 | 2.53× faster |
| Output reuse: sqrt | 8 × 3, float64 | 201.5 | 79.5 | 2.53× faster |
| Output reuse: square | 8 × 3, float64 | 206.0 | 81.3 | 2.54× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,564.3 | 3,377.2 | 2.54× faster |
| integer absolute | 1,024 elements, int64 | 487.8 | 192.3 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,100.0 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.5 | 242.2 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,862.5 | 734.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 648.8 | 255.5 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.4 | 230.1 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 705.5 | 277.7 | 2.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,100.0 | 1,220.0 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 211.7 | 2.54× faster |
| absolute | 3 elements | 238.8 | 93.9 | 2.54× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,145.0 | 450.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,775.8 | 1,876.0 | 2.55× faster |
| logical xor | 3 elements | 267.6 | 105.1 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 973.0 | 382.0 | 2.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,281.6 | 1,287.1 | 2.55× faster |
| nanmin | 1,024 elements, finite/NaN | 1,875.3 | 735.5 | 2.55× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,200.0 | 4,000.0 | 2.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 97,533.3 | 38,233.3 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,269.1 | 889.5 | 2.55× faster |
| arange: integer step float dtype | 10,000 elements | 3,716.0 | 1,456.5 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 654.7 | 256.3 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.0 | 450.0 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 643.0 | 251.6 | 2.56× faster |
| operator.floordiv | 1,024 elements | 1,248.2 | 488.3 | 2.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 215.6 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 540.2 | 210.9 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 406.2 | 158.6 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.5 | 239.8 | 2.56× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,639.5 | 3,368.6 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 561.3 | 218.8 | 2.57× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 5,965.5 | 2,324.7 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,276.9 | 2,442.1 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.9 | 264.8 | 2.57× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,227.2 | 2,422.0 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,976.5 | 768.3 | 2.57× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 400.0 | 2.57× faster |
| integer power | 3 elements, int64 | 255.1 | 99.0 | 2.58× faster |
| floor divide | 3 elements | 258.6 | 100.4 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.9 | 221.9 | 2.58× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,458.8 | 2,891.5 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 242.9 | 94.2 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 592.6 | 229.7 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 409.4 | 158.6 | 2.58× faster |
| invert | 1,024 elements | 481.9 | 186.7 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 436.7 | 169.1 | 2.58× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 8,253.0 | 3,191.5 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,335.9 | 903.1 | 2.59× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,170.8 | 839.3 | 2.59× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,847.0 | 714.0 | 2.59× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,740.0 | 2,990.0 | 2.59× faster |
| around.decimals | 3 elements | 1,585.8 | 612.5 | 2.59× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,114.5 | 25,528.0 | 2.59× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,316.5 | 1,280.2 | 2.59× faster |
| bitwise invert | 1,024 elements | 479.8 | 185.1 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,600.0 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 733.6 | 282.8 | 2.59× faster |
| arange: fractional step | 10,000 elements | 3,853.0 | 1,485.0 | 2.59× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,000.0 | 1,156.1 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.4 | 209.4 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.7 | 239.1 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 748.0 | 288.0 | 2.60× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 33,851.0 | 13,020.5 | 2.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.5 | 210.2 | 2.60× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,821.2 | 72,603.7 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,338.7 | 898.8 | 2.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 216.3 | 83.0 | 2.61× faster |
| divide | 3 elements | 247.5 | 95.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,338.7 | 896.9 | 2.61× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,566.7 | 2,133.3 | 2.61× faster |
| shape | 1,024 elements | 182.8 | 70.0 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,314.5 | 886.3 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 650.8 | 249.2 | 2.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 628.9 | 240.6 | 2.61× faster |
| multiply | 3 elements | 253.8 | 97.1 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,738.3 | 664.8 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,358.6 | 901.6 | 2.62× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,745.6 | 1,049.1 | 2.62× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 298,540.0 | 114,060.0 | 2.62× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,869.0 | 714.0 | 2.62× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,253.3 | 2,387.9 | 2.62× faster |
| integer operator.positive | 1,024 elements, int64 | 490.0 | 187.1 | 2.62× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,236.7 | 4,288.8 | 2.62× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,793.3 | 3,355.8 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,700.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 650.0 | 247.7 | 2.62× faster |
| ceil | 3 elements | 232.8 | 88.6 | 2.63× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,275.4 | 2,389.2 | 2.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,060.0 | 4,970.0 | 2.63× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,140.0 | 5,000.0 | 2.63× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,990,339.6 | 756,779.8 | 2.63× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,610.0 | 32,160.0 | 2.63× faster |
| greater equal | 3 elements | 257.6 | 97.9 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,319.9 | 881.6 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| 3D vector unary plus | pre-existing rows | 246.6 | 93.7 | 2.63× faster |
| round.decimals | 1,024 elements | 2,406.2 | 913.7 | 2.63× faster |
| full | 1,024 elements | 752.5 | 285.7 | 2.63× faster |
| around.decimals | 1,024 elements | 2,237.3 | 849.5 | 2.63× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,156.2 | 71,426.7 | 2.63× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 98,207.2 | 37,275.5 | 2.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 210.2 | 2.64× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,716.5 | 38,583.5 | 2.64× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,531.4 | 2,476.8 | 2.64× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 187,427.5 | 71,069.2 | 2.64× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,691.2 | 5,947.0 | 2.64× faster |
| integer less equal | 3 elements, int64 | 265.9 | 100.8 | 2.64× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,554.8 | 2,483.6 | 2.64× faster |
| shape | 3 elements | 183.5 | 69.5 | 2.64× faster |
| Output reuse: sign | 8 × 3, float64 | 215.3 | 81.5 | 2.64× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 544.0 | 205.7 | 2.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.7 | 246.9 | 2.64× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,928.1 | 1,107.0 | 2.65× faster |
| diag | 3 elements | 760.5 | 287.5 | 2.65× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 96,683.5 | 36,546.2 | 2.65× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.7 | 107.2 | 2.65× faster |
| true divide | 3 elements | 266.1 | 100.6 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 691.5 | 261.0 | 2.65× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,986.0 | 40,748.7 | 2.65× faster |
| subtract | 3 elements | 269.9 | 101.8 | 2.65× faster |
| Array method: prod | 3 elements | 432.7 | 163.2 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,314.5 | 871.9 | 2.65× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,165.5 | 45,593.0 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.2 | 246.9 | 2.66× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,170.0 | 440.0 | 2.66× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,534.3 | 3,209.4 | 2.66× faster |
| integer operator.positive | 3 elements, int64 | 248.3 | 93.3 | 2.66× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,928.1 | 724.6 | 2.66× faster |
| arange: descending float | 10,000 elements | 3,961.5 | 1,488.0 | 2.66× faster |
| integer add | 3 elements, int64 | 252.3 | 94.8 | 2.66× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,338.7 | 45,943.7 | 2.66× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,282.7 | 856.7 | 2.66× faster |
| less equal | 3 elements | 261.3 | 98.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 450.0 | 2.67× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,902.0 | 1,837.0 | 2.67× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,257.8 | 2,345.1 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,950.0 | 4,100.0 | 2.67× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 184,306.7 | 68,952.2 | 2.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,370.0 | 5,000.0 | 2.67× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,857.9 | 1,068.4 | 2.67× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,279.3 | 3,093.7 | 2.68× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,173.5 | 2,677.8 | 2.68× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,792.2 | 3,281.9 | 2.68× faster |
| 2D vector negation | pre-existing rows | 246.8 | 92.1 | 2.68× faster |
| greater | 3 elements | 260.4 | 97.2 | 2.68× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,087,679.4 | 1,525,119.8 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,650.0 | 3,600.0 | 2.68× faster |
| right shift | 3 elements | 256.3 | 95.6 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 631.3 | 235.2 | 2.68× faster |
| transpose | 16 × 64 | 314.7 | 117.3 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.9 | 240.2 | 2.68× faster |
| integer pow | 3 elements, int64 | 265.2 | 98.7 | 2.69× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 101,480.7 | 37,741.2 | 2.69× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,953.8 | 726.5 | 2.69× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,375.5 | 1,255.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 3,600.0 | 2.69× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,616.7 | 2,083.3 | 2.70× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 97,423.5 | 36,121.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,646.9 | 981.2 | 2.70× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 319,060.4 | 118,260.2 | 2.70× faster |
| integer operator.invert | 1,024 elements, int64 | 484.3 | 179.4 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| count nonzero | 3 elements | 227.7 | 84.2 | 2.70× faster |
| integer greater equal | 3 elements, int64 | 256.4 | 94.8 | 2.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 307,340.0 | 113,660.0 | 2.70× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,475.7 | 2,394.2 | 2.70× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 184,451.0 | 68,141.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| integer not equal | 3 elements, int64 | 256.1 | 94.6 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 647.7 | 239.1 | 2.71× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,307.0 | 1,589.5 | 2.71× faster |
| integer greater | 3 elements, int64 | 256.8 | 94.8 | 2.71× faster |
| Arguments: unique equal nan | 512 elements | 7,485.0 | 2,760.0 | 2.71× faster |
| integer less | 3 elements, int64 | 256.2 | 94.5 | 2.71× faster |
| arange: integer step | 10,000 elements | 3,548.8 | 1,307.5 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,899.2 | 699.7 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,005.5 | 1,843.0 | 2.72× faster |
| integer equal | 3 elements, int64 | 266.6 | 98.1 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 919.1 | 338.3 | 2.72× faster |
| eye | 2 × 2 | 741.5 | 272.8 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 601.2 | 221.1 | 2.72× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 187,711.2 | 69,025.5 | 2.72× faster |
| Array protocol: pickle | 3 int64 elements | 4,108.3 | 1,510.4 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 650.8 | 239.1 | 2.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 720.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,398.8 | 880.5 | 2.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,213.0 | 445.0 | 2.73× faster |
| reshape | 3 elements | 540.5 | 198.0 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 708.2 | 259.4 | 2.73× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 936,000.0 | 342,719.8 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 4,300.0 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 653.5 | 239.1 | 2.73× faster |
| transpose | 1 × 3 | 322.0 | 117.8 | 2.73× faster |
| diagonal | 1 × 3 | 538.3 | 196.8 | 2.74× faster |
| diagonal | 32 × 32 | 539.7 | 197.2 | 2.74× faster |
| Array method: min | 3 elements | 376.5 | 137.6 | 2.74× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,352.7 | 859.7 | 2.74× faster |
| Output reuse: invert | 512 × 3, int64 | 499.5 | 182.3 | 2.74× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 422.8 | 154.0 | 2.75× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,140.5 | 1,871.0 | 2.75× faster |
| Output reuse: floor | 8 × 3, float64 | 207.5 | 75.5 | 2.75× faster |
| full like | 1,024 elements | 872.0 | 317.3 | 2.75× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,467.5 | 11,082.0 | 2.75× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,481.0 | 11,086.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,400.0 | 2.75× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 214,400.0 | 77,940.0 | 2.75× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,572.0 | 5,656.0 | 2.75× faster |
| ones | 1,024 elements | 834.0 | 302.9 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 654.3 | 237.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| 2D vector unary plus | pre-existing rows | 259.0 | 94.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,399.2 | 870.3 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,391.8 | 866.8 | 2.76× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,633.3 | 5,300.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 252.5 | 91.4 | 2.76× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,421.7 | 1,238.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.8 | 240.6 | 2.76× faster |
| remainder | 3 elements | 258.9 | 93.7 | 2.76× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 426.5 | 154.2 | 2.76× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,996,159.6 | 721,680.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,350.0 | 4,100.0 | 2.77× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 485.3 | 175.3 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,076.2 | 1,832.2 | 2.77× faster |
| arange | 1,024 elements | 641.7 | 231.5 | 2.77× faster |
| bitwise or | 3 elements | 253.3 | 91.3 | 2.77× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.3 | 238.3 | 2.78× faster |
| Output reuse: abs | 8 × 3, float64 | 208.3 | 75.0 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 648.8 | 233.6 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,647.3 | 952.7 | 2.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,085.3 | 1,470.2 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 4,100.0 | 2.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 649.6 | 233.6 | 2.78× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,913,759.6 | 687,200.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 699.9 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,100.0 | 4,700.0 | 2.79× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 698.7 | 250.5 | 2.79× faster |
| Output reuse: rint | 8 × 3, float64 | 202.2 | 72.5 | 2.79× faster |
| equal | 3 elements | 270.9 | 97.1 | 2.79× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,277.8 | 815.8 | 2.79× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,766.7 | 13,166.7 | 2.79× faster |
| Output reuse: negative | 8 × 3, float64 | 209.5 | 75.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.9 | 905.5 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,442.6 | 873.4 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 4,250.0 | 2.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| vstack | 1,024 elements | 1,685.8 | 601.7 | 2.80× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,160.7 | 1,128.3 | 2.80× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,490.9 | 1,245.5 | 2.80× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,496.2 | 1,246.8 | 2.80× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,194.5 | 2,922.0 | 2.80× faster |
| bitwise xor | 3 elements | 255.5 | 91.1 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,100.0 | 2.80× faster |
| not equal | 3 elements | 273.8 | 97.6 | 2.81× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,839.9 | 3,862.6 | 2.81× faster |
| floor divide | 1,024 elements | 5,231.7 | 1,863.9 | 2.81× faster |
| eye | 32 × 32 | 1,043.3 | 371.5 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.8 | 219.5 | 2.81× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 704.3 | 250.5 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.3 | 232.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,531.6 | 900.4 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,526.2 | 898.4 | 2.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 206.7 | 73.5 | 2.81× faster |
| logical and: int64 / float scalar | 576 elements | 1,040.0 | 369.5 | 2.81× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,304.2 | 1,529.2 | 2.81× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 706.0 | 250.8 | 2.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 384.3 | 136.5 | 2.82× faster |
| left shift | 3 elements | 251.4 | 89.2 | 2.82× faster |
| Arguments: interp period | 512 elements | 9,695.0 | 3,440.0 | 2.82× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 255,666.7 | 90,640.2 | 2.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 209.5 | 74.2 | 2.82× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,232.2 | 66,683.0 | 2.82× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,316.7 | 1,529.2 | 2.82× faster |
| Arguments: bincount weights | 512 elements | 960.0 | 340.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.0 | 215.6 | 2.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,130.0 | 400.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,540.2 | 898.4 | 2.83× faster |
| Array method: all | 1,024 elements | 817.9 | 289.2 | 2.83× faster |
| nonzero | 3 elements | 445.5 | 157.5 | 2.83× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,049.1 | 1,077.2 | 2.83× faster |
| arange: float dtype | 576 elements | 484.3 | 171.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.4 | 235.9 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| mod | 3 elements | 267.9 | 94.6 | 2.83× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,550.9 | 2,311.3 | 2.83× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,888.0 | 666.0 | 2.83× faster |
| Array method: max | 3 elements | 385.0 | 135.7 | 2.84× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,893.0 | 1,019.3 | 2.84× faster |
| Output reuse: isinf | 8 × 3, float64 | 209.5 | 73.7 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,085.0 | 732.7 | 2.85× faster |
| Output reuse: signbit | 8 × 3, float64 | 203.5 | 71.5 | 2.85× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,971.0 | 692.5 | 2.85× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 193,194.0 | 67,865.0 | 2.85× faster |
| integer subtract | 3 elements, int64 | 253.6 | 89.0 | 2.85× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,487.5 | 1,575.0 | 2.85× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,106.7 | 6,000.5 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,265.8 | 1,495.3 | 2.85× faster |
| Output reuse: isfinite | 8 × 3, float64 | 209.7 | 73.5 | 2.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,562.5 | 897.7 | 2.85× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 185,539.2 | 64,980.0 | 2.86× faster |
| outer | 1,024 elements | 6,487.7 | 2,270.7 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,313.5 | 1,507.3 | 2.86× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 217,420.0 | 75,880.0 | 2.87× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,124.0 | 1,439.0 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,000.0 | 2.87× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 978,340.0 | 341,099.8 | 2.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,603.5 | 907.0 | 2.87× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 543.0 | 189.1 | 2.87× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 15,033.3 | 5,233.3 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 716.0 | 249.2 | 2.87× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,914.0 | 666.0 | 2.87× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,433,659.4 | 1,542,659.8 | 2.87× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,272.5 | 1,834.0 | 2.87× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 400.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: sum | 512 × 3, float64 | 4,697.0 | 1,633.5 | 2.88× faster |
| bitwise and | 3 elements | 263.7 | 91.7 | 2.88× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 772,399.8 | 268,400.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,714.8 | 943.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 5,900.0 | 2.88× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,566.7 | 3,666.7 | 2.88× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 262,212.9 | 90,888.2 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 426.2 | 147.7 | 2.89× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,075.5 | 1,757.5 | 2.89× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: invert | 8 × 3, int64 | 208.2 | 72.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 698.4 | 241.4 | 2.89× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,079.5 | 1,755.5 | 2.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,250.0 | 2.89× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,093.5 | 2,450.5 | 2.89× faster |
| Output reuse: copysign | 512 × 3, float64 | 973.5 | 336.3 | 2.90× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,789.5 | 25,471.5 | 2.90× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,807.0 | 968.4 | 2.90× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,100.0 | 6,933.3 | 2.90× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,952.6 | 1,017.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,766.7 | 12,666.7 | 2.90× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,174.8 | 1,093.0 | 2.90× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,314.0 | 36,601.5 | 2.90× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,323.5 | 1,832.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,300.0 | 2.91× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,066.7 | 6,900.0 | 2.91× faster |
| Output reuse: positive | 8 × 3, float64 | 211.0 | 72.5 | 2.91× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,100.0 | 721.1 | 2.91× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,000.0 | 3,433.3 | 2.91× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,350.0 | 1,492.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,297.5 | 5,586.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| fmin.different | 3 elements | 249.0 | 85.3 | 2.92× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,118.8 | 1,409.7 | 2.92× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,569.2 | 879.2 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 4,000.0 | 2.93× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,791.7 | 612.5 | 2.93× faster |
| logical and: int64 / float scalar first | 576 elements | 1,040.8 | 355.8 | 2.93× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,327.3 | 1,136.4 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,300.0 | 2.93× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,375.0 | 468.7 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 274.0 | 93.3 | 2.94× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,220,719.6 | 756,400.0 | 2.94× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,942.2 | 1,682.3 | 2.94× faster |
| Arguments: take clip | 512 × 3, float64 | 1,910.0 | 650.0 | 2.94× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,166.7 | 3,800.0 | 2.94× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,766.7 | 4,000.0 | 2.94× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 534.4 | 181.6 | 2.94× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 18,932.2 | 6,433.1 | 2.94× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,129.2 | 1,403.0 | 2.94× faster |
| intp | scalar 1,024 | 222.2 | 75.5 | 2.94× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,345.5 | 1,136.4 | 2.94× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 900.0 | 2.94× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 900.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,392.2 | 1,491.5 | 2.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,800.0 | 4,000.0 | 2.95× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,194.7 | 743.9 | 2.95× faster |
| sort | 3 elements, non-monotonic | 581.2 | 197.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 4,100.0 | 2.95× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,908.7 | 646.7 | 2.95× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,937.5 | 12,854.5 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| integer multiply | 3 elements, int64 | 264.8 | 89.6 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| copy | 3 elements | 311.3 | 105.2 | 2.96× faster |
| 2D vector subtraction | pre-existing rows | 276.4 | 93.4 | 2.96× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,709.5 | 5,646.5 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,287.5 | 772.7 | 2.96× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,924.6 | 987.7 | 2.96× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,071.5 | 699.2 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 810.5 | 273.5 | 2.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 2,340.0 | 2.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 186,164.5 | 62,742.5 | 2.97× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,645.1 | 6,276.4 | 2.97× faster |
| Array method: any | 3 elements | 716.0 | 240.8 | 2.97× faster |
| flip | 1,024 elements | 348.0 | 117.0 | 2.97× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,575.0 | 1,537.5 | 2.98× faster |
| Output reuse: trunc | 8 × 3, float64 | 206.2 | 69.3 | 2.98× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,923.5 | 1,652.1 | 2.98× faster |
| Array protocol: iter | 3 int64 elements | 442.2 | 148.2 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,250.0 | 4,100.0 | 2.99× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 420.0 | 2.99× faster |
| int64 | scalar 3 | 226.5 | 75.7 | 2.99× faster |
| flip | 3 elements | 351.0 | 117.3 | 2.99× faster |
| normalize | 1,024 elements | 1,956.1 | 653.4 | 2.99× faster |
| squeeze | 1 × 3 | 244.0 | 81.5 | 2.99× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,672.0 | 4,900.2 | 2.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 288.5 | 96.3 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 735.9 | 245.3 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| intp | scalar 3 | 225.0 | 75.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 950.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,197.8 | 1,065.7 | 3.00× faster |
| integer operator.not equal | 3 elements, int64 | 276.7 | 92.2 | 3.00× faster |
| int64 | scalar 1,024 | 226.7 | 75.5 | 3.00× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,692.0 | 37,853.5 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,863.3 | 620.3 | 3.00× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,503.5 | 833.3 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,643.0 | 4,874.0 | 3.00× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,841.7 | 612.5 | 3.01× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,627,021.4 | 541,000.6 | 3.01× faster |
| integer operator.greater | 3 elements, int64 | 276.4 | 91.9 | 3.01× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,686.5 | 560.5 | 3.01× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,851.2 | 15,560.5 | 3.01× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 394.5 | 131.0 | 3.01× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,538.6 | 842.1 | 3.01× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,224.2 | 1,069.0 | 3.02× faster |
| integer operator.greater equal | 3 elements, int64 | 276.5 | 91.6 | 3.02× faster |
| integer operator.less | 3 elements, int64 | 276.6 | 91.6 | 3.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,909.8 | 632.4 | 3.02× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,900.3 | 3,932.9 | 3.03× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,661.0 | 1,539.8 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,400.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,300.0 | 3,400.0 | 3.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,749.6 | 907.0 | 3.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,750.0 | 4,200.0 | 3.04× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,198.5 | 723.7 | 3.04× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,202.7 | 725.0 | 3.04× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 207,940.0 | 68,440.0 | 3.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 650.4 | 214.1 | 3.04× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,536.4 | 1,163.6 | 3.04× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 406.5 | 133.8 | 3.04× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,022.0 | 665.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| interp.periodic | 1,024 elements | 26,697.2 | 8,773.0 | 3.04× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,237.5 | 1,391.7 | 3.04× faster |
| 2D vector addition | pre-existing rows | 294.6 | 96.7 | 3.05× faster |
| 3D vector addition | pre-existing rows | 296.8 | 97.3 | 3.05× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,076.2 | 352.7 | 3.05× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,233.3 | 1,387.5 | 3.05× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 115,520.7 | 37,861.5 | 3.05× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,080.8 | 354.0 | 3.05× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 387.8 | 127.0 | 3.05× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,184.0 | 1,042.8 | 3.05× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,198.5 | 1,047.0 | 3.05× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 341,120.0 | 111,580.0 | 3.06× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 207,800.0 | 67,940.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,000.0 | 3.06× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,766.7 | 1,883.3 | 3.06× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,623.1 | 856.3 | 3.06× faster |
| 3D vector component-wise multiplication | pre-existing rows | 288.8 | 94.2 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,250.0 | 3.07× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,961.2 | 34,807.5 | 3.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 718.4 | 233.6 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| integer operator.less equal | 3 elements, int64 | 295.0 | 95.7 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| in-place floor divide | 1,024 elements | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 212,340.0 | 68,780.0 | 3.09× faster |
| count nonzero | 1,024 elements | 515.7 | 167.0 | 3.09× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,235.4 | 400.0 | 3.09× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,134.2 | 2,631.0 | 3.09× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,074.2 | 347.4 | 3.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 669.1 | 216.4 | 3.09× faster |
| 3D vector subtraction | pre-existing rows | 290.9 | 94.0 | 3.09× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,035.3 | 657.8 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,812.5 | 908.6 | 3.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,329.5 | 429.5 | 3.10× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 377.2 | 121.8 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,000.0 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 700.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 3D vector component-wise division | pre-existing rows | 275.8 | 88.9 | 3.10× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,095.8 | 675.0 | 3.10× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,314.3 | 745.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,350.0 | 3.11× faster |
| Arguments: bincount minlength | 512 elements | 870.0 | 280.0 | 3.11× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 212,439.8 | 68,320.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,949.0 | 625.8 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,200.0 | 5,200.0 | 3.12× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,166.0 | 2,299.5 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,200.0 | 3.12× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,467.5 | 470.5 | 3.12× faster |
| Output reuse: fmax | 8 × 3, float64 | 343.2 | 110.0 | 3.12× faster |
| trace | 32 × 32 | 791.3 | 253.5 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,650.0 | 2,450.0 | 3.12× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 207,400.0 | 66,420.0 | 3.12× faster |
| fliplr | 1,024 elements | 286.5 | 91.8 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 343.7 | 110.0 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 720.0 | 3.13× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 678.9 | 217.2 | 3.13× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,055.4 | 976.9 | 3.13× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,210.7 | 1,026.3 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 447.7 | 143.0 | 3.13× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,276.7 | 1,365.2 | 3.13× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,483.3 | 1,750.0 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,350.9 | 431.0 | 3.13× faster |
| operator.left shift | 3 elements | 278.7 | 88.8 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 45,280.0 | 14,400.0 | 3.14× faster |
| Arguments: full dtype | 8 × 3, int64 | 619.5 | 197.0 | 3.14× faster |
| fliplr | 3 elements | 292.5 | 93.0 | 3.15× faster |
| integer operator.bitwise and | 3 elements, int64 | 276.6 | 87.9 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,350.0 | 3.15× faster |
| operator.right shift | 3 elements | 289.7 | 91.9 | 3.15× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 10,972.3 | 3,481.8 | 3.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,350.7 | 428.5 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,150.0 | 1,950.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,813.7 | 574.2 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,985.6 | 627.3 | 3.17× faster |
| integer power | 1,024 elements, int64 | 1,532.4 | 484.2 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,100.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,059.2 | 334.5 | 3.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 169.9 | 3.17× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,985.5 | 626.8 | 3.17× faster |
| integer operator.multiply | 3 elements, int64 | 272.5 | 86.0 | 3.17× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,940.2 | 611.8 | 3.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 276.4 | 87.1 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 572.7 | 180.5 | 3.17× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 210,579.8 | 66,260.0 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,120.7 | 667.2 | 3.18× faster |
| diff | 1,024 elements | 1,627.0 | 511.7 | 3.18× faster |
| logical xor | 1,024 elements | 873.5 | 274.7 | 3.18× faster |
| integer operator.power | 1,024 elements, int64 | 1,622.8 | 510.4 | 3.18× faster |
| operator.xor | 3 elements | 277.5 | 87.2 | 3.18× faster |
| array equiv | 1,024 elements | 1,321.5 | 415.2 | 3.18× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,399.0 | 1,065.7 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 1,300.0 | 3.19× faster |
| integer pow | 1,024 elements, int64 | 1,531.1 | 479.1 | 3.20× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,100.0 | 1,593.8 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 581.6 | 181.6 | 3.20× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,843.0 | 9,319.5 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,921.9 | 600.0 | 3.20× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,151.2 | 671.5 | 3.20× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,251.8 | 1,014.7 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 680.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 458.5 | 143.0 | 3.21× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,868.5 | 2,141.0 | 3.21× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,756.0 | 4,910.0 | 3.21× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 140,411.0 | 43,753.0 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,200.4 | 685.2 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 933.6 | 3.21× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,106.8 | 655.2 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,203.9 | 685.2 | 3.22× faster |
| fromiter | 1,024 elements | 13,517.0 | 4,199.8 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,050.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,650.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,800.0 | 3.23× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 27,125.1 | 8,400.0 | 3.23× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,287.5 | 8,450.0 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,985.9 | 924.6 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 714.5 | 221.1 | 3.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,121.1 | 656.2 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,114.5 | 344.8 | 3.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,972.7 | 919.5 | 3.23× faster |
| random.rand | 1,024 elements | 4,111.7 | 1,271.2 | 3.23× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 2,685.0 | 830.0 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.1 | 168.7 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,450.0 | 2,300.0 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,715.6 | 838.3 | 3.24× faster |
| integer operator.subtract | 3 elements, int64 | 276.4 | 85.3 | 3.24× faster |
| array equal | 1,024 elements | 1,122.7 | 346.3 | 3.24× faster |
| Output reuse: hypot | 8 × 3, float64 | 418.5 | 129.0 | 3.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 570.0 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,835.2 | 873.0 | 3.25× faster |
| ix | 1,024 elements | 1,741.6 | 536.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,400.0 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,062.1 | 942.2 | 3.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,441.5 | 2,287.5 | 3.25× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 116,133.8 | 35,699.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,932.0 | 593.7 | 3.25× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,976.2 | 1,529.3 | 3.25× faster |
| logical not | 1,024 elements | 714.2 | 219.4 | 3.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,826.2 | 867.6 | 3.26× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,580.0 | 485.0 | 3.26× faster |
| ix | 3 elements | 1,672.3 | 513.2 | 3.26× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 138,539.7 | 42,505.2 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,836.7 | 870.3 | 3.26× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 995.0 | 305.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,959.0 | 2,132.0 | 3.26× faster |
| integer operator.add | 3 elements, int64 | 277.9 | 85.1 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 4,700.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,945.3 | 901.6 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,866.5 | 5,467.9 | 3.27× faster |
| random.randint | 1,024 elements | 8,877.3 | 2,716.3 | 3.27× faster |
| Output reuse: copysign | 8 × 3, float64 | 336.2 | 102.8 | 3.27× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 330.0 | 3.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 550.0 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 710.9 | 217.2 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,550.0 | 2,000.0 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,931.6 | 893.8 | 3.28× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,125.0 | 8,262.6 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,951.2 | 898.4 | 3.28× faster |
| random.rand | 3 elements | 474.2 | 144.2 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,381.6 | 724.2 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 1,900.0 | 3.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,160.2 | 960.2 | 3.29× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,930.8 | 585.8 | 3.30× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,442.1 | 740.4 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,966.8 | 899.2 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| integer mod | 1,024 elements, int64 | 1,658.8 | 502.4 | 3.30× faster |
| squared distance | 1,024 elements | 1,299.4 | 393.4 | 3.30× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,654.3 | 803.2 | 3.30× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,600.0 | 8,350.0 | 3.31× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,818.5 | 3,573.0 | 3.31× faster |
| positive | 1,024 elements | 666.4 | 201.3 | 3.31× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,540.7 | 465.5 | 3.31× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,266.0 | 986.2 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| trace | 1 × 3 | 795.0 | 240.0 | 3.31× faster |
| broadcast arrays | 1,024 elements | 931.0 | 281.0 | 3.31× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,100.0 | 8,175.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,600.0 | 4,100.0 | 3.32× faster |
| 3D vector addition | indexed row, tuple as left operand | 541.9 | 163.3 | 3.32× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,564.8 | 772.7 | 3.32× faster |
| vecdot | 3 elements | 448.2 | 135.0 | 3.32× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 522.3 | 157.3 | 3.32× faster |
| broadcast arrays | 3 elements | 943.7 | 284.0 | 3.32× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 27,112.6 | 8,150.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.3 | 156.6 | 3.33× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,482.2 | 34,387.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,126.2 | 937.9 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.4 | 157.5 | 3.34× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,237.5 | 8,162.5 | 3.34× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 254,768.7 | 76,314.0 | 3.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 560.0 | 3.34× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,200.0 | 8,137.5 | 3.34× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,775.0 | 830.0 | 3.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,000.0 | 8,075.0 | 3.34× faster |
| vstack | 3 elements | 1,283.5 | 383.5 | 3.35× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 136,080.2 | 40,600.0 | 3.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,046.5 | 610.5 | 3.35× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 531.5 | 158.5 | 3.35× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,489.5 | 742.1 | 3.35× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,161,859.8 | 644,440.0 | 3.35× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,242.7 | 3,350.0 | 3.36× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 254,553.7 | 75,847.0 | 3.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,189.1 | 950.0 | 3.36× faster |
| Output reuse: add | 8 × 3, float64 | 344.5 | 102.5 | 3.36× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,631.5 | 20,120.5 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 521.5 | 155.1 | 3.36× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,891.7 | 562.5 | 3.36× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,665.0 | 495.0 | 3.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,679.5 | 2,283.0 | 3.36× faster |
| mod | 1,024 elements | 4,910.4 | 1,459.7 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,098.1 | 919.9 | 3.37× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,472.7 | 3,108.5 | 3.37× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,175.0 | 8,062.5 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 799.9 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 799.9 | 3.38× faster |
| Output reuse: fabs | 8 × 3, float64 | 256.0 | 75.7 | 3.38× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 806.3 | 238.5 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 4,700.0 | 3.38× faster |
| matmul | 3 elements | 480.5 | 142.0 | 3.38× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 870.7 | 257.3 | 3.38× faster |
| integer remainder | 1,024 elements, int64 | 1,736.6 | 512.5 | 3.39× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,778.3 | 1,409.7 | 3.39× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,152.6 | 635.1 | 3.39× faster |
| isclose | 128 × 128, strided float64, broadcast column | 45,422.0 | 13,394.5 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 537.9 | 158.6 | 3.39× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,313.0 | 1,271.5 | 3.39× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,184.2 | 643.9 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,383.6 | 702.3 | 3.39× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,303.5 | 3,330.3 | 3.39× faster |
| mean: empty rows | 10,000 elements | 8,796.8 | 2,589.7 | 3.40× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,925.0 | 566.5 | 3.40× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 270,511.2 | 79,597.7 | 3.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 269,801.7 | 79,267.8 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 158.6 | 3.40× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 271,996.0 | 79,903.5 | 3.40× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 409,499.8 | 120,160.0 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,668.9 | 489.6 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,914.0 | 561.0 | 3.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,486.5 | 435.5 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 255,290.5 | 74,626.0 | 3.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,239.2 | 362.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,689.5 | 493.2 | 3.43× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,795.5 | 1,983.0 | 3.43× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 124,097.3 | 36,208.8 | 3.43× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 272,263.2 | 79,381.5 | 3.43× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,153.5 | 627.7 | 3.43× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 7,664.0 | 2,234.0 | 3.43× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,070.2 | 602.7 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.3 | 156.9 | 3.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 157.0 | 3.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.5 | 156.3 | 3.44× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,920.0 | 558.0 | 3.44× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 255,526.5 | 74,189.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 650.0 | 3.45× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,024.2 | 587.2 | 3.45× faster |
| flatnonzero | 3 elements | 752.5 | 218.3 | 3.45× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,932.0 | 560.0 | 3.45× faster |
| array equiv | 3 elements | 1,053.3 | 305.2 | 3.45× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,277,759.8 | 369,999.8 | 3.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,670.0 | 1,640.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.8 | 732.8 | 3.46× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,945.8 | 562.5 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 256,650.2 | 74,191.3 | 3.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,652.3 | 766.4 | 3.46× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,396,139.4 | 1,270,239.8 | 3.46× faster |
| allclose | 128 × 128, strided float64, broadcast column | 47,237.2 | 13,645.2 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.5 | 154.9 | 3.46× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,198.2 | 1,500.0 | 3.47× faster |
| random.uniform | 1,024 elements | 5,029.0 | 1,450.5 | 3.47× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 547.1 | 157.7 | 3.47× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,047.2 | 590.0 | 3.47× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,214.3 | 638.1 | 3.47× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,600.0 | 1,325.0 | 3.47× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,300.0 | 4,118.2 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,318.2 | 4,118.2 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,433.0 | 74,572.3 | 3.48× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,701.2 | 489.0 | 3.48× faster |
| Array method: sum | 1,024 elements | 540.3 | 155.3 | 3.48× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,350.0 | 1,250.0 | 3.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 543.8 | 156.2 | 3.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,444.9 | 702.3 | 3.48× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,888.5 | 542.5 | 3.48× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,947.4 | 1,421.1 | 3.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,111.3 | 606.3 | 3.48× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,795.0 | 515.0 | 3.49× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,939.0 | 556.0 | 3.49× faster |
| identity | 32 × 32 | 1,396.2 | 400.3 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,098.5 | 2,034.0 | 3.49× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,046.3 | 586.3 | 3.49× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 125,348.3 | 35,902.0 | 3.49× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,797.0 | 514.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 685.9 | 196.1 | 3.50× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,324.5 | 664.5 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,521.9 | 720.3 | 3.50× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,976.2 | 564.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 575.0 | 164.1 | 3.50× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,958.3 | 558.3 | 3.51× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,401.2 | 684.4 | 3.51× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,800.0 | 512.0 | 3.52× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 469.0 | 133.2 | 3.52× faster |
| ones like | 1,024 elements | 1,042.5 | 296.0 | 3.52× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,797.0 | 1,078.0 | 3.52× faster |
| Arguments: take clip | 8 × 3, float64 | 765.3 | 217.0 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 550.0 | 3.53× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,210.8 | 343.1 | 3.53× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 989.5 | 280.2 | 3.53× faster |
| Output reuse: logical not | 512 × 3, float64 | 867.8 | 245.7 | 3.53× faster |
| divmod | 3 elements | 566.3 | 160.3 | 3.53× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 823.0 | 232.8 | 3.54× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,754.0 | 496.0 | 3.54× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,342.1 | 1,510.5 | 3.54× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,393.0 | 676.5 | 3.54× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,744.5 | 1,341.0 | 3.54× faster |
| Output reuse: divide | 8 × 3, float64 | 338.0 | 95.5 | 3.54× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,593.0 | 450.0 | 3.54× faster |
| remainder | 1,024 elements | 5,155.3 | 1,456.0 | 3.54× faster |
| argmax | 1,024 elements | 1,056.3 | 298.2 | 3.54× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,059.7 | 1,428.1 | 3.54× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,810.0 | 1,075.0 | 3.54× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 550.0 | 3.55× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,991.0 | 1,407.2 | 3.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,704.3 | 479.7 | 3.55× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,821.0 | 512.0 | 3.56× faster |
| cumprod | 1,024 elements | 4,689.7 | 1,316.2 | 3.56× faster |
| Output reuse: positive | 512 × 3, float64 | 741.5 | 208.0 | 3.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 341.5 | 95.8 | 3.57× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,245.5 | 629.5 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.9 | 144.6 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 714.1 | 200.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,250.0 | 1,750.0 | 3.57× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 772.8 | 216.3 | 3.57× faster |
| Output reuse: mean | 512 × 3, float64 | 5,851.5 | 1,637.2 | 3.57× faster |
| Arguments: index range | 512 × 3, float64 | 17,515.0 | 4,900.0 | 3.57× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,439.0 | 10,471.5 | 3.58× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 686.7 | 192.0 | 3.58× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,561,922.4 | 716,240.6 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 628.9 | 175.8 | 3.58× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,621.0 | 453.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,153.9 | 600.8 | 3.59× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,603.0 | 447.0 | 3.59× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.2 | 223.0 | 3.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 343.0 | 95.5 | 3.59× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,769.0 | 2,996.0 | 3.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 555.0 | 154.0 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 533.4 | 147.9 | 3.61× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,630.0 | 452.0 | 3.61× faster |
| Arguments: full like shape | 8 × 3, float64 | 811.5 | 225.0 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 625.8 | 173.4 | 3.61× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,271,400.0 | 351,939.8 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 725.4 | 200.4 | 3.62× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,104.8 | 581.0 | 3.62× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 131,070,216.3 | 36,152,652.7 | 3.63× faster |
| Array method: any | 1,024 elements | 888.2 | 245.0 | 3.63× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 835,000.8 | 229,940.2 | 3.63× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,795.0 | 1,320.0 | 3.63× faster |
| Arguments: full like dtype | 8 × 3, int64 | 806.5 | 222.0 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 541.2 | 149.0 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,333.3 | 916.7 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| arange: float stop | 10,000 elements | 3,728.2 | 1,024.5 | 3.64× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,125.0 | 858.3 | 3.64× faster |
| rollaxis | 16 × 64 | 514.7 | 141.2 | 3.64× faster |
| squared length | 128 values, packed bool | 194.3 | 53.2 | 3.65× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,935.0 | 530.0 | 3.65× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 1,996.9 | 546.9 | 3.65× faster |
| take | 1,024 elements | 1,413.8 | 387.0 | 3.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,701.2 | 465.6 | 3.65× faster |
| diff | 3 elements | 1,414.3 | 387.0 | 3.65× faster |
| identity | 2 × 2 | 1,090.5 | 298.2 | 3.66× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,234.5 | 884.3 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 626.2 | 171.1 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 626.2 | 171.1 | 3.66× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,441.7 | 393.8 | 3.66× faster |
| Output reuse: left shift | 512 × 3, int64 | 706.7 | 193.0 | 3.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 44,398.5 | 12,124.0 | 3.66× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,296.5 | 354.0 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 549.6 | 150.0 | 3.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 44,497.5 | 12,146.0 | 3.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,623,622.4 | 715,760.8 | 3.67× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,404.0 | 655.8 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,310.0 | 630.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.0 | 145.4 | 3.67× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,696.0 | 3,460.3 | 3.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 700.0 | 190.7 | 3.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 818.5 | 223.0 | 3.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 7,261.0 | 1,977.5 | 3.67× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,585.8 | 1,248.8 | 3.67× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,086.0 | 1,384.2 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,829.3 | 769.5 | 3.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 346.0 | 94.0 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 632.8 | 171.9 | 3.68× faster |
| integer true divide | 3 elements, int64 | 529.6 | 143.8 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 639.1 | 173.4 | 3.68× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,821.0 | 494.0 | 3.69× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,012.3 | 1,359.6 | 3.69× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,646.5 | 1,531.5 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,836.3 | 769.1 | 3.69× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 942.7 | 255.5 | 3.69× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,072.0 | 290.5 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 689.1 | 186.7 | 3.69× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 9,780.0 | 2,650.0 | 3.69× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,595.0 | 1,244.5 | 3.69× faster |
| 3D vector addition | indexed row, tuple as right operand | 566.7 | 153.5 | 3.69× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,373.7 | 1,452.6 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,766.7 | 745.6 | 3.71× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,641.5 | 1,250.0 | 3.71× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 37,257,794.2 | 10,031,962.8 | 3.71× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,361.8 | 48,538.3 | 3.72× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,381.2 | 6,021.2 | 3.72× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,322.8 | 1,431.6 | 3.72× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 260,380.0 | 70,000.0 | 3.72× faster |
| Output reuse: maximum | 8 × 3, float64 | 345.3 | 92.7 | 3.72× faster |
| hstack | 1,024 elements | 1,354.9 | 363.9 | 3.72× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 220.0 | 3.73× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,640.0 | 440.0 | 3.73× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,853.0 | 28,926.2 | 3.73× faster |
| array equal | 3 elements | 862.3 | 231.2 | 3.73× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,061.4 | 1,356.1 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 638.7 | 171.1 | 3.73× faster |
| ravel multi index | 3 elements | 648.2 | 173.5 | 3.74× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 124,514.5 | 33,316.2 | 3.74× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,709.7 | 1,260.0 | 3.74× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,770,499.2 | 1,275,959.8 | 3.74× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,160.8 | 310.3 | 3.74× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,633.8 | 1,237.0 | 3.75× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,623.8 | 28,707.3 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 778.3 | 207.5 | 3.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,976.0 | 1,325.8 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.0 | 1,880.0 | 3.76× faster |
| count nonzero | 16,384 values, packed bool | 808.5 | 215.2 | 3.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,016.0 | 535.9 | 3.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 124,622.7 | 33,086.0 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 565.5 | 149.9 | 3.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,668.8 | 1,235.9 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 661.3 | 175.0 | 3.78× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,939.0 | 513.0 | 3.78× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,740.0 | 460.0 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 475.2 | 125.6 | 3.78× faster |
| stack | 1,024 elements | 2,036.1 | 537.7 | 3.79× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,460.5 | 1,970.0 | 3.79× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 76,824.0 | 20,284.0 | 3.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,052.3 | 541.8 | 3.79× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 176,115.8 | 46,458.8 | 3.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,037.5 | 2,383.2 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 447.1 | 117.8 | 3.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,288.0 | 1,130.0 | 3.79× faster |
| squared length | 16,384 values, packed bool | 807.5 | 212.7 | 3.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,023.8 | 532.8 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,130.0 | 1,350.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| Arguments: ones dtype | 8 × 3, int64 | 613.0 | 161.3 | 3.80× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,522.0 | 32,486.0 | 3.80× faster |
| integer divide | 3 elements, int64 | 542.1 | 142.5 | 3.80× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 276,619.8 | 72,680.0 | 3.81× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,301.6 | 604.7 | 3.81× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,170.0 | 570.0 | 3.81× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,693.0 | 707.0 | 3.81× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 653.5 | 171.5 | 3.81× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 124,721.2 | 32,722.0 | 3.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,178.9 | 571.5 | 3.81× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,239.0 | 848.5 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,135.0 | 1,345.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| rollaxis | 1 × 3 | 512.0 | 134.0 | 3.82× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 460.5 | 120.5 | 3.82× faster |
| where | 1,024 elements | 1,100.4 | 287.8 | 3.82× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,484.2 | 1,431.6 | 3.83× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,893.0 | 494.0 | 3.83× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 23,675.5 | 6,176.5 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,669.0 | 1,217.7 | 3.83× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,698.7 | 3,570.7 | 3.84× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 256,779.8 | 66,900.0 | 3.84× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,308.8 | 5,810.3 | 3.84× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,717.2 | 3,567.2 | 3.85× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,054.7 | 533.6 | 3.85× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,920.0 | 5,952.0 | 3.85× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,898.5 | 4,128.0 | 3.85× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 257,840.0 | 66,920.0 | 3.85× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,381.3 | 358.3 | 3.85× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,581.0 | 1,966.7 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,993.0 | 515.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 799.9 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,815.6 | 467.2 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,179.3 | 818.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,182.8 | 816.4 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 525.8 | 3.90× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,993.7 | 26,671.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,716.0 | 439.8 | 3.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,202.3 | 564.1 | 3.90× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 859.0 | 220.0 | 3.90× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,044.8 | 6,665.5 | 3.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,201.2 | 563.3 | 3.91× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,354.5 | 1,114.0 | 3.91× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,657.0 | 1,191.3 | 3.91× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,599.5 | 1,176.5 | 3.91× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 3,999.5 | 1,022.2 | 3.91× faster |
| matmul | 1,024 elements | 900.9 | 230.2 | 3.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,316.2 | 1,102.0 | 3.92× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,627.3 | 1,178.5 | 3.93× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 894.0 | 227.5 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,622.7 | 1,174.2 | 3.94× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.6 | 112.1 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 458.5 | 116.4 | 3.94× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,074.0 | 10,170.5 | 3.94× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,714.3 | 1,957.1 | 3.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,789.8 | 453.9 | 3.94× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 899.8 | 228.0 | 3.95× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,801.5 | 5,771.8 | 3.95× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,469,039.6 | 624,779.8 | 3.95× faster |
| count nonzero | 128 values, packed bool | 205.0 | 51.7 | 3.96× faster |
| where | 3 elements | 544.4 | 137.2 | 3.97× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,973.5 | 497.2 | 3.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,613.3 | 657.4 | 3.98× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.5 | 113.0 | 3.98× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,504.0 | 378.0 | 3.98× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,615.0 | 905.0 | 3.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 850.0 | 4.00× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,581.5 | 894.8 | 4.00× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,034.0 | 506.7 | 4.01× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,145.0 | 26,182.7 | 4.02× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,300.0 | 821.0 | 4.02× faster |
| Output reuse: amax | 512 × 3, float64 | 8,469.0 | 2,103.7 | 4.03× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,530.0 | 380.0 | 4.03× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,016.0 | 500.5 | 4.03× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,217.2 | 2,784.0 | 4.03× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,350.5 | 1,077.7 | 4.04× faster |
| integer operator.true divide | 3 elements, int64 | 542.0 | 134.2 | 4.04× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,486.7 | 615.5 | 4.04× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 730.1 | 180.5 | 4.05× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,167.5 | 25,739.0 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.6 | 110.5 | 4.05× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,828.0 | 451.0 | 4.05× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,825.0 | 450.0 | 4.06× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,113.0 | 274.3 | 4.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,892.3 | 1,204.5 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 454.6 | 111.9 | 4.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 735.2 | 180.5 | 4.07× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 212,320.0 | 52,100.0 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 740.6 | 181.6 | 4.08× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,795.0 | 25,679.2 | 4.08× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,394.0 | 3,281.8 | 4.08× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,654.0 | 405.0 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 743.8 | 182.0 | 4.09× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.9 | 111.3 | 4.09× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,027.3 | 496.0 | 4.09× faster |
| broadcast shapes | 3 elements | 923.3 | 225.7 | 4.09× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,811.7 | 26,098.0 | 4.09× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,658.0 | 404.0 | 4.10× faster |
| linalg.norm | 1,024 elements | 1,291.9 | 314.7 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,516.7 | 14,739.8 | 4.11× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,322.7 | 4,218.7 | 4.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,209.2 | 2,971.2 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.1 | 450.0 | 4.11× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,334.5 | 1,054.2 | 4.11× faster |
| 2D vector addition | existing row, tuple as left operand | 462.7 | 112.4 | 4.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 520.0 | 4.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,439.8 | 592.2 | 4.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,735.0 | 420.0 | 4.13× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,669.0 | 404.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 3D vector addition | existing row, tuple as left operand | 467.0 | 113.0 | 4.13× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,670.0 | 404.0 | 4.13× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 213,240.0 | 51,580.0 | 4.13× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,871.8 | 1,178.3 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 484.7 | 117.2 | 4.14× faster |
| radians | 1,024 elements | 1,204.6 | 291.2 | 4.14× faster |
| broadcast shapes | 1,024 elements | 924.3 | 223.2 | 4.14× faster |
| deg2rad | 1,024 elements | 1,214.6 | 292.8 | 4.15× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,454.3 | 350.3 | 4.15× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,296.0 | 792.8 | 4.16× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,360.4 | 327.1 | 4.16× faster |
| interp.unordered | 3 elements | 595.3 | 143.0 | 4.16× faster |
| degrees | 1,024 elements | 1,275.0 | 306.2 | 4.16× faster |
| repeat | 1,024 elements | 1,910.0 | 458.5 | 4.17× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,653.5 | 1,117.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 768.4 | 184.4 | 4.17× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,304.3 | 792.5 | 4.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,613.8 | 1,106.3 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.5 | 113.1 | 4.18× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,630.5 | 2,066.0 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 781.6 | 186.7 | 4.19× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 111,613.2 | 26,660.0 | 4.19× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 794.9 | 189.8 | 4.19× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,551.2 | 608.6 | 4.19× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 200.0 | 4.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,410.0 | 1,050.0 | 4.20× faster |
| arange: float dtype | 10,000 elements | 3,726.0 | 887.0 | 4.20× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,332.0 | 1,031.0 | 4.20× faster |
| Output reuse: round | 512 × 3, float64 | 873.5 | 207.7 | 4.20× faster |
| integer divide | 1,024 elements, int64 | 1,290.4 | 306.9 | 4.21× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 407,620.4 | 96,920.2 | 4.21× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,378.0 | 1,040.5 | 4.21× faster |
| integer true divide | 1,024 elements, int64 | 1,300.3 | 308.8 | 4.21× faster |
| squared length | 128 values, stepped bool | 224.2 | 53.3 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 738.7 | 175.4 | 4.21× faster |
| Array method: sum | 3 elements | 381.4 | 90.5 | 4.21× faster |
| full like | 3 elements | 635.5 | 150.7 | 4.22× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,096.0 | 734.3 | 4.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,222.7 | 526.6 | 4.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,257.4 | 771.1 | 4.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 888.7 | 210.2 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 185.2 | 43.7 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.7 | 111.3 | 4.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,671.0 | 1,102.2 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 774.2 | 182.4 | 4.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 185.9 | 43.7 | 4.25× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,407.5 | 1,036.0 | 4.25× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,597.5 | 1,079.2 | 4.26× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,089.7 | 255.7 | 4.26× faster |
| vecdot | 1,024 elements | 904.8 | 212.3 | 4.26× faster |
| indices | 32 × 32 | 2,502.5 | 586.8 | 4.27× faster |
| distance | 1,024 elements | 1,832.6 | 429.6 | 4.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,297.7 | 771.0 | 4.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 742.5 | 173.5 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 739.1 | 172.7 | 4.28× faster |
| operator.matmul | 3 elements | 442.0 | 103.3 | 4.28× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 106,662.2 | 24,897.7 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 776.6 | 181.3 | 4.28× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,520.0 | 820.5 | 4.29× faster |
| interp | 3 elements | 606.0 | 141.2 | 4.29× faster |
| 3D vector addition | existing row, tuple as right operand | 471.6 | 109.9 | 4.29× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,488.0 | 1,045.5 | 4.29× faster |
| meshgrid | two 32-element vectors | 8,356.5 | 1,946.0 | 4.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,425.8 | 564.8 | 4.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,405.9 | 560.2 | 4.29× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,463.7 | 573.5 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 741.8 | 172.7 | 4.30× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,236.9 | 287.7 | 4.30× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,476.0 | 1,041.0 | 4.30× faster |
| full | 3 elements | 502.7 | 116.8 | 4.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,216.8 | 514.5 | 4.31× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,202.7 | 743.3 | 4.31× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,871.0 | 434.0 | 4.31× faster |
| array | 1,024 elements | 18,774.0 | 4,354.8 | 4.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,220.7 | 514.8 | 4.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,254.7 | 522.3 | 4.32× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,113.2 | 489.5 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 189.1 | 43.8 | 4.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,379.7 | 550.4 | 4.32× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,881.0 | 435.0 | 4.32× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,878.9 | 664.9 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,926.0 | 5,062.8 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.8 | 42.2 | 4.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,200.0 | 4.33× faster |
| Output reuse: less | 8 × 3, float64 | 350.0 | 80.8 | 4.33× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,888.0 | 434.0 | 4.35× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,232.3 | 283.1 | 4.35× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 107,551.5 | 24,703.3 | 4.35× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,073.2 | 246.4 | 4.36× faster |
| rad2deg | 1,024 elements | 1,269.7 | 291.0 | 4.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,288.0 | 982.3 | 4.37× faster |
| cumsum | 1,024 elements | 4,472.3 | 1,021.3 | 4.38× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,738.6 | 624.6 | 4.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 18,987.5 | 4,325.0 | 4.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,810.0 | 640.0 | 4.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,895.7 | 659.4 | 4.39× faster |
| Output reuse: equal | 8 × 3, float64 | 347.3 | 79.0 | 4.40× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,914.0 | 435.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 382.0 | 86.8 | 4.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,124.2 | 709.4 | 4.40× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 26,875.0 | 6,100.0 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 185.9 | 42.2 | 4.41× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,584.5 | 1,040.0 | 4.41× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,579.0 | 1,038.5 | 4.41× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 26,900.1 | 6,100.0 | 4.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 348.5 | 79.0 | 4.41× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,743.5 | 1,074.5 | 4.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 932.4 | 210.9 | 4.42× faster |
| Output reuse: not equal | 8 × 3, float64 | 349.2 | 79.0 | 4.42× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 304.5 | 68.8 | 4.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 352.3 | 79.5 | 4.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,396.8 | 992.0 | 4.43× faster |
| Output reuse: greater | 8 × 3, float64 | 350.5 | 79.0 | 4.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,350.0 | 5,930.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,112.5 | 4,300.0 | 4.44× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,500.0 | 1,012.2 | 4.45× faster |
| stack | 3 elements | 1,401.1 | 315.1 | 4.45× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 479.7 | 107.8 | 4.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,372.0 | 981.8 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| Array protocol: iter | 1,024 int64 elements | 22,156.5 | 4,965.6 | 4.46× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,733.0 | 388.0 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,730.0 | 6,425.0 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 332.1 | 74.3 | 4.47× faster |
| around | 1,024 elements | 1,001.5 | 223.7 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,784.4 | 2,630.9 | 4.48× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,378.5 | 753.5 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 788.7 | 175.8 | 4.49× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,746.0 | 389.0 | 4.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.9 | 845.3 | 4.49× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,283.2 | 731.0 | 4.49× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 105,067.7 | 23,391.0 | 4.49× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,322.6 | 294.2 | 4.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,314.5 | 736.0 | 4.50× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 286,720.2 | 63,640.0 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 499.5 | 110.7 | 4.51× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 485.9 | 107.5 | 4.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,370.3 | 524.2 | 4.52× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,760.0 | 389.0 | 4.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,719.9 | 821.5 | 4.53× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,346.7 | 959.5 | 4.53× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 384.5 | 84.7 | 4.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,503.0 | 331.0 | 4.54× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,763.0 | 388.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,908.2 | 639.1 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,326.6 | 2,488.7 | 4.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,755.5 | 825.0 | 4.55× faster |
| Arguments: searchsorted right | 8 elements | 719.7 | 158.0 | 4.56× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,485.0 | 983.0 | 4.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 390.0 | 4.56× faster |
| hypot | 1,024 elements | 4,244.3 | 929.5 | 4.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,253.0 | 712.0 | 4.57× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,061.0 | 28,463.5 | 4.57× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,249.8 | 44,911.0 | 4.57× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,358.2 | 5,765.7 | 4.57× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,755.0 | 1,040.0 | 4.57× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,085.8 | 455.0 | 4.58× faster |
| unique: return index | 512 elements | 8,630.0 | 1,880.0 | 4.59× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,704.0 | 371.0 | 4.59× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,454.7 | 11,201.7 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,965.0 | 5,870.0 | 4.59× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 370.0 | 4.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.8 | 174.2 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,034.4 | 2,617.6 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,875.0 | 6,710.0 | 4.60× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 127,213.2 | 27,644.0 | 4.60× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,029.8 | 1,093.0 | 4.60× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,864.0 | 405.0 | 4.60× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,307.0 | 1,152.6 | 4.60× faster |
| clip | 1,024 elements | 1,705.9 | 370.4 | 4.61× faster |
| Arguments: index range | 8 × 3, float64 | 1,492.3 | 324.0 | 4.61× faster |
| ptp | 1,024 elements | 1,648.3 | 356.7 | 4.62× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 927,199.8 | 200,680.0 | 4.62× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,542.0 | 332.0 | 4.64× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 31,441.5 | 6,763.5 | 4.65× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,558.0 | 335.0 | 4.65× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,874.0 | 402.0 | 4.66× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 31,644.5 | 6,776.0 | 4.67× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,297.5 | 705.5 | 4.67× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,607.0 | 5,896.2 | 4.68× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,958.2 | 418.0 | 4.68× faster |
| repeat | 3 elements | 643.3 | 137.0 | 4.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,665.2 | 780.5 | 4.70× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,245.5 | 689.8 | 4.71× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,372.0 | 715.5 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,982.4 | 844.1 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,897.7 | 825.0 | 4.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,731.0 | 366.0 | 4.73× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,828,221.8 | 386,000.4 | 4.74× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 610.0 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,300.0 | 4.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,558.5 | 750.7 | 4.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 55,500.0 | 11,700.0 | 4.74× faster |
| all | 1,024 elements | 1,464.7 | 308.5 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 55,633.3 | 11,700.0 | 4.75× faster |
| round | 1,024 elements | 902.3 | 189.6 | 4.76× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,213.0 | 1,095.2 | 4.76× faster |
| operator.matmul | 1,024 elements | 877.0 | 184.0 | 4.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,914.2 | 21,798.0 | 4.77× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,535.2 | 9,551.2 | 4.77× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 292,914.5 | 61,390.8 | 4.77× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 127,452.5 | 26,711.0 | 4.77× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,118.2 | 653.5 | 4.77× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,262.5 | 682.0 | 4.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,035.6 | 1,052.3 | 4.79× faster |
| zeros like: dtype=int | 512 elements | 1,005.0 | 210.0 | 4.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.0 | 492.2 | 4.79× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,850,161.8 | 386,320.4 | 4.79× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,123.0 | 2,530.5 | 4.79× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 722.2 | 150.7 | 4.79× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 291,488.0 | 60,735.3 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 750.0 | 4.80× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,197.2 | 21,907.0 | 4.80× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,818.0 | 3,293.0 | 4.80× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 195.3 | 40.6 | 4.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,285.9 | 475.0 | 4.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,687.0 | 21,930.7 | 4.82× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,308.0 | 893.5 | 4.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,617.7 | 335.5 | 4.82× faster |
| zeros like: dtype=float | 512 elements | 965.0 | 200.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,342.2 | 278.1 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| Output reuse: prod | 512 × 3, float64 | 4,271.5 | 884.0 | 4.83× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,775.5 | 21,638.5 | 4.84× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 9,785.0 | 2,020.0 | 4.84× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 168,823.8 | 34,808.8 | 4.85× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,327.8 | 891.8 | 4.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 1,400.0 | 4.86× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,142.5 | 5,173.7 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,650.0 | 748.5 | 4.88× faster |
| 3D vector dot product | pre-existing rows | 362.5 | 74.3 | 4.88× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,702.0 | 348.5 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,310.9 | 473.0 | 4.89× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 948,979.8 | 194,199.8 | 4.89× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,792.0 | 26,517.5 | 4.89× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,231.8 | 659.8 | 4.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,305.0 | 470.0 | 4.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,603.7 | 327.0 | 4.90× faster |
| broadcast to | 1,024 elements | 1,597.2 | 325.5 | 4.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,264.1 | 664.1 | 4.92× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,342.2 | 679.5 | 4.92× faster |
| 2D vector dot product | pre-existing rows | 360.6 | 73.3 | 4.92× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,680.0 | 341.0 | 4.93× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,036.0 | 3,254.5 | 4.93× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.3 | 632.3 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| argwhere | 1,024 elements | 3,662.5 | 742.2 | 4.93× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,142.5 | 636.7 | 4.94× faster |
| Arguments: split axis | 8 × 3, float64 | 4,449.5 | 901.0 | 4.94× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 27,500.0 | 5,562.5 | 4.94× faster |
| Output reuse: radians | 512 × 3, float64 | 1,647.2 | 333.0 | 4.95× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 27,212.6 | 5,500.0 | 4.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,559.0 | 517.2 | 4.95× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,337.5 | 674.5 | 4.95× faster |
| Output reuse: argmax | 8 × 3, float64 | 693.3 | 140.0 | 4.95× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,243.7 | 655.0 | 4.95× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,371.5 | 680.5 | 4.95× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,881.7 | 1,993.9 | 4.96× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 9,070.5 | 1,829.0 | 4.96× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,501.3 | 705.7 | 4.96× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,285.5 | 662.0 | 4.96× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,209.3 | 1,852.8 | 4.97× faster |
| moveaxis | 1 × 3 | 2,032.3 | 408.8 | 4.97× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,712.2 | 545.0 | 4.98× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,145.0 | 631.7 | 4.98× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,697.2 | 340.7 | 4.98× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,306.8 | 663.2 | 4.99× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,733.5 | 6,562.7 | 4.99× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,274.6 | 656.2 | 4.99× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,179.0 | 2,640.5 | 4.99× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,378.0 | 1,477.8 | 4.99× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 687.7 | 137.8 | 4.99× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 347.0 | 69.5 | 4.99× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,217.5 | 1,245.0 | 4.99× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 210.0 | 5.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,944.5 | 588.7 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,327.3 | 264.8 | 5.01× faster |
| dot | 1,024 elements | 821.9 | 163.9 | 5.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,335.2 | 665.2 | 5.01× faster |
| Output reuse: argmin | 8 × 3, float64 | 703.2 | 140.3 | 5.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,714.5 | 341.7 | 5.02× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,027.0 | 1,001.6 | 5.02× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,330.9 | 264.8 | 5.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,466.0 | 490.6 | 5.03× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,199.8 | 636.5 | 5.03× faster |
| Arguments: split axis | 512 × 3, float64 | 4,530.0 | 900.0 | 5.03× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,053.9 | 1,002.3 | 5.04× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 116,612.0 | 23,120.2 | 5.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,736.7 | 542.6 | 5.04× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 27,437.5 | 5,437.5 | 5.05× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 27,325.0 | 5,412.5 | 5.05× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 785.2 | 155.5 | 5.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,926.6 | 777.3 | 5.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 403.0 | 79.7 | 5.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,045.0 | 800.0 | 5.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 895.3 | 177.0 | 5.06× faster |
| broadcast to | 3 elements | 1,622.2 | 320.5 | 5.06× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 290,363.8 | 57,266.8 | 5.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,487.9 | 490.6 | 5.07× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,510.5 | 1,085.8 | 5.08× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,980.0 | 390.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 360.0 | 5.08× faster |
| moveaxis | 16 × 64 | 2,035.5 | 399.7 | 5.09× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,976.0 | 779.5 | 5.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,231.8 | 829.3 | 5.10× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,264.7 | 638.5 | 5.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 405.2 | 79.3 | 5.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,703.0 | 333.0 | 5.11× faster |
| prod | 1,024 elements | 2,257.5 | 441.0 | 5.12× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,375.0 | 2,610.0 | 5.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,150.0 | 1,200.0 | 5.12× faster |
| determinant | 32 × 32 | 6,321.1 | 1,231.7 | 5.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,919.2 | 1,152.3 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 802.7 | 156.3 | 5.14× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,865.0 | 363.0 | 5.14× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,249.0 | 632.2 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,337.1 | 260.2 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,893.2 | 1,145.0 | 5.15× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 117,227.5 | 22,764.5 | 5.15× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,400.0 | 2,600.0 | 5.15× faster |
| interp | 1,024 elements | 3,515.2 | 682.0 | 5.15× faster |
| inner | 3 elements | 482.3 | 93.5 | 5.16× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 292,823.2 | 56,727.5 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,464.1 | 283.6 | 5.16× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 780.0 | 5.17× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,192.0 | 810.0 | 5.18× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 315.6 | 60.9 | 5.18× faster |
| Array method: mean | 1,024 elements | 1,591.5 | 307.2 | 5.18× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,441.4 | 278.1 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,183.5 | 614.3 | 5.18× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 116,419.7 | 22,462.0 | 5.18× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,612.0 | 36,699.2 | 5.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 410.0 | 5.20× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 115,435.7 | 22,216.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,465.6 | 282.0 | 5.20× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 237,761.3 | 45,748.3 | 5.20× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,170.5 | 610.0 | 5.20× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 117,768.0 | 22,647.7 | 5.20× faster |
| linalg.det | 32 × 32 | 6,630.3 | 1,273.7 | 5.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,933.6 | 563.3 | 5.21× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,483.0 | 1,244.5 | 5.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,134.4 | 601.6 | 5.21× faster |
| bincount | 1,024 elements | 1,261.8 | 242.0 | 5.21× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 115,476.2 | 22,130.0 | 5.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 400.0 | 5.23× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 116,805.5 | 22,348.3 | 5.23× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 318.7 | 60.9 | 5.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,909.3 | 38,006.5 | 5.23× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,716.8 | 708.5 | 5.25× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,288.8 | 626.0 | 5.25× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,929.0 | 367.0 | 5.26× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 390.0 | 5.26× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,235.0 | 1,184.5 | 5.26× faster |
| squared length | 1,024 elements | 859.0 | 163.2 | 5.26× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,654.0 | 881.5 | 5.28× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,021.1 | 950.9 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,342.2 | 253.9 | 5.29× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,612.8 | 1,250.8 | 5.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,671.5 | 880.0 | 5.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,642.3 | 871.7 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,100.0 | 956.1 | 5.33× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,203.0 | 599.0 | 5.35× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,775.5 | 2,201.1 | 5.35× faster |
| Arguments: isclose atol | 512 × 3, float64 | 12,060.0 | 2,250.0 | 5.36× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,192.5 | 1,154.5 | 5.36× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 12,070.0 | 2,250.0 | 5.36× faster |
| flatnonzero | 1,024 elements | 2,667.7 | 497.3 | 5.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,010.2 | 560.9 | 5.37× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,351.3 | 1,183.3 | 5.37× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,382.2 | 630.0 | 5.37× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,857.5 | 1,090.3 | 5.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,788.7 | 332.8 | 5.38× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,743.0 | 881.0 | 5.38× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 17,660.0 | 3,280.0 | 5.38× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 101,217.7 | 18,776.5 | 5.39× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 428.7 | 79.5 | 5.39× faster |
| Output reuse: right shift | 8 × 3, int64 | 403.3 | 74.8 | 5.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,497.3 | 462.5 | 5.40× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,776.0 | 1,254.8 | 5.40× faster |
| inner | 1,024 elements | 922.3 | 170.7 | 5.40× faster |
| Output reuse: left shift | 8 × 3, int64 | 405.5 | 75.0 | 5.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 895.7 | 165.6 | 5.41× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,918.3 | 354.5 | 5.41× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,889.5 | 349.0 | 5.41× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,398.7 | 627.5 | 5.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,263.5 | 55,237.5 | 5.42× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 277,772.0 | 51,270.2 | 5.42× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,491.5 | 459.3 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,581.7 | 19,080.7 | 5.43× faster |
| 3D vector squared length | pre-existing rows | 386.5 | 71.2 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 950.8 | 175.0 | 5.43× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,927.0 | 721.7 | 5.44× faster |
| array split | 1,024 elements | 4,416.8 | 811.5 | 5.44× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,237.5 | 594.3 | 5.45× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,560.0 | 1,020.0 | 5.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 330.0 | 5.45× faster |
| linspace: dtype=bool | 512 samples | 3,655.0 | 670.0 | 5.46× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,106.5 | 568.5 | 5.46× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 276,910.2 | 50,671.7 | 5.46× faster |
| 2D vector squared length | pre-existing rows | 388.3 | 71.0 | 5.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,341.5 | 53,848.8 | 5.47× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,493.8 | 456.0 | 5.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,484.0 | 1,183.5 | 5.48× faster |
| dot | 3 elements | 402.0 | 73.3 | 5.49× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,635.5 | 844.5 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.8 | 164.1 | 5.49× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,507.8 | 1,002.2 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,632.0 | 478.9 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,475.0 | 450.1 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 962.5 | 174.6 | 5.51× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,014.0 | 1,635.3 | 5.51× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,963.5 | 54,230.5 | 5.51× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,657.0 | 1,207.5 | 5.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,510.2 | 455.1 | 5.52× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,967.2 | 719.0 | 5.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,631.7 | 54,474.0 | 5.52× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 296,398.1 | 53,702.1 | 5.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,487.0 | 992.7 | 5.53× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,509.5 | 53,460.7 | 5.53× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,372.3 | 53,569.3 | 5.53× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 7,051.0 | 1,272.5 | 5.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 330.0 | 5.55× faster |
| isneginf | 1,024 elements | 1,156.3 | 208.5 | 5.55× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 7,725.0 | 1,390.0 | 5.56× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 430.0 | 5.56× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 207,966.8 | 37,342.5 | 5.57× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,798.5 | 52,920.8 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,170.0 | 210.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,588.0 | 285.0 | 5.57× faster |
| nonzero | 1,024 elements | 2,483.3 | 445.0 | 5.58× faster |
| split | 1,024 elements | 4,907.5 | 879.3 | 5.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,071.7 | 1,087.5 | 5.58× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 293,151.5 | 52,332.3 | 5.60× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,316.8 | 1,126.7 | 5.61× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,355.0 | 420.0 | 5.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 290,924.3 | 51,808.1 | 5.62× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,316.0 | 6,289.0 | 5.62× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,110.5 | 552.5 | 5.63× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,681.0 | 1,185.5 | 5.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,950.0 | 700.0 | 5.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,665.0 | 1,357.0 | 5.65× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 291,370.3 | 51,542.5 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,048.4 | 1,600.0 | 5.66× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,888.8 | 52,129.0 | 5.66× faster |
| mean: empty rows | 576 elements | 4,627.8 | 818.0 | 5.66× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,075.0 | 190.0 | 5.66× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,749.3 | 661.5 | 5.67× faster |
| diagflat | 32 elements | 2,783.0 | 490.8 | 5.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 336.7 | 59.4 | 5.67× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,728.5 | 1,183.7 | 5.68× faster |
| hstack | 3 elements | 922.4 | 162.2 | 5.69× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,851.5 | 676.0 | 5.70× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,175.0 | 557.0 | 5.70× faster |
| Array method: mean | 3 elements | 1,453.0 | 254.7 | 5.70× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,742.7 | 1,176.2 | 5.73× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,047.4 | 879.0 | 5.74× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 600.0 | 5.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,047.8 | 529.5 | 5.76× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,155.0 | 547.5 | 5.76× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,898.0 | 676.0 | 5.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,512.2 | 609.0 | 5.77× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,207.7 | 555.2 | 5.78× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,829.5 | 1,182.0 | 5.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,522.8 | 608.5 | 5.79× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,909.5 | 675.0 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,749.0 | 647.2 | 5.79× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,066,339.6 | 355,999.8 | 5.80× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,928.0 | 676.5 | 5.81× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,166.7 | 889.5 | 5.81× faster |
| squared length | 3 elements | 412.4 | 70.9 | 5.81× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 345.3 | 59.4 | 5.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,917.5 | 1,187.5 | 5.83× faster |
| array split | 3 elements | 3,893.7 | 668.2 | 5.83× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,488.0 | 939.8 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 346.9 | 59.4 | 5.84× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,332.4 | 227.7 | 5.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,223.8 | 551.0 | 5.85× faster |
| split | 3 elements | 4,389.7 | 750.3 | 5.85× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,217.5 | 549.0 | 5.86× faster |
| Output reuse: stack | 512 × 3, float64 | 4,700.0 | 800.7 | 5.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,985.0 | 1,190.0 | 5.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,324.0 | 566.2 | 5.87× faster |
| meshgrid | two 3-element vectors | 7,624.0 | 1,296.5 | 5.88× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,164.2 | 537.8 | 5.88× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,736.2 | 295.0 | 5.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 932.0 | 158.2 | 5.89× faster |
| Output reuse: take | 512 × 3, float64 | 1,980.7 | 335.8 | 5.90× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,052.3 | 4,753.7 | 5.90× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,184.8 | 538.8 | 5.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,145.7 | 531.0 | 5.92× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 210,200.0 | 35,480.0 | 5.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,148.3 | 530.8 | 5.93× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,472.0 | 920.8 | 5.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 360.0 | 5.94× faster |
| Output reuse: var | 512 × 3, float64 | 14,330.7 | 2,410.2 | 5.95× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,130.0 | 525.5 | 5.96× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,236.3 | 207.5 | 5.96× faster |
| isclose | 1,024 elements | 10,416.5 | 1,747.5 | 5.96× faster |
| Arguments: unique options | 512 elements | 17,975.0 | 3,015.0 | 5.96× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,163.0 | 46,125.0 | 5.97× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,989.2 | 46,263.0 | 5.97× faster |
| zeros like | 1,024 elements | 937.8 | 156.9 | 5.98× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 210,560.0 | 35,160.0 | 5.99× faster |
| Output reuse: std | 512 × 3, float64 | 14,808.0 | 2,472.2 | 5.99× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,260,924.2 | 709,540.6 | 6.01× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,872.2 | 977.8 | 6.01× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,016.5 | 335.7 | 6.01× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,357.5 | 45,679.0 | 6.01× faster |
| Array protocol: contains | 1,024 int64 elements | 1,223.2 | 203.5 | 6.01× faster |
| Arguments: var correction | 512 × 3, float64 | 14,765.0 | 2,455.0 | 6.01× faster |
| random.uniform | 3 elements | 1,187.7 | 197.0 | 6.03× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,851.2 | 1,299.5 | 6.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,890.0 | 2,460.0 | 6.05× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,377.5 | 11,791.5 | 6.05× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,230.8 | 533.5 | 6.06× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,902.5 | 809.5 | 6.06× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,925.0 | 812.5 | 6.06× faster |
| linspace: endpoint=False | 512 samples | 2,910.0 | 480.0 | 6.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,285.0 | 2,850.0 | 6.06× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,699.7 | 610.0 | 6.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,459.8 | 405.5 | 6.07× faster |
| amax | 1,024 elements | 1,125.0 | 185.1 | 6.08× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,464.0 | 240.5 | 6.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,316.7 | 707.8 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| around | 3 elements | 773.5 | 126.7 | 6.10× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 905.9 | 148.4 | 6.10× faster |
| amin | 1,024 elements | 1,079.5 | 176.7 | 6.11× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 343.7 | 56.2 | 6.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,282.0 | 537.0 | 6.11× faster |
| take | 3 elements | 685.0 | 112.0 | 6.12× faster |
| linspace: retstep=True | 512 samples | 3,120.0 | 510.0 | 6.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,965.2 | 974.6 | 6.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,365.0 | 2,510.0 | 6.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,292.5 | 536.8 | 6.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,566.3 | 744.0 | 6.14× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,797.8 | 44,881.3 | 6.15× faster |
| Arguments: std correction | 512 × 3, float64 | 15,440.0 | 2,510.0 | 6.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,307.5 | 537.0 | 6.16× faster |
| ones | 3 elements | 568.4 | 92.2 | 6.16× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,944.5 | 5,670.5 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,393.8 | 43,977.3 | 6.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,974.0 | 642.5 | 6.19× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,221.7 | 197.5 | 6.19× faster |
| coplanar: integer points | 10,000 elements | 76,934.8 | 12,425.8 | 6.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,870.0 | 2,400.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,344.2 | 539.3 | 6.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,730.0 | 440.0 | 6.20× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 274,952.7 | 44,199.3 | 6.22× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,765.0 | 2,530.0 | 6.23× faster |
| argmin | 1,024 elements | 1,103.5 | 177.0 | 6.23× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,365.0 | 1,180.0 | 6.24× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,300.5 | 688.8 | 6.24× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,922.7 | 3,991.2 | 6.24× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 217,500.4 | 34,760.0 | 6.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,340.8 | 533.7 | 6.26× faster |
| expand dims | 3 elements | 1,193.2 | 190.5 | 6.26× faster |
| expand dims | 1,024 elements | 1,197.2 | 190.7 | 6.28× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,566.3 | 44,028.5 | 6.28× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,095.7 | 651.7 | 6.28× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,125.0 | 179.0 | 6.28× faster |
| Output reuse: amin | 512 × 3, float64 | 8,459.7 | 1,343.0 | 6.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,263.0 | 44,637.0 | 6.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,734.7 | 592.2 | 6.31× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,229.5 | 43,584.5 | 6.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,050.8 | 43,838.3 | 6.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,872.0 | 609.2 | 6.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 281,460.6 | 43,730.5 | 6.44× faster |
| outer | 3 elements | 1,094.8 | 170.0 | 6.44× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,814.4 | 1,986.9 | 6.45× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 462.5 | 71.5 | 6.47× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,937.2 | 42,948.7 | 6.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,410.0 | 2,530.0 | 6.49× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 200.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| ones like | 3 elements | 777.3 | 119.5 | 6.50× faster |
| argsort | 3 elements, non-monotonic | 890.3 | 136.7 | 6.51× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,170.5 | 333.0 | 6.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,068.3 | 41,873.8 | 6.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,605.0 | 550.5 | 6.55× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,981.2 | 41,882.0 | 6.57× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,936.5 | 599.3 | 6.57× faster |
| searchsorted | 3 elements | 675.0 | 102.8 | 6.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 700.0 | 6.57× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 50,943.0 | 7,745.5 | 6.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,214.1 | 488.7 | 6.58× faster |
| linspace: dtype=int64 | 8 samples | 3,360.0 | 510.0 | 6.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,212.2 | 41,831.2 | 6.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 6,254.3 | 943.7 | 6.63× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 367,710.4 | 55,376.0 | 6.64× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,950.0 | 1,190.0 | 6.68× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,598.6 | 54,104.0 | 6.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,284.0 | 488.3 | 6.73× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,026.9 | 53,967.7 | 6.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 600.0 | 6.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 409,073.5 | 60,548.2 | 6.76× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,132.2 | 462.8 | 6.77× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 365,085.4 | 53,924.5 | 6.77× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 391,836.0 | 57,796.2 | 6.78× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,147.7 | 464.3 | 6.78× faster |
| diagflat | 3 elements | 2,507.8 | 369.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,174.6 | 1,346.1 | 6.82× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,501.0 | 513.2 | 6.82× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 430.0 | 6.84× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,654.7 | 242.0 | 6.84× faster |
| linspace | 1,024 elements | 3,289.9 | 481.1 | 6.84× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,706.0 | 249.2 | 6.84× faster |
| linspace: dtype=float64 | 512 samples | 3,360.0 | 490.0 | 6.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,880.0 | 420.0 | 6.86× faster |
| isneginf | 3 elements | 816.5 | 119.0 | 6.86× faster |
| unique: return index | 8 elements | 2,820.0 | 410.0 | 6.88× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,676.7 | 243.5 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 22,420.0 | 3,240.0 | 6.92× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,265.0 | 760.0 | 6.93× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,735.8 | 250.0 | 6.94× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,320.0 | 190.0 | 6.95× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,480.0 | 500.3 | 6.96× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 64,000.0 | 9,180.0 | 6.97× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,231.0 | 25,991.0 | 6.97× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,677.5 | 240.0 | 6.99× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,928.2 | 561.7 | 6.99× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,880.0 | 410.0 | 7.02× faster |
| tile | 1,024 elements | 2,283.8 | 324.8 | 7.03× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 501.3 | 71.2 | 7.04× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,969.0 | 279.5 | 7.04× faster |
| isposinf | 1,024 elements | 1,470.0 | 208.2 | 7.06× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,584.7 | 25,695.7 | 7.07× faster |
| allclose | 1,024 elements | 11,902.7 | 1,673.3 | 7.11× faster |
| logical and: int64 / int scalar first | 576 elements | 1,119.0 | 157.2 | 7.12× faster |
| logical and: int64 / int scalar | 576 elements | 1,118.2 | 156.8 | 7.13× faster |
| Array method: all | 3 elements | 624.9 | 87.6 | 7.14× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 1,700.0 | 7.15× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 208,944.7 | 29,191.0 | 7.16× faster |
| linspace: retstep=True | 8 samples | 2,720.0 | 380.0 | 7.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.2 | 318.7 | 7.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| linspace: dtype=bool | 8 samples | 3,170.0 | 440.0 | 7.20× faster |
| argmax | 3 elements | 844.2 | 117.0 | 7.22× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,770.0 | 3,570.0 | 7.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,016.5 | 140.2 | 7.25× faster |
| round | 3 elements | 685.0 | 94.2 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,885.3 | 530.8 | 7.32× faster |
| sum | 1,024 elements | 1,167.3 | 158.9 | 7.35× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,861.0 | 253.0 | 7.36× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 199,901.2 | 27,160.7 | 7.36× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 256,380.4 | 34,740.0 | 7.38× faster |
| linspace: endpoint=False | 8 samples | 2,510.0 | 340.0 | 7.38× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,761.0 | 238.0 | 7.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,151.3 | 155.5 | 7.40× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,243.5 | 167.5 | 7.42× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,505.2 | 471.8 | 7.43× faster |
| cumsum | 3 elements | 1,047.7 | 140.8 | 7.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 478.1 | 64.1 | 7.46× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,143.5 | 152.5 | 7.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 480.5 | 64.1 | 7.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,925.0 | 390.0 | 7.50× faster |
| zeros like | 3 elements | 685.9 | 91.3 | 7.51× faster |
| argmin | 3 elements | 836.5 | 111.0 | 7.54× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 484,595.9 | 64,292.0 | 7.54× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,110.0 | 3,590.0 | 7.55× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,856.8 | 244.5 | 7.59× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 837.2 | 110.3 | 7.59× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,846.3 | 243.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,091.0 | 406.2 | 7.61× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,885.0 | 510.0 | 7.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 364,120.0 | 47,731.5 | 7.63× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,617.4 | 44,186.0 | 7.66× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 364,515.2 | 47,406.5 | 7.69× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,769.2 | 230.0 | 7.69× faster |
| cumprod | 3 elements | 971.9 | 126.3 | 7.70× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,951,144.8 | 642,940.6 | 7.70× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 85,308.5 | 11,044.0 | 7.72× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,453,539.6 | 317,560.2 | 7.73× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 269,260.2 | 34,840.0 | 7.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 336,341.9 | 43,358.7 | 7.76× faster |
| Output reuse: sum | 8 × 3, float64 | 1,221.7 | 157.3 | 7.77× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,714.0 | 478.0 | 7.77× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 43,686.0 | 5,620.5 | 7.77× faster |
| indices | 2 × 2 | 1,763.5 | 226.7 | 7.78× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 336,316.1 | 43,232.2 | 7.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,351.5 | 25,339.5 | 7.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,632.0 | 25,757.5 | 7.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,420.0 | 3,375.0 | 7.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,015.0 | 3,440.0 | 7.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 800.0 | 7.87× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,460.0 | 3,360.0 | 7.88× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 341,442.9 | 43,275.5 | 7.89× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,619.0 | 25,122.2 | 7.91× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,325.8 | 25,081.8 | 7.91× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 482.0 | 60.9 | 7.91× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 482.0 | 60.9 | 7.91× faster |
| Arguments: interp period | 8 elements | 5,977.2 | 755.5 | 7.91× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,109.0 | 24,852.5 | 7.93× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,210.0 | 3,430.0 | 7.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,792.0 | 25,452.7 | 7.97× faster |
| Output reuse: amax | 8 × 3, float64 | 1,272.2 | 159.0 | 8.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 229,919.9 | 28,662.0 | 8.02× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 476.6 | 59.4 | 8.03× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,304.3 | 162.5 | 8.03× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,500.0 | 8.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,430.0 | 3,400.0 | 8.07× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 231,999.2 | 28,636.7 | 8.10× faster |
| interp.unordered | 1,024 elements | 45,360.0 | 5,590.3 | 8.11× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 416.2 | 51.3 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| Output reuse: prod | 8 × 3, float64 | 1,165.7 | 142.5 | 8.18× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 421.5 | 51.5 | 8.18× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,952.5 | 238.5 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,645.1 | 3,370.0 | 8.20× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,442.0 | 419.5 | 8.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,230.0 | 8.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,373.8 | 167.2 | 8.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,730.5 | 331.5 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,170.1 | 1,230.0 | 8.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,425.0 | 1,260.0 | 8.27× faster |
| ptp | 3 elements | 1,401.3 | 169.3 | 8.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,529.7 | 184.4 | 8.30× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,126.5 | 24,854.8 | 8.33× faster |
| 3D vector squared distance | pre-existing rows | 612.8 | 73.5 | 8.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 495.3 | 59.4 | 8.34× faster |
| 2D vector squared distance | pre-existing rows | 614.8 | 73.7 | 8.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,645.0 | 1,630.0 | 8.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,547.3 | 184.4 | 8.39× faster |
| linspace: dtype=float64 | 8 samples | 2,940.0 | 350.0 | 8.40× faster |
| Output reuse: round | 8 × 3, float64 | 663.7 | 78.8 | 8.43× faster |
| any | 3 elements | 1,237.3 | 146.7 | 8.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 900.0 | 8.44× faster |
| isposinf | 3 elements | 1,014.5 | 119.5 | 8.49× faster |
| Output reuse: logical and | 8 × 3, float64 | 848.2 | 99.8 | 8.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 836.3 | 98.0 | 8.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,486.2 | 173.5 | 8.57× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,345.0 | 390.0 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| interp.periodic | 3 elements | 5,940.2 | 686.5 | 8.65× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 40,979.0 | 4,712.0 | 8.70× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,701.5 | 22,941.5 | 8.70× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,909.7 | 23,361.0 | 8.73× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,964.2 | 12,139.0 | 8.73× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,618.0 | 12,149.8 | 8.78× faster |
| squared distance | 3 elements | 640.4 | 72.9 | 8.79× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 106,726.0 | 12,101.3 | 8.82× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,254.0 | 141.8 | 8.85× faster |
| prod | 3 elements | 972.0 | 109.7 | 8.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.87× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,409.8 | 11,959.0 | 8.90× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 190,766.0 | 21,424.5 | 8.90× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,300.0 | 370.0 | 8.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,159.5 | 22,553.0 | 8.92× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 189,646.2 | 21,237.5 | 8.93× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 188,899.0 | 21,141.5 | 8.93× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 108,595.7 | 12,138.0 | 8.95× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 188,997.7 | 21,117.5 | 8.95× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,332.7 | 21,115.0 | 8.97× faster |
| var | 1,024 elements | 5,632.7 | 628.0 | 8.97× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 106,574.0 | 11,863.3 | 8.98× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 190,253.7 | 21,155.8 | 8.99× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,023.8 | 225.0 | 8.99× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,188.5 | 132.0 | 9.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,042.0 | 22,179.3 | 9.02× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,523.0 | 168.8 | 9.03× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,298.5 | 143.8 | 9.03× faster |
| Output reuse: any | 8 × 3, float64 | 1,217.0 | 134.5 | 9.05× faster |
| std | 1,024 elements | 6,057.8 | 669.3 | 9.05× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,568.3 | 22,138.5 | 9.06× faster |
| Output reuse: amin | 8 × 3, float64 | 1,303.3 | 143.7 | 9.07× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 198,422.8 | 21,859.3 | 9.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,004.0 | 22,218.0 | 9.09× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,365.0 | 260.0 | 9.10× faster |
| Output reuse: all | 8 × 3, float64 | 1,203.7 | 132.0 | 9.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,729.5 | 189.5 | 9.13× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,097.3 | 22,226.8 | 9.14× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,443.0 | 22,150.8 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| mean | 1,024 elements | 1,874.7 | 204.7 | 9.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| Output reuse: logical or | 8 × 3, float64 | 845.3 | 91.5 | 9.24× faster |
| cross | 1,024 × 3 | 16,601.0 | 1,795.2 | 9.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| linalg.norm | 3 elements | 774.3 | 83.5 | 9.28× faster |
| any | 1,024 elements | 1,423.0 | 152.2 | 9.35× faster |
| squared length | 16,384 values, stepped bool | 5,099.0 | 543.5 | 9.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 167.2 | 9.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,321.2 | 140.5 | 9.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,843.8 | 195.7 | 9.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,931.0 | 19,038.8 | 9.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,150.0 | 650.0 | 9.46× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,496.0 | 19,402.0 | 9.51× faster |
| clip | 3 elements | 1,349.5 | 141.8 | 9.51× faster |
| Arguments: full array fill | 512 × 3, float64 | 5,720.0 | 600.0 | 9.53× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,052.8 | 110.3 | 9.55× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 31,320.0 | 3,280.0 | 9.55× faster |
| 3D vector length (norm) | pre-existing rows | 774.6 | 80.6 | 9.61× faster |
| roll | 1,024 elements | 4,571.3 | 472.0 | 9.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,630.7 | 167.5 | 9.74× faster |
| 2D vector length (norm) | pre-existing rows | 785.7 | 80.7 | 9.74× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,043.2 | 5,777.0 | 9.87× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,133.5 | 114.8 | 9.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,418.5 | 142.5 | 9.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 650.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,052.7 | 104.7 | 10.05× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 6,072.0 | 602.5 | 10.08× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,730.0 | 370.0 | 10.08× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,876.0 | 579.5 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,767.7 | 2,034.8 | 10.21× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 233,880.0 | 22,840.0 | 10.24× faster |
| 3D vector distance | pre-existing rows | 1,071.7 | 104.3 | 10.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,163.3 | 210.2 | 10.29× faster |
| amin | 3 elements | 981.9 | 95.3 | 10.31× faster |
| distance | 3 elements | 1,069.3 | 103.6 | 10.32× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,102.5 | 591.0 | 10.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,170.7 | 210.2 | 10.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 212,870.7 | 20,606.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 214,173.2 | 20,640.5 | 10.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 236,099.8 | 22,700.0 | 10.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| Arguments: randint dtype | 8 Boolean elements | 3,286.5 | 314.0 | 10.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,631.3 | 155.8 | 10.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,545.0 | 810.0 | 10.55× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,409.2 | 228.0 | 10.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 190.0 | 10.58× faster |
| amax | 3 elements | 985.0 | 93.1 | 10.59× faster |
| Output reuse: isneginf | 8 × 3, float64 | 759.5 | 71.5 | 10.62× faster |
| sum | 3 elements | 988.0 | 93.0 | 10.62× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,040.3 | 566.7 | 10.66× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,770.0 | 1,290.0 | 10.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,023.5 | 95.0 | 10.77× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,720.0 | 3,300.0 | 10.82× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 244,285.2 | 22,466.0 | 10.87× faster |
| Arguments: size axis | 512 × 3, float64 | 1,740.0 | 160.0 | 10.87× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,351.3 | 124.2 | 10.88× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,458.2 | 17,505.2 | 10.88× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 183,967.8 | 16,904.2 | 10.88× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,841.0 | 17,421.7 | 10.90× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 243,707.7 | 22,358.7 | 10.90× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,745.8 | 158.5 | 11.01× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,962.0 | 17,143.7 | 11.08× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 103,160.0 | 9,280.0 | 11.12× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 184,358.0 | 16,564.2 | 11.13× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 183,458.0 | 16,439.0 | 11.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,488.5 | 580.5 | 11.18× faster |
| Output reuse: any | 512 × 3, float64 | 4,855.3 | 434.0 | 11.19× faster |
| fabs | 1,024 elements | 2,184.0 | 194.8 | 11.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,272.0 | 17,247.5 | 11.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,847.3 | 1,654.2 | 11.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,753.5 | 592.5 | 11.40× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,357.7 | 206.5 | 11.42× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,367.7 | 15,717.8 | 11.48× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,157.2 | 99.8 | 11.60× faster |
| linalg.det | 3 × 3 | 1,526.0 | 131.0 | 11.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,410.0 | 1,060.0 | 11.71× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,694.2 | 144.5 | 11.72× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,380.8 | 117.0 | 11.80× faster |
| mean | 3 elements | 1,664.8 | 139.7 | 11.91× faster |
| 3D vector normalization | pre-existing rows | 1,193.4 | 99.8 | 11.95× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,189.2 | 7,713.0 | 12.08× faster |
| determinant | 3 × 3 | 1,588.1 | 130.6 | 12.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 280,200.0 | 23,000.0 | 12.18× faster |
| random.randint | 3 elements | 2,829.3 | 231.8 | 12.21× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 280,259.8 | 22,880.0 | 12.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 230,638.4 | 18,814.0 | 12.26× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 110,729.3 | 9,024.5 | 12.27× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,903.2 | 236.5 | 12.28× faster |
| 2D vector normalization | pre-existing rows | 1,202.4 | 97.8 | 12.30× faster |
| nansum | 1,024 elements, finite/NaN | 4,477.8 | 361.0 | 12.40× faster |
| normalize | 3 elements | 1,212.7 | 97.7 | 12.41× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 223,493.0 | 17,934.2 | 12.46× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 230,049.2 | 18,376.7 | 12.52× faster |
| all | 3 elements | 1,238.2 | 98.6 | 12.55× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,932.4 | 153.7 | 12.58× faster |
| Output reuse: all | 512 × 3, float64 | 4,985.7 | 395.5 | 12.61× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 227,599.0 | 17,974.0 | 12.66× faster |
| linspace | 3 elements | 2,536.3 | 199.2 | 12.73× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,132.0 | 166.7 | 12.79× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,774.2 | 137.8 | 12.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,348.5 | 103.8 | 13.00× faster |
| Arguments: size axis | 8 × 3, float64 | 1,684.8 | 128.5 | 13.11× faster |
| argwhere | 3 elements | 1,615.6 | 122.9 | 13.14× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,060.0 | 2,120.0 | 13.24× faster |
| Output reuse: isposinf | 8 × 3, float64 | 958.5 | 71.2 | 13.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,129.7 | 158.2 | 13.46× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,487.0 | 13,086.0 | 13.79× faster |
| unique: return counts | 8 elements | 5,195.0 | 375.0 | 13.85× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,895.0 | 2,080.0 | 13.89× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,200.0 | 230.0 | 13.91× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,659.3 | 12,721.7 | 13.97× faster |
| Output reuse: mean | 8 × 3, float64 | 2,228.7 | 158.2 | 14.08× faster |
| tile | 3 elements | 1,970.8 | 139.2 | 14.15× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 197,080.2 | 13,917.2 | 14.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,376.2 | 167.6 | 14.18× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,243.7 | 12,559.0 | 14.19× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,384.4 | 168.0 | 14.20× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,530.5 | 12,560.7 | 14.21× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 198,458.2 | 13,912.7 | 14.26× faster |
| roll | 3 elements | 4,218.0 | 294.3 | 14.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 211,217.9 | 14,709.0 | 14.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,465.0 | 2,120.0 | 14.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,616.8 | 182.0 | 14.38× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,945.0 | 550.0 | 14.45× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,208.8 | 13,132.5 | 14.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,650.3 | 13,147.3 | 14.65× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,472.9 | 13,004.8 | 14.72× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,428.2 | 12,969.2 | 14.76× faster |
| Output reuse: var | 8 × 3, float64 | 5,122.8 | 346.8 | 14.77× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,090.3 | 13,048.5 | 14.80× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,992.5 | 540.0 | 14.80× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 193,786.3 | 13,051.3 | 14.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,523.4 | 13,901.7 | 14.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,975.0 | 2,080.0 | 14.89× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,834.7 | 12,778.8 | 14.93× faster |
| random.seed | seed value | 1,397.5 | 93.5 | 14.95× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 200,474.3 | 13,374.0 | 14.99× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,631.0 | 12,049.5 | 14.99× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,030.0 | 600.0 | 15.05× faster |
| Output reuse: std | 8 × 3, float64 | 5,364.2 | 354.5 | 15.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,222.9 | 14,190.2 | 15.31× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 214,642.7 | 13,791.2 | 15.56× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,404.5 | 11,764.0 | 15.59× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,569.0 | 11,580.3 | 15.59× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,052.0 | 195.3 | 15.63× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 182,556.3 | 11,634.3 | 15.69× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,761.8 | 12,203.8 | 15.80× faster |
| nanmax | 3 elements, finite/NaN | 1,774.5 | 112.0 | 15.84× faster |
| sum | 128 values, packed bool | 1,329.5 | 83.8 | 15.87× faster |
| Arguments: unique equal nan | 8 elements | 5,240.8 | 329.5 | 15.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 189,749.3 | 11,924.0 | 15.91× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,753.4 | 11,289.8 | 15.92× faster |
| Array protocol: contains | 3 int64 elements | 1,033.9 | 64.8 | 15.95× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,081.8 | 11,776.0 | 15.97× faster |
| nanmin | 3 elements, finite/NaN | 1,707.3 | 106.5 | 16.03× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,498.5 | 11,255.0 | 16.13× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,788.7 | 11,208.5 | 16.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,530.0 | 1,670.0 | 16.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,610.0 | 1,660.0 | 16.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 322.7 | 16.67× faster |
| Arguments: unique options | 8 elements | 8,647.5 | 517.5 | 16.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,733.5 | 103.0 | 16.83× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,839.5 | 168.5 | 16.85× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 228,373.0 | 13,289.3 | 17.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,955.0 | 1,625.0 | 17.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,648.0 | 149.5 | 17.71× faster |
| Arguments: var correction | 8 × 3, float64 | 5,646.0 | 315.5 | 17.90× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 17,530.0 | 970.0 | 18.07× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,555.1 | 1,630.0 | 18.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,540.0 | 1,390.0 | 18.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,860.0 | 1,400.0 | 18.47× faster |
| unique | 1,024 elements | 8,290.4 | 448.6 | 18.48× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,691.7 | 304.0 | 18.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,340.0 | 283.0 | 18.87× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,599.0 | 292.7 | 19.13× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 15,150.0 | 780.0 | 19.42× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,665.0 | 1,370.0 | 19.46× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,505.0 | 1,360.0 | 19.49× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 197,971.2 | 10,062.5 | 19.67× faster |
| Arguments: std correction | 8 × 3, float64 | 5,697.5 | 289.0 | 19.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 196,583.7 | 9,903.0 | 19.85× faster |
| nansum | 3 elements, finite/NaN | 2,309.5 | 113.2 | 20.39× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,368.0 | 795.0 | 20.59× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,955.2 | 190.0 | 20.82× faster |
| unique: return counts | 512 elements | 7,295.0 | 350.0 | 20.84× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,749.0 | 179.5 | 20.89× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,562.0 | 594.3 | 21.14× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,185.2 | 465.5 | 24.03× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,402.5 | 895.7 | 25.01× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,377.2 | 454.7 | 25.02× faster |
| unique | 3 elements | 4,700.0 | 186.6 | 25.19× faster |
| coplanar: integer points | 576 elements | 19,810.8 | 767.0 | 25.83× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,534.7 | 312.5 | 27.31× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 9,018.5 | 311.0 | 29.00× faster |
| unique: axis=0, return index | 8 × 2 | 16,075.0 | 500.0 | 32.15× faster |
| sum | 16,384 values, packed bool | 7,947.5 | 246.0 | 32.31× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,475.0 | 292.3 | 32.42× faster |
| std | 3 elements | 5,179.0 | 158.5 | 32.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,690.0 | 720.0 | 32.90× faster |
| unique: axis=0, return counts | 512 × 2 | 150,065.1 | 4,540.0 | 33.05× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,155.0 | 5,910.0 | 34.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,871.2 | 574.5 | 34.59× faster |
| isclose | 3 elements | 8,459.7 | 241.7 | 34.99× faster |
| unique: axis=0, return counts | 8 × 2 | 18,275.0 | 510.0 | 35.83× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 167,300.1 | 4,540.0 | 36.85× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 70,296.5 | 1,851.7 | 37.96× faster |
| unique: axis=0, return index | 512 × 2 | 150,435.1 | 3,910.0 | 38.47× faster |
| var | 3 elements | 4,743.3 | 120.2 | 39.44× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,705.5 | 218.5 | 44.42× faster |
| Arguments: allclose atol | 8 × 3, float64 | 10,181.0 | 218.0 | 46.70× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,650.2 | 179.5 | 59.33× faster |
| allclose | 3 elements | 9,609.2 | 148.3 | 64.82× faster |
| cross | 3 elements | 11,188.5 | 95.4 | 117.30× faster |
| 3D vector cross product | pre-existing rows | 11,106.0 | 94.2 | 117.89× faster |
| Array protocol: repr | 3 int64 elements | 12,921.5 | 108.4 | 119.19× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,044.0 | 153.8 | 136.87× faster |
| coplanar | 4 points | 13,650.7 | 55.8 | 244.86× faster |
| coplanar | 1,024 points | 724,402.0 | 982.0 | 737.68× faster |
| get vector math | Python setting | — | 54.6 | — |
| set vector math | Python setting | — | 58.8 | — |
| vector math | Python setting | — | 991.4 | — |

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

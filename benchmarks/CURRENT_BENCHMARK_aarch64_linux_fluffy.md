# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-22 13:07 MST on **fluffy**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4315/4501**
Output reuse at or above 2.0× NumPy: **848/1118**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **3.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 5,200.0 | 66,400.3 | 12.77× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 2,312.5 | 20,600.0 | 8.91× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,072.7 | 9,218.2 | 4.45× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 10,400.0 | 4.33× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 5,787.6 | 20,100.0 | 3.47× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 5,687.6 | 19,700.0 | 3.46× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 15,533.7 | 52,333.3 | 3.37× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 22,866.7 | 66,433.3 | 2.91× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 22,867.0 | 66,400.0 | 2.90× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 22,900.0 | 66,466.7 | 2.90× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,738.1 | 7,052.4 | 2.58× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,466.7 | 48,933.3 | 2.51× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,466.7 | 48,866.7 | 2.51× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,600.3 | 48,866.7 | 2.49× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,700.0 | 51,400.3 | 2.48× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 15,533.3 | 37,933.7 | 2.44× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 47,733.3 | 112,233.7 | 2.35× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,242.9 | 6,942.9 | 2.14× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,171.4 | 6,685.7 | 2.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 6,657.1 | 13,828.6 | 2.08× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,214.3 | 6,619.0 | 2.06× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 47,800.0 | 98,133.3 | 2.05× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 4,681.8 | 9,554.5 | 2.04× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 8,987.5 | 18,275.0 | 2.03× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 4,727.3 | 9,609.1 | 2.03× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 4,690.9 | 9,281.8 | 1.98× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 8,937.5 | 17,674.9 | 1.98× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,661.9 | 5,223.8 | 1.96× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 330.3 | 646.5 | 1.96× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,700.0 | 3,273.7 | 1.93× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,423.8 | 6,585.7 | 1.92× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 360.0 | 690.0 | 1.92× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 27,340.0 | 51,460.0 | 1.88× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 28,270.0 | 53,165.0 | 1.88× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 36,333.3 | 66,633.3 | 1.83× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 36,366.7 | 66,600.4 | 1.83× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,667.0 | 109,033.3 | 1.83× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,400.0 | 102,933.7 | 1.83× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 36,600.0 | 66,733.3 | 1.82× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 36,666.7 | 66,767.0 | 1.82× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,533.3 | 108,400.0 | 1.82× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,700.3 | 108,267.0 | 1.81× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 36,833.3 | 66,566.6 | 1.81× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 36,766.7 | 66,300.0 | 1.80× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,433.7 | 34,633.3 | 1.78× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,500.0 | 34,600.0 | 1.77× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,500.0 | 34,466.7 | 1.77× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,633.7 | 34,433.3 | 1.75× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 6,971.4 | 12,185.7 | 1.75× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,014.3 | 13,542.9 | 1.69× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,114.3 | 13,514.3 | 1.67× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,128.6 | 13,514.3 | 1.66× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,128.7 | 13,514.3 | 1.66× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,157.1 | 13,457.1 | 1.65× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,257.1 | 13,471.4 | 1.63× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,398,201.7 | 2,230,269.3 | 1.60× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,071.4 | 4,804.8 | 1.56× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 59,567.0 | 93,167.0 | 1.56× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 59,733.3 | 93,333.3 | 1.56× slower |
| 2D less with column and row broadcast **NumPy wins** | 8 by 35,937 × 1, float64/float64 | 277,634.0 | 432,148.2 | 1.56× slower |
| 2D less with column and row broadcast **NumPy wins** | 35,937 × 1 by 8, float64/float64 | 276,504.2 | 429,571.7 | 1.55× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 61,200.0 | 93,200.0 | 1.52× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,152.4 | 4,800.0 | 1.52× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 61,233.3 | 93,133.7 | 1.52× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 22,666.7 | 34,267.0 | 1.51× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,870.0 | 5,850.0 | 1.51× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 22,833.3 | 34,133.3 | 1.49× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,200.0 | 4,781.0 | 1.49× slower |
| 2D less with column and row broadcast **NumPy wins** | 35,937 × 1 by 9, float64/float64 | 291,037.0 | 433,370.7 | 1.49× slower |
| 2D less with column and row broadcast **NumPy wins** | 8 by 512 × 1, float64/float64 | 4,312.8 | 6,412.7 | 1.49× slower |
| 2D less with column and row broadcast **NumPy wins** | 9 by 35,937 × 1, float64/float64 | 294,131.2 | 436,751.5 | 1.48× slower |
| 2D less with column and row broadcast **NumPy wins** | 512 × 1 by 8, float64/float64 | 4,388.0 | 6,513.3 | 1.48× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 2,135.1 | 3,140.4 | 1.47× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,300.0 | 4,795.2 | 1.45× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 2,163.2 | 3,138.6 | 1.45× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 1,411,335.0 | 2,047,735.7 | 1.45× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 27,566.7 | 39,900.0 | 1.45× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,128.6 | 11,728.6 | 1.44× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 66,720.0 | 95,500.0 | 1.43× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 6,900.0 | 9,836.4 | 1.43× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,228.6 | 11,728.6 | 1.43× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 6,590.9 | 9,345.5 | 1.42× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,000.0 | 9,863.6 | 1.41× slower |
| 2D less with column and row broadcast **NumPy wins** | 512 × 1 by 9, float64/float64 | 4,611.7 | 6,494.5 | 1.41× slower |
| 2D less with column and row broadcast **NumPy wins** | 9 by 512 × 1, float64/float64 | 4,629.3 | 6,508.5 | 1.41× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 27,867.0 | 39,066.7 | 1.40× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 6,645.5 | 9,309.1 | 1.40× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,036.4 | 9,854.5 | 1.40× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,018.2 | 9,781.8 | 1.39× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 26,633.3 | 36,933.3 | 1.39× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 23,160.0 | 31,980.0 | 1.38× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 697.3 | 954.7 | 1.37× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 63.2 | 85.8 | 1.36× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 29,166.7 | 39,533.3 | 1.36× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 64.1 | 84.3 | 1.32× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 699.2 | 889.5 | 1.27× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 80,780.0 | 95,440.0 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 76,900.0 | 90,800.3 | 1.18× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 6,075.0 | 7,137.5 | 1.17× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,567.0 | 95,666.7 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 26,233.3 | 30,766.7 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 26,300.0 | 30,833.3 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 26,267.0 | 30,766.7 | 1.17× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,106.7 | 15,227.5 | 1.16× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 3,833.3 | 4,452.4 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,842.9 | 12,542.9 | 1.16× slower |
| stack: rank 2, bool, contiguous, axis=2 **NumPy wins** | 4,097 × 3 | 6,237.5 | 7,212.5 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 11,857.3 | 1.15× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 18,520.0 | 21,340.0 | 1.15× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,857.2 | 12,500.0 | 1.15× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 5,445.5 | 6,263.6 | 1.15× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 345,259.8 | 395,219.8 | 1.14× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 27,980.0 | 32,020.0 | 1.14× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 80,433.3 | 91,966.6 | 1.14× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 5,454.5 | 6,200.0 | 1.14× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 600.0 | 679.3 | 1.13× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 3,828.6 | 4,319.1 | 1.13× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 2,626.3 | 2,943.9 | 1.12× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,047.6 | 4,533.3 | 1.12× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 443.5 | 494.7 | 1.12× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 610.0 | 680.0 | 1.11× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 3,964.0 | 4,415.0 | 1.11× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 2,526.3 | 2,796.5 | 1.11× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,218.0 | 4,615.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,633.3 | 29,966.7 | 1.08× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 576 × 3 × 5 | 4,818.2 | 5,181.8 | 1.08× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 4,800.0 | 5,127.3 | 1.07× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,683,735.3 | 1,782,369.0 | 1.06× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,077.5 | 1,133.3 | 1.05× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,500.0 | 31,966.7 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,333.3 | 93,433.3 | 1.05× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,520.5 | 1,590.3 | 1.05× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 2,039,969.0 | 2,122,435.7 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 76,966.7 | 80,000.3 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 26,300.3 | 27,266.7 | 1.04× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 2 × 3 × 3 | 774,940.0 | 802,920.2 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 26,233.3 | 27,166.7 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 55.1 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,566.7 | 32,533.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,133.7 | 91,833.7 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,433.7 | 92,033.7 | 1.03× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 254,560.0 | 261,879.8 | 1.03× slower |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,941.2 | 5,077.0 | 1.03× slower |
| Array method: tolist **NumPy wins** | 3 elements | 128.2 | 131.5 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,828.6 | 11,100.0 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,828.7 | 11,100.0 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 88,867.0 | 91,066.7 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 93,800.0 | 96,100.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,300.0 | 31,033.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,666.7 | 31,400.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 88,900.3 | 90,933.7 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,266.7 | 30,933.3 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 67.3 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 90,866.7 | 92,566.7 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,233.3 | 20,600.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,514.3 | 12,728.6 | 1.02× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,373.0 | 9,532.5 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,366.7 | 30,867.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,871.4 | 12,057.1 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,400.0 | 30,866.7 | 1.02× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 15,533.3 | 15,766.7 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.2 | 68.3 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,928.6 | 12,100.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,466.7 | 30,866.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,442.9 | 10,571.4 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,466.7 | 19,700.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 94,933.3 | 96,066.7 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 3,823.9 | 3,866.7 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,590.5 | 4,633.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,533.3 | 30,800.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 67.5 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 12,100.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,033.3 | 4,061.9 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.8 | 71.2 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,500.0 | 91,900.0 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,733.3 | 30,866.7 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,676.2 | 4,695.2 | 1.00× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 14,273.5 | 14,328.5 | 1.00× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,985.7 | 12,028.6 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,619.0 | 4,633.3 | 1.00× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,000.0 | 81,233.3 | 1.00× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,614.3 | 12,628.6 | 1.00× slower |
| Arguments: ravel multi index order **NumPy wins** | 512 coordinates, F order | 3,200.0 | 3,200.0 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,642.9 | 12,642.9 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,057.1 | 12,028.6 | 1.00× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 226,279.8 | 225,340.0 | 1.00× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 15,700.0 | 15,633.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 19,433.3 | 19,333.3 | 1.01× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,114.3 | 12,014.3 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,239.0 | 16,104.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 19,533.3 | 19,367.0 | 1.01× faster |
| arcsinh | 1,024 elements | 6,909.0 | 6,849.5 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 31,366.7 | 31,066.7 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 55.6 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,993.5 | 27,647.5 | 1.01× faster |
| arccos | 1,024 elements | 4,551.5 | 4,487.9 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,771.4 | 12,585.7 | 1.01× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,759.0 | 11,585.9 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 19,633.3 | 19,333.3 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,915.5 | 27,485.5 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 32,266.7 | 31,766.7 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,600.0 | 1.02× faster |
| expm1 | 1,024 elements | 3,829.7 | 3,768.7 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,709.5 | 4,633.3 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,100.0 | 19,766.7 | 1.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,567.0 | 80,200.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 19,666.7 | 19,333.3 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,008.2 | 10,786.5 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,010.8 | 7,847.2 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,802.0 | 9,577.3 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,519.2 | 6,368.0 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,359.8 | 11,088.7 | 1.02× faster |
| arctan2 | 1,024 elements | 8,433.0 | 8,230.6 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,266.7 | 19,766.7 | 1.03× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 93,200.0 | 90,867.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,723.8 | 4,604.8 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,400.0 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,362.8 | 7,161.5 | 1.03× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,385.7 | 12,042.9 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,719.0 | 4,585.7 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,766.7 | 4,628.6 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,472.5 | 6,284.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,823.8 | 4,676.2 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,852.8 | 5,670.8 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,828.6 | 4,676.2 | 1.03× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,857.5 | 7,607.5 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,762.7 | 10,417.2 | 1.03× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 101,200.3 | 97,800.3 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,513.5 | 5,323.0 | 1.04× faster |
| log1p | 1,024 elements | 5,026.0 | 4,852.0 | 1.04× faster |
| log10 | 1,024 elements | 5,561.7 | 5,368.2 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,800.0 | 1.04× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 8,500.0 | 8,200.0 | 1.04× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,942.0 | 1,870.5 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,600.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,421.5 | 87,833.5 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,812.0 | 7,504.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| sinh | 1,024 elements | 6,545.2 | 6,280.7 | 1.04× faster |
| arctan | 1,024 elements | 3,650.0 | 3,500.0 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,814.5 | 9,405.7 | 1.04× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 88,800.3 | 85,033.3 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 1,100.0 | 1.05× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,956.7 | 1,868.3 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 41,766.7 | 39,866.7 | 1.05× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,951.8 | 1,855.7 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,799.7 | 5,512.5 | 1.05× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,512.5 | 6,187.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,400.0 | 1.05× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,060,080.0 | 1,005,880.2 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,649.5 | 1.06× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,714.3 | 12,028.6 | 1.06× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,612.0 | 6,255.0 | 1.06× faster |
| arcsin | 1,024 elements | 4,168.8 | 3,943.0 | 1.06× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,175.0 | 5,837.5 | 1.06× faster |
| cos | 1,024 elements | 4,294.2 | 4,058.1 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 11,900.0 | 1.06× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 42,100.3 | 39,733.3 | 1.06× faster |
| Array method: reshape | 1,024 elements | 166.0 | 156.5 | 1.06× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 283,200.3 | 266,667.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,614.3 | 4,342.9 | 1.06× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,014.3 | 3,776.2 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,657.7 | 74,912.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,614.3 | 4,338.1 | 1.06× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,904.7 | 5,551.0 | 1.06× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 518,834.0 | 487,534.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,952.4 | 4,647.6 | 1.07× faster |
| sin | 1,024 elements | 3,983.7 | 3,736.6 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 750.0 | 1.07× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,933.2 | 1,805.7 | 1.07× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 97,733.3 | 91,233.3 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,750.0 | 11,900.0 | 1.07× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,950.3 | 1,820.0 | 1.07× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,933.5 | 1,803.0 | 1.07× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 90,433.7 | 84,200.3 | 1.07× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 472,020.0 | 438,380.0 | 1.08× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,600.0 | 1.08× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 524,280.0 | 486,460.2 | 1.08× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 499,634.0 | 462,734.0 | 1.08× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 88,733.7 | 82,033.3 | 1.08× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,422.0 | 5,935.0 | 1.08× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,361.5 | 4,029.0 | 1.08× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,861.5 | 2,633.0 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 2,360.0 | 2,170.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,227.7 | 70,072.2 | 1.09× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 23,320.0 | 21,360.0 | 1.09× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 922,860.2 | 844,980.2 | 1.09× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,617.5 | 4,225.5 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 230.0 | 210.2 | 1.09× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,267.0 | 27,600.0 | 1.10× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 25,366.7 | 23,100.0 | 1.10× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 8,925.0 | 8,125.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.3 | 88.6 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 111.0 | 101.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,585.7 | 4,157.2 | 1.10× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 272,267.0 | 246,300.3 | 1.11× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 25,300.0 | 22,866.7 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 30,366.7 | 27,400.3 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 30,233.3 | 27,266.7 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 111.5 | 100.5 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 90,700.3 | 81,733.3 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 30,267.0 | 27,266.7 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,685.7 | 4,219.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,171.4 | 10,957.1 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| tan | 1,024 elements | 4,586.9 | 4,125.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 90,600.3 | 81,466.7 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 12,514.3 | 11,228.6 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 30,433.3 | 27,300.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 32,000.0 | 28,700.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,067.0 | 81,600.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,231.0 | 54,842.5 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,100.0 | 10,828.6 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,300.0 | 84,367.0 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 89,166.7 | 79,666.7 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,542.9 | 11,200.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 30,633.3 | 27,267.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 30,566.7 | 27,200.0 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,042.9 | 10,714.3 | 1.12× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,936.4 | 4,390.9 | 1.12× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,680,440.2 | 1,493,880.2 | 1.12× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 271.7 | 241.4 | 1.13× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 259,333.7 | 230,333.7 | 1.13× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,851.0 | 2,529.5 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 30,733.3 | 27,266.7 | 1.13× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,384,000.2 | 1,227,460.2 | 1.13× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,718.2 | 4,181.8 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,433.3 | 3,928.6 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,642.9 | 11,185.7 | 1.13× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 217.3 | 192.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 230.0 | 203.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,234.9 | 1,089.6 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,761.9 | 4,200.0 | 1.13× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 847,420.0 | 746,860.0 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 90,933.3 | 80,033.3 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,900.0 | 10,471.4 | 1.14× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,583.5 | 6,664.0 | 1.14× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 274,200.3 | 240,100.3 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 92,933.3 | 81,367.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,200.0 | 80,700.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,771.4 | 11,171.4 | 1.14× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,133.1 | 5,364.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 182.7 | 159.8 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,814.3 | 11,171.4 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,214.3 | 10,642.9 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,104.8 | 2,700.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,633.3 | 4,019.0 | 1.15× faster |
| Array method: transpose | 3 elements | 184.5 | 160.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,733.3 | 4,104.8 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 535,700.7 | 463,967.0 | 1.15× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 587,100.7 | 508,300.7 | 1.16× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,333.3 | 40,000.0 | 1.16× faster |
| Array method: ravel | 3 elements | 111.2 | 95.9 | 1.16× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,800.0 | 8,450.0 | 1.16× faster |
| power | 1,024 elements | 6,872.0 | 5,924.7 | 1.16× faster |
| pow | 1,024 elements | 6,875.0 | 5,923.4 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,847.6 | 4,176.2 | 1.16× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 10,460.5 | 8,989.0 | 1.16× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 350.0 | 300.0 | 1.17× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,791.5 | 4,107.0 | 1.17× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,362.5 | 8,025.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,957.1 | 10,228.6 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 30,433.3 | 26,033.3 | 1.17× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,164.5 | 1,851.5 | 1.17× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 292,860.0 | 250,400.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,628.6 | 3,952.4 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 30,533.3 | 26,033.3 | 1.17× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 561,334.0 | 478,133.7 | 1.17× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 415.0 | 353.3 | 1.17× faster |
| Arguments: empty dtype | 8 × 3, int64 | 203.5 | 173.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,242.9 | 2,752.4 | 1.18× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,412.5 | 7,987.5 | 1.18× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,273.7 | 8,712.2 | 1.18× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 418.0 | 353.7 | 1.18× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 26,166.7 | 22,133.3 | 1.18× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,925.0 | 8,387.5 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,800.3 | 26,000.0 | 1.18× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 40,666.7 | 34,300.0 | 1.19× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 30,976.0 | 26,107.0 | 1.19× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 532,433.7 | 448,600.7 | 1.19× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 40,633.3 | 34,233.7 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,633.3 | 34,233.3 | 1.19× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,700.0 | 34,266.7 | 1.19× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 51,500.3 | 43,333.3 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,614.3 | 3,881.0 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,100.0 | 10,157.1 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,942.9 | 4,147.6 | 1.19× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,306.0 | 1,095.5 | 1.19× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 549,634.0 | 460,733.7 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,319.0 | 2,781.0 | 1.19× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 46,666.7 | 39,100.3 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 46,566.7 | 39,000.0 | 1.19× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 46,666.7 | 39,066.7 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 126.7 | 1.20× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,524.2 | 4,621.7 | 1.20× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 46,766.7 | 39,033.3 | 1.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,747.6 | 3,957.1 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,304.8 | 2,752.4 | 1.20× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,100.3 | 76,433.7 | 1.20× faster |
| Arguments: ravel multi index modes | 512 elements | 2,430.0 | 2,010.0 | 1.21× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,449.2 | 1,198.5 | 1.21× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 30,733.3 | 25,333.3 | 1.21× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,471.5 | 8,628.5 | 1.21× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,527.3 | 6,181.8 | 1.22× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 247,820.0 | 203,499.8 | 1.22× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,163.6 | 5,881.8 | 1.22× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 247,300.0 | 203,040.0 | 1.22× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,033.3 | 43,466.7 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,390.5 | 2,776.2 | 1.22× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 947,440.0 | 774,300.0 | 1.22× faster |
| log2 | 1,024 elements | 3,861.3 | 3,154.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 1,100.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,642.9 | 3,776.2 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,554.5 | 6,136.4 | 1.23× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,705.0 | 3,821.5 | 1.23× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 430.2 | 349.0 | 1.23× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,728.0 | 3,834.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,371.4 | 2,733.3 | 1.23× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 421.5 | 341.2 | 1.24× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,352.3 | 1,093.8 | 1.24× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,600.3 | 44,133.3 | 1.24× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 4,675.0 | 3,775.0 | 1.24× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 15,733.3 | 12,700.0 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,245.5 | 5,845.5 | 1.24× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 54,800.3 | 44,200.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 117.8 | 95.0 | 1.24× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 52,066.7 | 41,966.7 | 1.24× faster |
| Array method: reshape | 3 elements | 166.0 | 133.8 | 1.24× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,103.0 | 1,694.5 | 1.24× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 52,567.0 | 42,133.3 | 1.25× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,333.3 | 35,433.3 | 1.25× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 4,475.0 | 3,575.0 | 1.25× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,298.7 | 4,228.5 | 1.25× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 7,054.7 | 5,629.0 | 1.25× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,204.5 | 1,751.0 | 1.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,705.5 | 12,470.5 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 15,500.0 | 12,300.0 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 393.7 | 312.0 | 1.26× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 430.0 | 339.5 | 1.27× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,766.5 | 2,181.0 | 1.27× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 211,000.0 | 166,220.0 | 1.27× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,765.5 | 2,176.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 416.5 | 326.8 | 1.27× faster |
| Arguments: ravel multi index modes | 8 elements | 723.7 | 567.0 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 5,862.6 | 4,587.5 | 1.28× faster |
| log | 1,024 elements | 3,690.8 | 2,886.3 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,509.5 | 2,738.1 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,471.4 | 2,704.8 | 1.28× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,332.0 | 7,271.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 348.5 | 271.0 | 1.29× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 321.0 | 249.5 | 1.29× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 322.7 | 250.5 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,436.9 | 1,114.9 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,600.0 | 1.29× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 68,400.0 | 53,000.0 | 1.29× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 5,862.5 | 4,537.5 | 1.29× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 11,171.5 | 8,643.0 | 1.29× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,518.5 | 1,173.8 | 1.29× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,090.9 | 7,018.2 | 1.30× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,944.5 | 7,674.5 | 1.30× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,593.8 | 3,544.0 | 1.30× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 426.2 | 328.5 | 1.30× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 7,736.4 | 5,954.5 | 1.30× faster |
| zeros | 1,024 elements | 233.7 | 179.7 | 1.30× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,516.9 | 1,166.2 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,881.0 | 2,214.3 | 1.30× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,690.9 | 5,900.0 | 1.30× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 259,167.0 | 198,700.0 | 1.30× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 279,500.0 | 214,280.2 | 1.30× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 46,167.0 | 35,333.3 | 1.31× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,633.3 | 45,633.3 | 1.31× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,466.7 | 47,800.0 | 1.31× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,212.5 | 4,750.0 | 1.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,453.8 | 1,110.8 | 1.31× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,048,420.0 | 800,380.2 | 1.31× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,212.5 | 4,737.5 | 1.31× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,200.0 | 4,725.0 | 1.31× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,745.5 | 5,900.0 | 1.31× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 273,400.3 | 208,133.3 | 1.31× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 536,867.3 | 408,400.7 | 1.31× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 263,167.0 | 200,133.3 | 1.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,600.0 | 1.32× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,346.2 | 1,020.0 | 1.32× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 370.0 | 280.0 | 1.32× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,525.0 | 7,200.0 | 1.32× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,558.5 | 1,175.4 | 1.33× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 12,183.2 | 9,181.2 | 1.33× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 343.2 | 258.5 | 1.33× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,466.7 | 47,033.3 | 1.33× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 274,900.0 | 206,520.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 3,600.0 | 2,700.0 | 1.33× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,433.3 | 46,800.3 | 1.33× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 257,579.8 | 193,000.0 | 1.33× faster |
| empty | 1,024 elements | 151.8 | 113.7 | 1.33× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 412.2 | 308.8 | 1.34× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 65,200.0 | 48,766.7 | 1.34× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,712.5 | 7,262.5 | 1.34× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 34,700.3 | 25,933.3 | 1.34× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,518.2 | 7,109.1 | 1.34× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 34,766.7 | 25,966.7 | 1.34× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,472.7 | 7,072.7 | 1.34× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 222.0 | 165.5 | 1.34× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 275,133.3 | 205,033.7 | 1.34× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,872.7 | 5,118.2 | 1.34× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,125.0 | 6,787.5 | 1.34× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,675.0 | 7,187.5 | 1.35× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 419.2 | 311.3 | 1.35× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,909.5 | 2,157.1 | 1.35× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 4,000.0 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 731.2 | 541.5 | 1.35× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 52,000.0 | 38,500.0 | 1.35× faster |
| exp | 1,024 elements | 3,210.5 | 2,377.0 | 1.35× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 68,400.0 | 50,633.3 | 1.35× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 273,239.8 | 202,259.8 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 529,175.1 | 391,056.6 | 1.35× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,887.5 | 20,600.1 | 1.35× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,100.0 | 5,981.8 | 1.35× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 66,500.0 | 49,066.7 | 1.36× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 6,100.0 | 4,500.0 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,545.5 | 7,027.3 | 1.36× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 304.0 | 223.5 | 1.36× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 685,400.0 | 503,420.0 | 1.36× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 5,267.0 | 3,866.7 | 1.36× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 28,200.0 | 20,662.5 | 1.36× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 7,372.8 | 5,400.0 | 1.37× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 66,633.3 | 48,733.3 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,296.8 | 947.0 | 1.37× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,425.0 | 4,687.5 | 1.37× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,890.9 | 5,027.3 | 1.37× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 68,733.3 | 50,100.0 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 351.2 | 255.7 | 1.37× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,636.4 | 2,645.5 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 71,566.7 | 51,933.3 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 537,936.8 | 390,319.6 | 1.38× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,518.2 | 4,727.4 | 1.38× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 34,166.7 | 24,700.3 | 1.38× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 67,233.3 | 48,600.0 | 1.38× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 28,250.0 | 20,412.6 | 1.38× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,300.0 | 1.38× faster |
| Arguments: astype copy | 512 × 3, float64 | 180.0 | 130.0 | 1.38× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 9,737.5 | 7,025.0 | 1.39× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,225.0 | 7,375.0 | 1.39× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,800.0 | 1.39× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 34,266.7 | 24,666.7 | 1.39× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 39,366.7 | 28,300.0 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,590.8 | 1,143.1 | 1.39× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 85,967.0 | 61,766.7 | 1.39× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 66,700.0 | 47,900.0 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 7,381.9 | 5,300.0 | 1.39× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 86,233.3 | 61,900.0 | 1.39× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 510,310.3 | 365,901.5 | 1.39× faster |
| Arguments: astype copy | 8 × 3, float64 | 137.5 | 98.5 | 1.40× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,890.9 | 4,936.4 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,900.0 | 29,266.7 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 38,667.0 | 27,666.7 | 1.40× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 65,033.3 | 46,466.7 | 1.40× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,900.0 | 3,500.0 | 1.40× faster |
| nvarray | 3 elements | 137.2 | 98.0 | 1.40× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,967.2 | 4,975.0 | 1.40× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,900.0 | 27,766.7 | 1.40× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,433.7 | 46,600.3 | 1.40× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 66,400.3 | 47,267.0 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,910.8 | 2,067.7 | 1.41× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,799.5 | 4,830.0 | 1.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,069.2 | 2,180.0 | 1.41× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 289.5 | 205.5 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,736.4 | 4,763.6 | 1.41× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,705.7 | 4,741.5 | 1.41× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,525.0 | 6,025.0 | 1.41× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,766.7 | 62,000.3 | 1.42× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 163,333.7 | 115,366.7 | 1.42× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 5,666.7 | 4,000.0 | 1.42× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 3,600.0 | 1.42× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,055.5 | 7,093.5 | 1.42× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 67,733.7 | 47,733.3 | 1.42× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 87,800.0 | 61,866.7 | 1.42× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,700.3 | 61,766.7 | 1.42× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,972.7 | 4,909.1 | 1.42× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,283.4 | 4,422.2 | 1.42× faster |
| Arguments: empty dtype | 512 × 3, int64 | 270.0 | 190.0 | 1.42× faster |
| sqrt | 1,024 elements | 605.9 | 426.0 | 1.42× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 67,700.0 | 47,600.0 | 1.42× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,925.0 | 6,275.0 | 1.42× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 63,400.0 | 44,466.7 | 1.43× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,109.1 | 7,081.8 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,870.7 | 4,808.5 | 1.43× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,645.5 | 6,745.5 | 1.43× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 178,760.0 | 124,960.0 | 1.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,972.7 | 4,872.7 | 1.43× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 315.0 | 220.0 | 1.43× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 318.2 | 222.2 | 1.43× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 34,233.3 | 23,900.0 | 1.43× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,045.5 | 4,918.2 | 1.43× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,772.7 | 4,727.3 | 1.43× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 70,633.3 | 49,266.7 | 1.43× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 36,466.7 | 25,433.3 | 1.43× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 155,200.0 | 108,233.3 | 1.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,061.5 | 2,132.3 | 1.44× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 147,533.3 | 102,733.3 | 1.44× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,412.5 | 7,250.0 | 1.44× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 274,760.2 | 191,000.0 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,027.3 | 4,881.8 | 1.44× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,818.2 | 4,736.5 | 1.44× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,862.5 | 6,850.0 | 1.44× faster |
| arange: bool | 1 elements | 206.7 | 143.5 | 1.44× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,463.6 | 4,481.8 | 1.44× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 67,233.7 | 46,567.0 | 1.44× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 13,718.2 | 9,500.0 | 1.44× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 38,766.7 | 26,833.3 | 1.44× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 510,675.5 | 353,326.0 | 1.45× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,620.0 | 1,120.0 | 1.45× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,800.0 | 3,318.2 | 1.45× faster |
| Arguments: identity dtype | 512 × 512, int64 | 25,444.9 | 17,575.0 | 1.45× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,525.0 | 5,887.5 | 1.45× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,008,260.0 | 696,220.0 | 1.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,521,020.2 | 1,049,100.0 | 1.45× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 34,133.3 | 23,533.3 | 1.45× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 38,733.3 | 26,700.0 | 1.45× faster |
| empty | 3 elements | 124.6 | 85.9 | 1.45× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,095.4 | 2,130.8 | 1.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,129.2 | 2,153.9 | 1.45× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,900.3 | 24,700.0 | 1.45× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 302.8 | 208.2 | 1.45× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,667.0 | 24,533.3 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,681.8 | 9,409.1 | 1.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,469.0 | 1,697.0 | 1.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,123.1 | 2,144.6 | 1.46× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 91,367.0 | 62,700.0 | 1.46× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 274.0 | 188.0 | 1.46× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 155,367.0 | 106,566.7 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,552.4 | 5,176.2 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 97,033.3 | 66,400.3 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 97,033.3 | 66,400.0 | 1.46× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,641.5 | 1,123.1 | 1.46× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,142,820.0 | 781,840.0 | 1.46× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,945.5 | 3,381.8 | 1.46× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 32,133.3 | 21,966.7 | 1.46× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 310,200.3 | 211,866.7 | 1.46× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 299,700.3 | 204,433.7 | 1.47× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 97,267.0 | 66,333.7 | 1.47× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 7,227.3 | 4,927.4 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,150.8 | 2,147.7 | 1.47× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,300.0 | 21,333.3 | 1.47× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,709.1 | 3,209.1 | 1.47× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 70,667.0 | 48,133.3 | 1.47× faster |
| Arguments: full array fill | 8 × 3, float64 | 473.7 | 322.5 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,528.6 | 5,123.8 | 1.47× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,381.8 | 7,063.6 | 1.47× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 12,300.0 | 8,366.7 | 1.47× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,272.7 | 9,027.3 | 1.47× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,333.3 | 21,300.3 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,666.2 | 1,132.3 | 1.47× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,500.0 | 5,775.0 | 1.47× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 279,680.0 | 190,000.0 | 1.47× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,890.9 | 6,718.2 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,495.2 | 5,090.5 | 1.47× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 32,933.3 | 22,366.7 | 1.47× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 32,100.0 | 21,800.0 | 1.47× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,683.3 | 7,933.3 | 1.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,695.3 | 5,223.8 | 1.47× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,512.5 | 5,775.0 | 1.47× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,537.5 | 5,787.5 | 1.48× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 70,666.7 | 47,900.0 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,026.2 | 2,050.8 | 1.48× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,333.3 | 21,233.3 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,609.5 | 5,147.6 | 1.48× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 91,467.0 | 61,866.7 | 1.48× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 71,367.0 | 48,267.0 | 1.48× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,987.5 | 6,075.0 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,676.2 | 5,185.7 | 1.48× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 16,633.3 | 11,233.3 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,193.8 | 2,156.9 | 1.48× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 12,216.7 | 8,250.0 | 1.48× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 7,290.9 | 4,918.2 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,795.2 | 5,257.1 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,647.7 | 5,157.1 | 1.48× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,963.6 | 3,345.5 | 1.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,272.7 | 8,945.5 | 1.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,533.3 | 5,076.2 | 1.48× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,940.5 | 1,981.0 | 1.48× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 65,733.3 | 44,266.7 | 1.48× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,683.3 | 7,866.7 | 1.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 98,800.0 | 66,466.7 | 1.49× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,290.9 | 8,936.4 | 1.49× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 37,600.3 | 25,266.7 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,804.8 | 5,238.1 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,015.4 | 2,023.1 | 1.49× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 65,700.3 | 44,066.7 | 1.49× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,972.7 | 5,345.5 | 1.49× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,529.2 | 3,033.3 | 1.49× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 66,200.0 | 44,333.3 | 1.49× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,116.7 | 13,466.8 | 1.49× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,233.3 | 36,966.7 | 1.49× faster |
| zeros | 3 elements | 135.4 | 90.6 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 18,887.5 | 12,637.5 | 1.49× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 32,900.0 | 22,000.0 | 1.50× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,908.3 | 3,950.0 | 1.50× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,504.2 | 2,341.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 18,950.0 | 12,662.5 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,150.0 | 12,787.5 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,133.3 | 36,800.3 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 20,137.6 | 13,437.6 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,900.0 | 13,275.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 20,137.5 | 13,425.0 | 1.50× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,883.3 | 11,250.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,125.0 | 12,737.6 | 1.50× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,966.7 | 11,300.0 | 1.50× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 99,900.3 | 66,533.3 | 1.50× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 414,900.0 | 276,320.0 | 1.50× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 65,833.3 | 43,833.3 | 1.50× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,300.0 | 20,833.3 | 1.50× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,116.7 | 13,383.3 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 20,200.0 | 13,437.5 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 20,175.0 | 13,412.6 | 1.50× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,950.0 | 1,960.2 | 1.50× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,885.7 | 2,581.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 58,533.3 | 38,866.7 | 1.51× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,600.0 | 3,054.2 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 55,633.3 | 36,933.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,600.0 | 36,900.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,566.7 | 36,866.7 | 1.51× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 16,633.3 | 11,033.3 | 1.51× faster |
| float64 | scalar 1,024 | 123.3 | 81.7 | 1.51× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,258.4 | 4,150.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 100,400.0 | 66,567.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 100,467.0 | 66,566.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 55,733.3 | 36,900.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,733.7 | 36,900.0 | 1.51× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 288.5 | 191.0 | 1.51× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 612,200.0 | 405,279.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,800.0 | 36,933.3 | 1.51× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 38,433.3 | 25,433.3 | 1.51× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,443.5 | 954.7 | 1.51× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,186.0 | 5,414.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,700.0 | 5,090.9 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,766.7 | 36,866.7 | 1.51× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 38,433.3 | 25,400.0 | 1.51× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,941.7 | 3,925.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,766.7 | 36,833.3 | 1.51× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,233.3 | 4,116.7 | 1.51× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 324,467.0 | 214,133.7 | 1.52× faster |
| arange: bool | 2 elements | 222.0 | 146.5 | 1.52× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 12,233.3 | 8,066.7 | 1.52× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,966.7 | 63,167.0 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 81.2 | 1.52× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 4,047.6 | 2,661.9 | 1.52× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,975.0 | 5,900.1 | 1.52× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,683.3 | 7,666.7 | 1.52× faster |
| nvarray | 1,024 elements | 239.9 | 157.4 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,362.5 | 4,825.0 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 20,412.5 | 13,375.1 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,387.5 | 12,700.0 | 1.53× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,909.1 | 9,109.1 | 1.53× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 328,967.3 | 215,367.0 | 1.53× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 33,700.0 | 22,033.3 | 1.53× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,891.7 | 3,850.1 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 20,487.5 | 13,387.5 | 1.53× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 12,350.0 | 8,066.7 | 1.53× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 12,283.3 | 8,016.7 | 1.53× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,904.8 | 2,547.6 | 1.53× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 19,900.2 | 12,966.7 | 1.53× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,216.7 | 4,050.0 | 1.53× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,216.7 | 4,050.0 | 1.53× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,109.1 | 5,281.8 | 1.54× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 19,933.5 | 12,966.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,400.0 | 4,812.5 | 1.54× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,925.0 | 3,850.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,778.5 | 1,155.5 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 97,800.0 | 63,533.4 | 1.54× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 33,733.3 | 21,900.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,871.4 | 5,109.5 | 1.54× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,737.5 | 5,021.5 | 1.54× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,133.3 | 17,600.3 | 1.54× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,600.0 | 2,983.3 | 1.54× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,850.0 | 6,387.5 | 1.54× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,250.5 | 5,348.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,687.5 | 12,762.5 | 1.54× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 178,086.5 | 115,349.2 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,981.0 | 5,166.7 | 1.54× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 4,081.0 | 2,638.1 | 1.55× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,437.5 | 6,100.0 | 1.55× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,616.7 | 2,979.2 | 1.55× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 28,212.5 | 18,200.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,462.5 | 4,812.5 | 1.55× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,181.8 | 5,272.7 | 1.55× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 157,433.3 | 101,366.7 | 1.55× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,362.5 | 6,025.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,275.4 | 2,107.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,362.5 | 4,737.5 | 1.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 103,333.3 | 66,467.0 | 1.55× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,040.5 | 6,454.0 | 1.56× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 306.5 | 197.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,115.4 | 2,001.5 | 1.56× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 28,600.0 | 18,366.7 | 1.56× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,433.3 | 17,600.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,292.3 | 2,110.8 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,312.5 | 4,687.5 | 1.56× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,200.0 | 17,433.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,575.0 | 4,850.0 | 1.56× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,566.7 | 2,283.3 | 1.56× faster |
| sqrt out **Below 2.0×** | 512 elements | 500.0 | 320.0 | 1.56× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,400.0 | 9,200.0 | 1.57× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,833.3 | 20,333.7 | 1.57× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,714.0 | 4,286.0 | 1.57× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,700.0 | 2,358.3 | 1.57× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 28,666.7 | 18,266.7 | 1.57× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 14,381.8 | 9,163.6 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,109.5 | 5,166.7 | 1.57× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,445.5 | 9,200.0 | 1.57× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 146,433.3 | 93,233.3 | 1.57× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,219.0 | 2,685.7 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,884.4 | 1,198.8 | 1.57× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,733.3 | 2,375.0 | 1.57× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 177,647.5 | 113,005.7 | 1.57× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 16,516.7 | 10,500.0 | 1.57× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,609.0 | 5,468.4 | 1.57× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,409.1 | 9,772.7 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,437.5 | 4,712.5 | 1.58× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,825.0 | 6,225.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 58,133.3 | 36,800.0 | 1.58× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 4,057.1 | 2,566.7 | 1.58× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 295.3 | 186.7 | 1.58× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,681.8 | 9,281.8 | 1.58× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 15,463.6 | 9,772.7 | 1.58× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,769.0 | 6,804.5 | 1.58× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,666.7 | 2,316.7 | 1.58× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 760,000.0 | 480,180.2 | 1.58× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 86,000.0 | 54,333.3 | 1.58× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 16,516.7 | 10,433.3 | 1.58× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,718.2 | 9,290.9 | 1.58× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,101,160.0 | 694,860.2 | 1.58× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,700.0 | 51,500.0 | 1.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 15,345.5 | 9,672.7 | 1.59× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 16,633.3 | 10,483.3 | 1.59× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 16,633.3 | 10,483.3 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,700.0 | 51,466.7 | 1.59× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,416.7 | 4,041.7 | 1.59× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 177,698.2 | 111,916.2 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,562.5 | 4,762.5 | 1.59× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 24,833.5 | 15,633.5 | 1.59× faster |
| arange: integer step float dtype | 576 elements | 504.3 | 317.2 | 1.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,662.5 | 2,304.2 | 1.59× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 140,367.0 | 88,300.0 | 1.59× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,725.0 | 2,970.0 | 1.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,100.0 | 17,033.3 | 1.59× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 28,533.3 | 17,933.7 | 1.59× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,866.7 | 2,428.6 | 1.59× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 4,095.2 | 2,571.4 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 58,933.3 | 37,000.0 | 1.59× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 32,233.3 | 20,233.3 | 1.59× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,050.0 | 4,424.5 | 1.59× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,200.0 | 17,066.7 | 1.59× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 279.7 | 175.5 | 1.59× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,750.0 | 4,233.3 | 1.59× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,525.0 | 2,208.3 | 1.60× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 373,400.0 | 233,520.0 | 1.60× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 499.9 | 1.60× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 29,137.5 | 18,200.0 | 1.60× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 21,400.0 | 13,366.7 | 1.60× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,247.7 | 2,652.4 | 1.60× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 292.5 | 182.5 | 1.60× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 326.3 | 203.5 | 1.60× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,704.2 | 2,308.3 | 1.60× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 485,514.8 | 302,398.5 | 1.61× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,183.5 | 8,833.3 | 1.61× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,324,540.2 | 824,580.0 | 1.61× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,700.0 | 19,733.3 | 1.61× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,966.7 | 9,316.7 | 1.61× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,904.8 | 2,428.6 | 1.61× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,700.0 | 19,700.0 | 1.61× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 15,727.3 | 9,754.5 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,500.0 | 1.61× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,972.7 | 9,272.7 | 1.61× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,905.3 | 1,798.2 | 1.62× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,531,280.0 | 947,000.2 | 1.62× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,050.0 | 6,212.5 | 1.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,600.0 | 1.62× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,770.2 | 1,710.5 | 1.62× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,087.0 | 4,373.0 | 1.62× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,741.7 | 4,150.0 | 1.62× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| arcsinh | 3 elements | 255.2 | 157.0 | 1.63× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 132,433.3 | 81,433.3 | 1.63× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 133,967.0 | 82,300.3 | 1.63× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,241.2 | 1,375.7 | 1.63× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,108.0 | 4,362.5 | 1.63× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,416.7 | 3,933.3 | 1.63× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 180,166.7 | 110,426.5 | 1.63× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,477.0 | 3,350.0 | 1.63× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,361.0 | 4,498.0 | 1.64× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,133.0 | 4,358.5 | 1.64× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 90,466.7 | 55,266.7 | 1.64× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,300.0 | 6,900.0 | 1.64× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 439,540.0 | 268,340.0 | 1.64× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,963.6 | 8,518.2 | 1.64× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,257.1 | 2,595.2 | 1.64× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,272.7 | 8,090.9 | 1.64× faster |
| log10 | 3 elements | 244.5 | 149.0 | 1.64× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 21,266.7 | 12,933.3 | 1.64× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 134,166.7 | 81,566.7 | 1.64× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 86,566.7 | 52,600.0 | 1.65× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 89,800.0 | 54,533.3 | 1.65× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,933.5 | 9,066.7 | 1.65× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,166.7 | 8,600.0 | 1.65× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 289.8 | 175.8 | 1.65× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 227,320.0 | 137,880.0 | 1.65× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 325.3 | 197.3 | 1.65× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,387.0 | 4,479.5 | 1.65× faster |
| sinh | 3 elements | 251.5 | 152.5 | 1.65× faster |
| sin out **Below 2.0×** | 8 elements | 330.0 | 200.0 | 1.65× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 731,100.0 | 442,580.0 | 1.65× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,895.8 | 2,358.3 | 1.65× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,575.0 | 6,400.0 | 1.65× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 381,760.0 | 230,940.2 | 1.65× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 318.3 | 192.3 | 1.66× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,061.9 | 2,452.4 | 1.66× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,990.9 | 8,436.4 | 1.66× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,309.1 | 8,018.2 | 1.66× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,012.5 | 2,412.5 | 1.66× faster |
| arcsin | 3 elements | 242.5 | 145.8 | 1.66× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,170.2 | 1,303.5 | 1.66× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 143,533.7 | 86,166.7 | 1.67× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,045.5 | 8,427.3 | 1.67× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,166.7 | 6,700.0 | 1.67× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 309.5 | 185.5 | 1.67× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,381.8 | 8,018.2 | 1.67× faster |
| iterable | 1,024 elements | 113.5 | 68.0 | 1.67× faster |
| Array method: copy | 3 elements | 176.9 | 105.9 | 1.67× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 255.5 | 153.0 | 1.67× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 5,110.5 | 3,059.6 | 1.67× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,940.6 | 5,341.4 | 1.67× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,105.5 | 13,205.5 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 298.0 | 178.0 | 1.67× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.5 | 201.5 | 1.67× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 5,428.1 | 3,236.8 | 1.68× faster |
| iterable | 3 elements | 113.2 | 67.5 | 1.68× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,730.0 | 1,030.0 | 1.68× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,954.7 | 5,330.9 | 1.68× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 320,440.0 | 190,720.0 | 1.68× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,266.7 | 55,500.0 | 1.68× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,609.1 | 4,518.2 | 1.68× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 38,133.3 | 22,633.3 | 1.68× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 27,365.0 | 16,230.0 | 1.69× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,012.5 | 5,937.5 | 1.69× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 270.8 | 160.5 | 1.69× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 5,143.9 | 3,049.1 | 1.69× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 318.5 | 188.7 | 1.69× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,245.5 | 4,290.9 | 1.69× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,575.1 | 6,262.5 | 1.69× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,524.0 | 8,006.0 | 1.69× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 14,390.9 | 8,509.1 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,600.0 | 4,490.9 | 1.69× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,245.5 | 4,272.7 | 1.70× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 140,367.0 | 82,767.0 | 1.70× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,690.9 | 8,072.7 | 1.70× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 6,175.0 | 3,639.9 | 1.70× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,962.5 | 2,333.3 | 1.70× faster |
| arctan2 | 3 elements | 263.6 | 155.1 | 1.70× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 262,993.0 | 154,694.2 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,973.8 | 1,747.0 | 1.70× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 316.5 | 185.5 | 1.71× faster |
| Array method: flatten | 3 elements | 182.2 | 106.8 | 1.71× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,379.5 | 2,566.5 | 1.71× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,390.5 | 2,569.5 | 1.71× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 316,960.0 | 185,480.2 | 1.71× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,945.6 | 1,722.8 | 1.71× faster |
| log1p | 3 elements | 244.5 | 142.7 | 1.71× faster |
| arctan | 3 elements | 241.3 | 140.7 | 1.71× faster |
| in-place multiply | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 144,633.3 | 84,333.3 | 1.72× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,297,920.2 | 756,720.0 | 1.72× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,052.3 | 1,779.5 | 1.72× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,414,279.8 | 824,239.8 | 1.72× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,982.5 | 1,733.3 | 1.72× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 202,587.8 | 117,333.8 | 1.73× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 605.0 | 350.0 | 1.73× faster |
| Array method: flatten | 1,024 elements | 335.9 | 194.3 | 1.73× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 348.0 | 201.3 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 264,777.8 | 153,092.8 | 1.73× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 468,499.8 | 270,719.8 | 1.73× faster |
| expm1 | 3 elements | 244.7 | 141.3 | 1.73× faster |
| integer operator.power | 3 elements, int64 | 261.3 | 150.7 | 1.73× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,588.5 | 8,986.5 | 1.73× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 957,180.2 | 551,680.0 | 1.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 690.2 | 397.7 | 1.74× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 202,036.8 | 116,362.8 | 1.74× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,183.3 | 1,833.3 | 1.74× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,470.2 | 1,421.1 | 1.74× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 312.2 | 179.5 | 1.74× faster |
| sin | 3 elements | 220.2 | 126.6 | 1.74× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,605.3 | 1,496.5 | 1.74× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 483,008.6 | 277,381.5 | 1.74× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,012.5 | 2,304.2 | 1.74× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 28,012.5 | 16,075.0 | 1.74× faster |
| divide | 1,024 elements | 473.6 | 271.7 | 1.74× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,036.5 | 1,166.8 | 1.75× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,750.0 | 2,720.8 | 1.75× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,779.2 | 2,737.5 | 1.75× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,604.5 | 2,636.0 | 1.75× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 203,852.7 | 116,629.7 | 1.75× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 328.8 | 188.0 | 1.75× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,353.0 | 4,196.5 | 1.75× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,766.7 | 22,100.0 | 1.75× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,400.0 | 1,937.5 | 1.75× faster |
| integer multiply | 1,024 elements, int64 | 621.8 | 354.3 | 1.76× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 270,880.0 | 154,320.0 | 1.76× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,626.0 | 2,635.0 | 1.76× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 38,800.0 | 22,100.0 | 1.76× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,404.2 | 1,937.5 | 1.76× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 143,000.0 | 81,367.0 | 1.76× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,412.5 | 1,941.7 | 1.76× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 41,191.5 | 23,436.0 | 1.76× faster |
| log | 3 elements | 241.3 | 137.3 | 1.76× faster |
| tan | 3 elements | 229.5 | 130.5 | 1.76× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 732,860.2 | 416,440.0 | 1.76× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 269,948.5 | 153,385.8 | 1.76× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 813,959.8 | 462,399.8 | 1.76× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 201,123.0 | 114,250.2 | 1.76× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,406,240.0 | 798,600.0 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,794.5 | 4,984.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,000.0 | 19,833.3 | 1.76× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 36,366.7 | 20,566.7 | 1.77× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 380.7 | 215.3 | 1.77× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,896.5 | 1,071.9 | 1.77× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 370.0 | 209.0 | 1.77× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 28,512.5 | 16,087.5 | 1.77× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 36,300.0 | 20,466.7 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,608.2 | 906.6 | 1.77× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,119.5 | 1,194.5 | 1.77× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,672,400.4 | 1,505,980.2 | 1.77× faster |
| exp | 3 elements | 245.0 | 138.0 | 1.78× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 6,066.7 | 3,416.7 | 1.78× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 360.7 | 203.0 | 1.78× faster |
| arccos | 3 elements | 232.8 | 131.0 | 1.78× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 316,140.0 | 177,840.0 | 1.78× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,400.0 | 1,350.0 | 1.78× faster |
| in-place left shift | 3 elements | 800.0 | 450.0 | 1.78× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 358.2 | 201.5 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,584.4 | 890.6 | 1.78× faster |
| Column-major output: square | 16 × 8, float64, transposed | 344.3 | 193.5 | 1.78× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,203.5 | 1,237.5 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 719.5 | 403.9 | 1.78× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,086.0 | 2,854.4 | 1.78× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,011.0 | 4,495.0 | 1.78× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,400.8 | 4,149.5 | 1.78× faster |
| Array method: copy | 1,024 elements | 345.1 | 193.4 | 1.78× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 46,336.5 | 25,927.0 | 1.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 669.1 | 374.2 | 1.79× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,731.0 | 1,527.0 | 1.79× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 367.3 | 205.3 | 1.79× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,550.0 | 1,425.0 | 1.79× faster |
| log2 | 3 elements | 256.0 | 143.0 | 1.79× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 369.0 | 206.0 | 1.79× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 37,266.7 | 20,800.0 | 1.79× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,705,840.2 | 1,509,900.2 | 1.79× faster |
| cos | 3 elements | 220.5 | 122.9 | 1.79× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,233.3 | 22,966.7 | 1.80× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 385.3 | 214.5 | 1.80× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,378.9 | 2,994.7 | 1.80× faster |
| Column-major output: add | 16 × 8, float64, transposed | 355.3 | 197.8 | 1.80× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,683.3 | 2,604.2 | 1.80× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 369.3 | 205.2 | 1.80× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,375.0 | 2,987.5 | 1.80× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,390.0 | 2,995.0 | 1.80× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 348.5 | 193.5 | 1.80× faster |
| radians | 3 elements | 215.7 | 119.7 | 1.80× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,708.3 | 2,612.5 | 1.80× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,241.7 | 1,243.7 | 1.80× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 830,500.0 | 460,660.0 | 1.80× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 2,554.2 | 1,416.7 | 1.80× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,857.4 | 4,911.6 | 1.80× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,766.1 | 1,533.3 | 1.80× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 271,480.0 | 150,340.0 | 1.81× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,249.7 | 1,245.5 | 1.81× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,441.7 | 1,904.2 | 1.81× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,407,560.2 | 778,740.2 | 1.81× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,205.3 | 1,219.3 | 1.81× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 346.5 | 191.3 | 1.81× faster |
| Array method: astype | 3 elements | 220.3 | 121.6 | 1.81× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 359.2 | 198.2 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 993.4 | 547.7 | 1.81× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 362.0 | 199.5 | 1.81× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 355.7 | 196.0 | 1.82× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,296,200.2 | 713,900.0 | 1.82× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,450.0 | 1,900.0 | 1.82× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 347.8 | 191.5 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,067.7 | 1,687.7 | 1.82× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,241.7 | 1,783.3 | 1.82× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,548.8 | 1,952.3 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,916.9 | 1,604.6 | 1.82× faster |
| Column-major output: less | 15 × 9, float64, transposed | 372.8 | 205.0 | 1.82× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 362.0 | 198.8 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 988.3 | 542.2 | 1.82× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,834.0 | 2,103.0 | 1.82× faster |
| true divide | 1,024 elements | 471.2 | 258.3 | 1.82× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 372.8 | 204.2 | 1.82× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,504.3 | 4,111.0 | 1.83× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 348.8 | 191.0 | 1.83× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,039.0 | 1,116.2 | 1.83× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,450.0 | 1,887.5 | 1.83× faster |
| deg2rad | 3 elements | 217.4 | 118.9 | 1.83× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 41,491.5 | 22,686.5 | 1.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 46,624.0 | 25,492.0 | 1.83× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 44,033.3 | 24,066.7 | 1.83× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 274,665.3 | 149,867.3 | 1.83× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 900.0 | 1.83× faster |
| in-place true divide | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 330.0 | 180.0 | 1.83× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,350.0 | 1,281.3 | 1.83× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,118.2 | 1,154.5 | 1.83× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 380.3 | 207.3 | 1.83× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 201,929.3 | 110,001.5 | 1.84× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 76,500.3 | 41,666.7 | 1.84× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 271,100.0 | 147,639.8 | 1.84× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 376.0 | 204.7 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 523.7 | 285.0 | 1.84× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 363.5 | 197.7 | 1.84× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 354.2 | 192.5 | 1.84× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,258.0 | 3,941.3 | 1.84× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,033.4 | 3,275.9 | 1.84× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.0 | 196.5 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,061.5 | 1,661.5 | 1.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 729.3 | 395.7 | 1.84× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 40,800.0 | 22,133.3 | 1.84× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 28,112.5 | 15,250.0 | 1.84× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 579.3 | 314.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,075.4 | 1,664.6 | 1.85× faster |
| rad2deg | 3 elements | 216.0 | 116.9 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 345.8 | 187.0 | 1.85× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,435.1 | 2,936.8 | 1.85× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 348.0 | 188.0 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 202,095.0 | 109,164.3 | 1.85× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,084.3 | 2,204.0 | 1.85× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 76,666.7 | 41,367.0 | 1.85× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,208.3 | 3,888.0 | 1.85× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 340.2 | 183.5 | 1.85× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,387.5 | 1,287.5 | 1.85× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,740,800.2 | 938,180.2 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 720.7 | 387.9 | 1.86× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,256.1 | 1,214.0 | 1.86× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 350.0 | 188.2 | 1.86× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,216.5 | 11,410.5 | 1.86× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,135.3 | 2,223.3 | 1.86× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 23,085.0 | 12,408.0 | 1.86× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 395.0 | 212.0 | 1.86× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 478,860.0 | 256,960.0 | 1.86× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,489.5 | 1,871.7 | 1.86× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,171.0 | 2,236.5 | 1.86× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,754,600.2 | 940,780.2 | 1.87× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,245.8 | 1,204.2 | 1.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,889.0 | 12,269.5 | 1.87× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,275.4 | 1,219.3 | 1.87× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,341.7 | 1,254.2 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,136.9 | 1,680.0 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 330.0 | 176.5 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 490.4 | 262.3 | 1.87× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 345.5 | 184.7 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,136.9 | 1,676.9 | 1.87× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 362.0 | 193.5 | 1.87× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 274,480.0 | 146,640.0 | 1.87× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 481,955.1 | 257,468.3 | 1.87× faster |
| degrees | 3 elements | 218.1 | 116.5 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,747.6 | 3,068.1 | 1.87× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 421,620.2 | 225,000.0 | 1.87× faster |
| sqrt out **Below 2.0×** | 8 elements | 300.0 | 160.0 | 1.88× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 28,020.5 | 14,938.0 | 1.88× faster |
| Column-major output: less | 16 × 8, float64, transposed | 378.5 | 201.7 | 1.88× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,193.5 | 1,168.8 | 1.88× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 2,541.7 | 1,354.2 | 1.88× faster |
| concatenate | 1,024 elements | 789.8 | 420.8 | 1.88× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,624.6 | 2,996.5 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 315.5 | 168.0 | 1.88× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 499.3 | 265.7 | 1.88× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 396.5 | 210.8 | 1.88× faster |
| Arguments: empty like shape | 8 × 3, float64 | 310.5 | 165.0 | 1.88× faster |
| concatenate | 3 elements | 414.5 | 220.2 | 1.88× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 252,420.0 | 134,120.0 | 1.88× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,343.0 | 11,340.0 | 1.88× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,955.4 | 1,038.5 | 1.88× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 29,587.5 | 15,712.5 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 318.7 | 169.0 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 360.5 | 191.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,603.1 | 848.4 | 1.89× faster |
| Column-major output: add | 15 × 9, float64, transposed | 398.2 | 210.7 | 1.89× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 38,567.0 | 20,400.0 | 1.89× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,385.4 | 1,260.4 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,695.6 | 3,008.5 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,255.5 | 4,884.8 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 645.7 | 340.6 | 1.90× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 394.5 | 208.0 | 1.90× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 361.5 | 190.5 | 1.90× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 371.0 | 195.3 | 1.90× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,036.8 | 1,071.9 | 1.90× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,354.4 | 2,817.5 | 1.90× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 393.5 | 207.0 | 1.90× faster |
| Arguments: repeat counts | 8 × 3, float64 | 669.3 | 352.0 | 1.90× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,329.2 | 1,225.0 | 1.90× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,289.6 | 1,204.2 | 1.90× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,218.8 | 1,166.7 | 1.90× faster |
| Column-major output: add | 16 × 8, int64, transposed | 392.3 | 206.2 | 1.90× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 419.0 | 220.2 | 1.90× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 28,614.5 | 15,034.0 | 1.90× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,166.7 | 5,866.7 | 1.90× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 358.8 | 188.3 | 1.91× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,751.7 | 3,017.6 | 1.91× faster |
| frombuffer.writable | 3 elements | 189.7 | 99.5 | 1.91× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 365.3 | 191.5 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 190.7 | 100.0 | 1.91× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,210.4 | 1,158.3 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,349.6 | 4,893.7 | 1.91× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,909.0 | 4,655.5 | 1.91× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 400.0 | 209.0 | 1.91× faster |
| Column-major output: square | 15 × 9, float64, transposed | 373.0 | 194.8 | 1.92× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,495.6 | 3,387.0 | 1.92× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 367.7 | 191.8 | 1.92× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,871.1 | 2,018.3 | 1.92× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 401.2 | 209.0 | 1.92× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 809,420.0 | 421,600.0 | 1.92× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 338.7 | 176.2 | 1.92× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,930.0 | 2,043.7 | 1.92× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,133.3 | 10,466.7 | 1.92× faster |
| subtract | 1,024 elements | 451.4 | 234.5 | 1.92× faster |
| bitwise xor | 1,024 elements | 492.1 | 255.6 | 1.93× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 340.5 | 176.7 | 1.93× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 210,364.3 | 109,188.4 | 1.93× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,290.2 | 1,707.5 | 1.93× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,896.0 | 3,575.5 | 1.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,181.5 | 1,649.2 | 1.93× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 2,612.5 | 1,354.2 | 1.93× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,912.3 | 990.8 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 347.5 | 180.0 | 1.93× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,427.7 | 4,877.3 | 1.93× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,480.3 | 1,800.3 | 1.93× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 370.5 | 191.5 | 1.93× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,259.6 | 2,717.5 | 1.94× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 6,066.7 | 3,133.3 | 1.94× faster |
| bitwise and | 1,024 elements | 511.6 | 264.2 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 358.7 | 185.2 | 1.94× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 368.5 | 190.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| integer minimum | 1,024 elements, int64 | 465.9 | 240.3 | 1.94× faster |
| less equal | 1,024 elements | 431.7 | 222.6 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 698.4 | 360.2 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,743.4 | 4,508.2 | 1.94× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,433.7 | 22,900.0 | 1.94× faster |
| integer equal | 1,024 elements, int64 | 406.2 | 209.3 | 1.94× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 44,800.3 | 23,066.7 | 1.94× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,207.0 | 2,165.3 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 856.3 | 440.5 | 1.94× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 415.7 | 213.8 | 1.95× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,563.2 | 2,859.6 | 1.95× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,814.3 | 4,529.2 | 1.95× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 454,840.3 | 233,590.8 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 7,600.0 | 1.95× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 425.5 | 218.5 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 703.1 | 360.9 | 1.95× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,032.3 | 1,043.1 | 1.95× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,066.7 | 5,166.7 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| integer greater | 1,024 elements, int64 | 409.9 | 210.3 | 1.95× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,391.7 | 1,227.1 | 1.95× faster |
| Column-major output: add | 15 × 9, int64, transposed | 405.0 | 207.7 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Column-major output: less | 99 × 331, float64, transposed | 6,461.7 | 3,313.7 | 1.95× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,805.5 | 4,515.2 | 1.95× faster |
| integer less | 1,024 elements, int64 | 410.3 | 210.3 | 1.95× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,439.7 | 1,762.8 | 1.95× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,433.3 | 22,766.7 | 1.95× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,835.4 | 4,522.5 | 1.95× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 8,975.0 | 4,587.5 | 1.96× faster |
| integer maximum | 1,024 elements, int64 | 474.3 | 242.4 | 1.96× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 252,100.2 | 128,740.0 | 1.96× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 436.2 | 222.8 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.7 | 185.0 | 1.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 1,300.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 242.8 | 123.7 | 1.96× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,612.5 | 2,350.0 | 1.96× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,913.0 | 7,597.5 | 1.96× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 370.5 | 188.8 | 1.96× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,785.5 | 6,512.0 | 1.96× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,616.7 | 2,350.0 | 1.96× faster |
| integer operator.multiply | 1,024 elements, int64 | 655.6 | 333.7 | 1.96× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 396.3 | 201.5 | 1.97× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,163.6 | 1,100.0 | 1.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,619.0 | 3,871.4 | 1.97× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,120.7 | 1,077.0 | 1.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 727.7 | 369.5 | 1.97× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,285.4 | 1,160.4 | 1.97× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 419.0 | 212.5 | 1.97× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,030.8 | 1,029.2 | 1.97× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 382.5 | 193.8 | 1.97× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 491.2 | 248.7 | 1.97× faster |
| integer greater equal | 1,024 elements, int64 | 416.9 | 211.1 | 1.97× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 403.5 | 204.3 | 1.98× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,615.7 | 3,348.6 | 1.98× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,200.0 | 5,666.7 | 1.98× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 271,180.0 | 137,140.0 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 540.0 | 272.7 | 1.98× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,933.8 | 2,995.8 | 1.98× faster |
| Arguments: astype dtype | 8 × 3, float64 | 217.0 | 109.5 | 1.98× faster |
| greater | 1,024 elements | 437.4 | 220.7 | 1.98× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 393.5 | 198.5 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 876.2 | 442.0 | 1.98× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,011.5 | 4,545.5 | 1.98× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,091.5 | 3,575.5 | 1.98× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,958.0 | 7,538.5 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 246.0 | 123.9 | 1.99× faster |
| square | 3 elements | 239.2 | 120.5 | 1.99× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,794.5 | 4,428.1 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,746.1 | 4,901.6 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 393.3 | 197.7 | 1.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,542.9 | 3,790.5 | 1.99× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 354.7 | 178.2 | 1.99× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 9,451.8 | 4,748.8 | 1.99× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,968.0 | 4,505.5 | 1.99× faster |
| operator.xor | 1,024 elements | 528.4 | 265.4 | 1.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 714.1 | 358.6 | 1.99× faster |
| bitwise or | 1,024 elements | 509.4 | 255.7 | 1.99× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,314.6 | 1,160.4 | 1.99× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 399.5 | 200.3 | 2.00× faster |
| fmax | 1,024 elements | 484.0 | 242.5 | 2.00× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 245,641.3 | 123,068.8 | 2.00× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,993.7 | 3,002.0 | 2.00× faster |
| sign | 1,024 elements | 713.9 | 357.5 | 2.00× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 358.0 | 179.3 | 2.00× faster |
| in-place subtract | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,732.8 | 866.4 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place add | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place multiply | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 210.0 | 2.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,704.8 | 3,852.4 | 2.00× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,300.0 | 4,650.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 391.3 | 195.7 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 550.0 | 2.00× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,069.2 | 1,533.8 | 2.00× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 358.7 | 179.2 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 760.2 | 379.7 | 2.00× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 244,627.5 | 122,175.3 | 2.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 32,262.5 | 16,100.0 | 2.00× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 152,033.7 | 75,833.3 | 2.00× faster |
| Output reuse: divmod | 8 × 3, float64 | 710.5 | 354.2 | 2.01× faster |
| greater equal | 1,024 elements | 431.9 | 215.3 | 2.01× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,015.4 | 1,004.6 | 2.01× faster |
| isnan | 1,024 elements | 391.7 | 195.3 | 2.01× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,133.3 | 10,033.3 | 2.01× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 365.8 | 182.2 | 2.01× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,476.2 | 3,723.8 | 2.01× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 852.0 | 424.3 | 2.01× faster |
| integer less equal | 1,024 elements, int64 | 433.0 | 215.6 | 2.01× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,836.8 | 2,903.5 | 2.01× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 383.5 | 190.7 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 799.6 | 397.7 | 2.01× faster |
| Output reuse: rint | 512 × 3, float64 | 389.7 | 193.8 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 467.8 | 232.5 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 526.9 | 261.9 | 2.01× faster |
| arange: integer step | 576 elements | 538.3 | 267.5 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 702.7 | 349.2 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,609.5 | 3,781.0 | 2.01× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,600.0 | 5,266.7 | 2.01× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 435.3 | 216.3 | 2.01× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,787.5 | 4,862.5 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 727.0 | 360.9 | 2.01× faster |
| minimum | 1,024 elements | 450.8 | 223.8 | 2.01× faster |
| arange: descending float | 576 elements | 579.8 | 287.8 | 2.01× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 367.8 | 182.5 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 691.4 | 343.0 | 2.02× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 560.9 | 278.1 | 2.02× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,496.0 | 2,229.0 | 2.02× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 32,350.0 | 16,037.5 | 2.02× faster |
| integer maximum | 3 elements, int64 | 242.5 | 120.2 | 2.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,523.8 | 3,728.6 | 2.02× faster |
| isinf | 1,024 elements | 391.5 | 194.0 | 2.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 723.0 | 358.2 | 2.02× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 3,087.5 | 1,529.2 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 798.4 | 395.3 | 2.02× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,768.4 | 1,370.2 | 2.02× faster |
| empty like | 3 elements | 218.8 | 108.2 | 2.02× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 248,560.0 | 122,960.0 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 445.0 | 2.02× faster |
| Output reuse: floor | 512 × 3, float64 | 396.0 | 195.7 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 676.6 | 334.4 | 2.02× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,278.5 | 1,620.0 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 767.2 | 378.9 | 2.02× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 516.5 | 255.0 | 2.03× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,290.8 | 1,624.6 | 2.03× faster |
| Output reuse: negative | 512 × 3, float64 | 397.7 | 196.3 | 2.03× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,400.0 | 4,637.5 | 2.03× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 3,091.7 | 1,525.0 | 2.03× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,554.2 | 2,245.8 | 2.03× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,834.5 | 6,328.5 | 2.03× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,862.5 | 4,862.5 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 671.9 | 331.2 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 481.8 | 237.5 | 2.03× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,757.2 | 3,823.8 | 2.03× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,575.0 | 4,225.0 | 2.03× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 364.0 | 179.2 | 2.03× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,600.0 | 1,772.7 | 2.03× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 564.8 | 278.1 | 2.03× faster |
| Output reuse: subtract | 99 × 331, float64, column-major input and output | 8,820.4 | 4,342.8 | 2.03× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 353.0 | 173.8 | 2.03× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 248,400.0 | 122,240.0 | 2.03× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 512.3 | 252.1 | 2.03× faster |
| arange: fractional step | 576 elements | 581.7 | 286.3 | 2.03× faster |
| signbit | 3 elements | 234.8 | 115.5 | 2.03× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,572.9 | 5,693.7 | 2.03× faster |
| Arguments: full like array fill | 8 × 3, float64 | 593.3 | 291.7 | 2.03× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 417.0 | 205.0 | 2.03× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,907.7 | 1,429.2 | 2.03× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,533.0 | 753.5 | 2.03× faster |
| Output reuse: ceil | 512 × 3, float64 | 397.3 | 195.3 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 471.2 | 231.5 | 2.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,345.1 | 3,116.1 | 2.04× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,500.0 | 2,700.0 | 2.04× faster |
| operator.divmod | 3 elements | 590.3 | 289.8 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,300.0 | 2.04× faster |
| equal | 1,024 elements | 431.3 | 211.7 | 2.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,764.7 | 4,299.2 | 2.04× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,369.5 | 3,613.3 | 2.04× faster |
| hypot | 3 elements | 243.2 | 119.2 | 2.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 674.2 | 330.5 | 2.04× faster |
| integer remainder | 3 elements, int64 | 244.3 | 119.7 | 2.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,218.5 | 1,575.4 | 2.04× faster |
| arange: float stop | 576 elements | 520.5 | 254.7 | 2.04× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,487.6 | 9,537.5 | 2.04× faster |
| Arguments: eye dtype | 512 × 3, int64 | 940.0 | 460.0 | 2.04× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,541.7 | 2,220.8 | 2.05× faster |
| power | 3 elements | 263.1 | 128.7 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,693.0 | 2,782.5 | 2.05× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,418.3 | 1,181.9 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 512.7 | 250.5 | 2.05× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,681.0 | 3,752.4 | 2.05× faster |
| array | 3 elements | 218.0 | 106.5 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 519.0 | 253.5 | 2.05× faster |
| less | 1,024 elements | 454.7 | 222.0 | 2.05× faster |
| integer divmod | 3 elements, int64 | 586.4 | 286.1 | 2.05× faster |
| isinf | 3 elements | 243.0 | 118.5 | 2.05× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 242,893.0 | 118,382.7 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,447.0 | 705.0 | 2.05× faster |
| integer minimum | 3 elements, int64 | 244.8 | 119.2 | 2.05× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 18,962.6 | 9,237.5 | 2.05× faster |
| Arguments: bincount minlength | 8 elements | 358.8 | 174.8 | 2.05× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,013.5 | 980.7 | 2.05× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 15,881.2 | 7,734.7 | 2.05× faster |
| integer mod | 3 elements, int64 | 245.1 | 119.3 | 2.05× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,915.4 | 932.3 | 2.05× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 6,289.4 | 3,061.2 | 2.05× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,675.0 | 9,575.1 | 2.05× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 253,660.0 | 123,440.0 | 2.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,249.6 | 1,094.6 | 2.06× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,133.8 | 1,524.6 | 2.06× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,620.0 | 1,760.0 | 2.06× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,259.1 | 7,903.9 | 2.06× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,512.5 | 4,137.5 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 550.0 | 267.2 | 2.06× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,040.0 | 505.0 | 2.06× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 354.5 | 172.0 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 515.5 | 250.0 | 2.06× faster |
| add | 1,024 elements | 484.2 | 234.8 | 2.06× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 503.8 | 244.3 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 694.5 | 336.7 | 2.06× faster |
| square | 1,024 elements | 428.0 | 207.5 | 2.06× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,862.5 | 2,842.1 | 2.06× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 368.8 | 178.7 | 2.06× faster |
| Arguments: bincount weights | 8 elements | 366.5 | 177.5 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 732.0 | 354.3 | 2.07× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 417.0 | 201.8 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 398.2 | 192.7 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 583.6 | 282.0 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 744.5 | 359.8 | 2.07× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 535.5 | 258.7 | 2.07× faster |
| trunc | 1,024 elements | 436.7 | 211.0 | 2.07× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,628.3 | 786.3 | 2.07× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 371.2 | 179.3 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 514.7 | 248.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| isnan | 3 elements | 246.0 | 118.8 | 2.07× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 246,495.3 | 118,938.5 | 2.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 658.6 | 317.6 | 2.07× faster |
| fmin | 1,024 elements | 500.0 | 241.0 | 2.07× faster |
| Output reuse: isfinite | 512 × 3, float64 | 367.8 | 177.2 | 2.07× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,072.7 | 3,890.9 | 2.07× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,467.3 | 707.0 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 526.3 | 253.5 | 2.08× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,721.1 | 1,310.5 | 2.08× faster |
| Array method: astype | 1,024 elements | 502.3 | 241.9 | 2.08× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,418.2 | 1,645.5 | 2.08× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 361.5 | 174.0 | 2.08× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 373.0 | 179.5 | 2.08× faster |
| Array method: max | 1,024 elements | 482.7 | 232.3 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,909.5 | 3,804.8 | 2.08× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,982.8 | 953.5 | 2.08× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 632,183.4 | 304,009.2 | 2.08× faster |
| Output reuse: divide | 512 × 3, float64 | 633.3 | 304.5 | 2.08× faster |
| integer not equal | 1,024 elements, int64 | 459.4 | 220.9 | 2.08× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,642.1 | 789.5 | 2.08× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,790.9 | 3,745.5 | 2.08× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,955.4 | 940.0 | 2.08× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 20,075.0 | 9,650.0 | 2.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,681.8 | 3,690.9 | 2.08× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 338.3 | 162.5 | 2.08× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 361.0 | 173.2 | 2.08× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,690.9 | 3,690.9 | 2.08× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,800.0 | 2,783.3 | 2.08× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 432.5 | 207.5 | 2.08× faster |
| logical and | 3 elements | 255.2 | 122.4 | 2.09× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,133.3 | 1,500.0 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 18,812.6 | 9,000.0 | 2.09× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 428.7 | 205.0 | 2.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,087.5 | 9,125.0 | 2.09× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,655.0 | 2,703.2 | 2.09× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,532.0 | 3,122.2 | 2.09× faster |
| integer operator.less equal | 1,024 elements, int64 | 452.3 | 216.0 | 2.09× faster |
| fmin.different | 1,024 elements | 456.0 | 217.8 | 2.09× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,734.7 | 828.2 | 2.09× faster |
| maximum | 3 elements | 257.1 | 122.7 | 2.09× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,012.3 | 960.0 | 2.10× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 423.5 | 202.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 589.8 | 281.2 | 2.10× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 20,175.1 | 9,612.5 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,111.3 | 1,005.1 | 2.10× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,664.4 | 7,453.6 | 2.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,462.5 | 4,499.2 | 2.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,842.9 | 3,728.6 | 2.10× faster |
| maximum | 1,024 elements | 471.8 | 224.3 | 2.10× faster |
| integer operator.less | 1,024 elements, int64 | 454.0 | 215.8 | 2.10× faster |
| integer operator.greater | 1,024 elements, int64 | 465.4 | 221.1 | 2.10× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 449,040.0 | 213,319.8 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 483.7 | 229.8 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,467.6 | 1,171.9 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 894.0 | 424.5 | 2.11× faster |
| integer negative | 3 elements, int64 | 213.9 | 101.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 681.3 | 323.4 | 2.11× faster |
| isfinite | 3 elements | 261.7 | 124.3 | 2.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,200.0 | 9,112.5 | 2.11× faster |
| not equal | 1,024 elements | 470.3 | 223.2 | 2.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 20,237.5 | 9,600.0 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,017.6 | 957.0 | 2.11× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 6,435.7 | 3,051.5 | 2.11× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,245.0 | 590.0 | 2.11× faster |
| Arguments: transpose axes | 8 × 3, float64 | 387.3 | 183.5 | 2.11× faster |
| minimum | 3 elements | 245.9 | 116.5 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,473.4 | 1,171.9 | 2.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 112,145.3 | 53,124.7 | 2.11× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 7,058.5 | 3,341.0 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,069.9 | 4,293.0 | 2.11× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 6,414.1 | 3,035.8 | 2.11× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,771.4 | 4,148.8 | 2.11× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,456.2 | 3,999.7 | 2.11× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,724.5 | 7,908.2 | 2.11× faster |
| absolute | 1,024 elements | 404.8 | 191.4 | 2.12× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,033.8 | 961.5 | 2.12× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,000.0 | 3,309.1 | 2.12× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 6,033.8 | 2,852.3 | 2.12× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,636.4 | 3,136.4 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,117.2 | 1,000.4 | 2.12× faster |
| integer operator.equal | 1,024 elements, int64 | 456.4 | 215.6 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 687.5 | 324.6 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,225.0 | 9,075.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 685.5 | 323.4 | 2.12× faster |
| negative | 1,024 elements | 411.9 | 194.3 | 2.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,200.0 | 26,033.3 | 2.12× faster |
| multiply | 1,024 elements | 487.3 | 229.8 | 2.12× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,929.2 | 909.2 | 2.12× faster |
| Arguments: tobytes order | 8 × 3, float64 | 254.8 | 120.0 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 485.3 | 228.5 | 2.12× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,733.3 | 26,233.3 | 2.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,925.0 | 4,200.4 | 2.12× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 400.0 | 2.12× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 58,700.0 | 27,600.0 | 2.13× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,600.2 | 7,333.8 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,126.6 | 999.2 | 2.13× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,174.2 | 7,599.2 | 2.13× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 16,070.2 | 7,548.4 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,500.0 | 26,066.7 | 2.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,547.7 | 4,482.4 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 351.2 | 164.8 | 2.13× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,154.0 | 1,010.8 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 716.0 | 335.9 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 486.0 | 228.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,566.7 | 26,066.7 | 2.13× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 970.0 | 455.0 | 2.13× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,158,200.2 | 543,060.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,900.3 | 26,200.0 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 735.5 | 344.5 | 2.13× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,203.1 | 1,496.9 | 2.14× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,209,000.0 | 564,760.0 | 2.14× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,963.1 | 916.9 | 2.14× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 333,622.0 | 155,827.5 | 2.14× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,510.2 | 705.2 | 2.14× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 113,107.0 | 52,784.3 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,689.0 | 3,586.8 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 717.2 | 334.4 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 698.4 | 325.4 | 2.15× faster |
| rint | 3 elements | 245.2 | 114.2 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 731.2 | 340.6 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,033.7 | 26,100.0 | 2.15× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,561,840.2 | 1,192,840.0 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 272.8 | 127.0 | 2.15× faster |
| rint | 1,024 elements | 433.0 | 201.5 | 2.15× faster |
| nanmax | 1,024 elements, finite/NaN | 1,812.3 | 843.0 | 2.15× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 278,080.0 | 129,320.0 | 2.15× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,999.9 | 3,254.5 | 2.15× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 530.0 | 2.15× faster |
| isscalar | 1,024 elements | 533.5 | 248.0 | 2.15× faster |
| pow | 3 elements | 277.1 | 128.8 | 2.15× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,960.0 | 910.8 | 2.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,672.7 | 3,100.0 | 2.15× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 685.7 | 318.5 | 2.15× faster |
| signbit | 1,024 elements | 367.5 | 170.5 | 2.16× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,700.0 | 26,300.0 | 2.16× faster |
| right shift | 1,024 elements | 591.9 | 274.4 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 675.0 | 312.9 | 2.16× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 588.0 | 272.5 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.9 | 101.9 | 2.16× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,489.5 | 690.0 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 9,400.0 | 2.16× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 4,250.5 | 1,968.0 | 2.16× faster |
| fromiter | 3 elements | 461.8 | 213.7 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 359.7 | 166.5 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 356.2 | 164.8 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 9,300.0 | 2.16× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,400.4 | 2,034.0 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,351.6 | 1,086.7 | 2.16× faster |
| integer add | 1,024 elements, int64 | 493.3 | 228.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 678.5 | 313.3 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,351.6 | 4,315.6 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 701.2 | 323.4 | 2.17× faster |
| isfinite | 1,024 elements | 403.3 | 186.0 | 2.17× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,491.8 | 2,993.7 | 2.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,533.3 | 26,067.0 | 2.17× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 48,392.2 | 22,312.5 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,171.1 | 1,000.0 | 2.17× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,040.7 | 939.8 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,523.0 | 1,161.7 | 2.17× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 224,099.8 | 103,100.0 | 2.17× faster |
| isscalar | 3 elements | 543.0 | 249.8 | 2.17× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,776.8 | 4,036.7 | 2.17× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,013.2 | 925.5 | 2.18× faster |
| 3D vector absolute value | pre-existing rows | 216.1 | 99.3 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,475.8 | 1,137.5 | 2.18× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,464.7 | 10,780.8 | 2.18× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,325.6 | 2,905.2 | 2.18× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 9,587.5 | 4,400.0 | 2.18× faster |
| operator.floordiv | 3 elements | 276.1 | 126.6 | 2.18× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 432.7 | 198.5 | 2.18× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 233,060.2 | 106,840.0 | 2.18× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 751.6 | 344.5 | 2.18× faster |
| abs | 1,024 elements | 398.7 | 182.8 | 2.18× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 241.7 | 110.7 | 2.18× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,497.0 | 2,516.0 | 2.18× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,012.4 | 2,751.8 | 2.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 677.7 | 310.2 | 2.19× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,824.6 | 1,291.2 | 2.19× faster |
| Column-major output: square | 99 × 331, float64, transposed | 6,028.8 | 2,754.0 | 2.19× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 40,278.5 | 18,383.0 | 2.19× faster |
| bitwise not | 3 elements | 216.4 | 98.8 | 2.19× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 3,050.0 | 1,391.7 | 2.19× faster |
| empty like | 1,024 elements | 242.8 | 110.7 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,526.2 | 1,152.3 | 2.19× faster |
| Output reuse: add | 1,024 elements, packed float64 | 438.8 | 200.0 | 2.19× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 3,054.2 | 1,391.7 | 2.19× faster |
| Output reuse: less | 512 × 3, float64 | 532.7 | 242.7 | 2.19× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,041.7 | 2,749.4 | 2.20× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 775.5 | 352.7 | 2.20× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,212.0 | 2,370.0 | 2.20× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place add | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,103.1 | 955.1 | 2.20× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 225,140.0 | 102,200.0 | 2.20× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,701.8 | 1,226.3 | 2.20× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,815.1 | 2,637.2 | 2.20× faster |
| column stack | 1,024 elements | 1,846.5 | 836.7 | 2.21× faster |
| floor | 1,024 elements | 398.8 | 180.7 | 2.21× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,138.1 | 966.7 | 2.21× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,733.3 | 26,100.3 | 2.21× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 433,160.0 | 195,720.0 | 2.21× faster |
| Arguments: astype dtype | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,081.0 | 939.3 | 2.22× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,487.5 | 2,025.0 | 2.22× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 432.7 | 195.3 | 2.22× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,718.9 | 3,933.1 | 2.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 39,177.5 | 17,672.5 | 2.22× faster |
| ceil | 1,024 elements | 398.2 | 179.6 | 2.22× faster |
| ndim | 3 elements | 160.3 | 72.2 | 2.22× faster |
| integer operator.greater equal | 1,024 elements, int64 | 461.7 | 208.2 | 2.22× faster |
| ndim | 1,024 elements | 159.8 | 72.0 | 2.22× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 13,209.5 | 5,952.7 | 2.22× faster |
| operator.left shift | 1,024 elements | 563.6 | 253.8 | 2.22× faster |
| Column-major output: add | 99 × 331, int64, transposed | 9,218.9 | 4,150.7 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,120.0 | 1,404.6 | 2.22× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,412.2 | 2,885.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,498.0 | 1,123.8 | 2.22× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,793.2 | 3,955.6 | 2.22× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,483.3 | 2,016.7 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 712.1 | 320.3 | 2.22× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 6,066.9 | 2,728.0 | 2.22× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,587.5 | 2,062.5 | 2.22× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,180.0 | 530.0 | 2.23× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,821.0 | 3,512.5 | 2.23× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 980.0 | 440.0 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 699.6 | 314.1 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 699.6 | 314.1 | 2.23× faster |
| sign | 3 elements | 220.6 | 98.9 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 643.0 | 288.3 | 2.23× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 6,095.8 | 2,732.9 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 712.9 | 319.5 | 2.23× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 468,140.2 | 209,820.0 | 2.23× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,778.1 | 3,933.5 | 2.23× faster |
| size | 1,024 elements | 207.0 | 92.7 | 2.23× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,028.0 | 908.0 | 2.23× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,419.2 | 1,530.8 | 2.23× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,841.5 | 3,510.5 | 2.23× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 306,644.2 | 137,099.5 | 2.24× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,748.3 | 3,911.3 | 2.24× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 6,662.2 | 2,978.3 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 453.5 | 202.7 | 2.24× faster |
| sqrt | 3 elements | 211.0 | 94.2 | 2.24× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 742.2 | 331.3 | 2.24× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 456,647.2 | 203,763.5 | 2.24× faster |
| Output reuse: clip | 512 × 3, float64 | 1,686.8 | 752.5 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| bitwise invert | 3 elements | 233.4 | 104.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,997.3 | 889.8 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 4,700.0 | 2.24× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,230.3 | 1,439.0 | 2.24× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 707.0 | 314.8 | 2.25× faster |
| nanmin | 1,024 elements, finite/NaN | 1,815.5 | 808.3 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,123.4 | 945.3 | 2.25× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,437.5 | 1,975.0 | 2.25× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,537.5 | 2,909.4 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 533.7 | 237.5 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 9,700.0 | 2.25× faster |
| integer operator.not equal | 1,024 elements, int64 | 487.6 | 216.9 | 2.25× faster |
| unravel index | 3 elements | 568.2 | 252.8 | 2.25× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 6,249.2 | 2,779.5 | 2.25× faster |
| Output reuse: equal | 512 × 3, float64 | 533.0 | 237.0 | 2.25× faster |
| size | 3 elements | 207.5 | 92.2 | 2.25× faster |
| in-place floor divide | 3 elements | 899.9 | 400.0 | 2.25× faster |
| in-place true divide | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,120.2 | 942.3 | 2.25× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,711.7 | 1,649.1 | 2.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 221.7 | 98.5 | 2.25× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,145.5 | 3,172.7 | 2.25× faster |
| logical not | 3 elements | 221.4 | 98.3 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 572.5 | 254.0 | 2.25× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 847.5 | 376.0 | 2.25× faster |
| invert | 3 elements | 235.6 | 104.5 | 2.25× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,527.3 | 3,336.4 | 2.26× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,457,620.4 | 1,089,220.2 | 2.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,852.0 | 2,593.5 | 2.26× faster |
| Arguments: eye dtype | 8 × 3, int64 | 823.0 | 364.5 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,009.4 | 889.8 | 2.26× faster |
| Output reuse: greater | 512 × 3, float64 | 536.5 | 237.5 | 2.26× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,000.0 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.4 | 332.0 | 2.26× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,205.0 | 532.7 | 2.26× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,901.5 | 1,724.0 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 362.5 | 160.2 | 2.26× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 246.2 | 108.7 | 2.26× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,959.2 | 865.3 | 2.26× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 292,319.8 | 129,080.0 | 2.26× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,345.8 | 2,801.7 | 2.26× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,784.8 | 3,874.2 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,126.6 | 937.1 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,121.5 | 934.8 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 643.8 | 283.6 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 729.3 | 321.1 | 2.27× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 4,238.2 | 1,865.0 | 2.27× faster |
| Output reuse: less equal | 512 × 3, float64 | 539.3 | 237.0 | 2.28× faster |
| logical or | 3 elements | 243.9 | 107.2 | 2.28× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 9,241.6 | 4,060.5 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 459.8 | 202.0 | 2.28× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,144.2 | 7,093.2 | 2.28× faster |
| integer absolute | 3 elements, int64 | 220.2 | 96.7 | 2.28× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,438.0 | 3,705.6 | 2.28× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 4,298.5 | 1,886.5 | 2.28× faster |
| trunc | 3 elements | 245.0 | 107.5 | 2.28× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,427.3 | 2,818.7 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 564.8 | 247.7 | 2.28× faster |
| Output reuse: isinf | 512 × 3, float64 | 384.0 | 168.2 | 2.28× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,084.5 | 2,665.0 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 261.8 | 114.7 | 2.28× faster |
| Output reuse: isnan | 512 × 3, float64 | 383.8 | 168.0 | 2.28× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 5,770.7 | 2,523.8 | 2.29× faster |
| Output reuse: radians | 8 × 3, float64 | 219.0 | 95.8 | 2.29× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 254.5 | 111.3 | 2.29× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 6,576.8 | 2,874.3 | 2.29× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 304,884.0 | 133,246.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 749.6 | 327.3 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 713.7 | 311.3 | 2.29× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,010.7 | 3,057.5 | 2.29× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,571.5 | 1,557.5 | 2.29× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 258.0 | 112.5 | 2.29× faster |
| atleast 1d | 1,024 elements | 216.3 | 94.2 | 2.29× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,990.0 | 2,610.0 | 2.30× faster |
| positive | 3 elements | 227.9 | 99.3 | 2.30× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,586.5 | 690.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 4,700.0 | 2.30× faster |
| atleast 2d | 3 elements | 389.5 | 169.5 | 2.30× faster |
| negative | 3 elements | 218.0 | 94.8 | 2.30× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,565.5 | 8,943.0 | 2.30× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,527.3 | 3,272.7 | 2.30× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,538.1 | 3,276.2 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,398.4 | 1,042.2 | 2.30× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,671.4 | 3,333.3 | 2.30× faster |
| fabs | 3 elements | 236.5 | 102.7 | 2.30× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,541.7 | 1,970.8 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 631.2 | 273.8 | 2.31× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 504,928.7 | 219,016.7 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 4,900.0 | 2.31× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,516.7 | 1,958.3 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 4,400.0 | 2.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,200.0 | 3,118.2 | 2.31× faster |
| operator.right shift | 1,024 elements | 621.5 | 269.1 | 2.31× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 380,277.7 | 164,391.5 | 2.31× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,521.3 | 3,682.7 | 2.31× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,316.7 | 1,433.3 | 2.31× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,776.2 | 3,357.2 | 2.32× faster |
| atleast 1d | 3 elements | 220.7 | 95.3 | 2.32× faster |
| left shift | 1,024 elements | 561.7 | 242.2 | 2.32× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 20,708.0 | 8,930.0 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,087.5 | 899.6 | 2.32× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,983.3 | 854.2 | 2.32× faster |
| Output reuse: fmin | 512 × 3, float64 | 891.8 | 384.0 | 2.32× faster |
| Output reuse: subtract | 512 × 3, float64 | 570.7 | 245.8 | 2.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 738.7 | 318.0 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 470.4 | 202.5 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 227.2 | 97.8 | 2.32× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,595.9 | 686.6 | 2.32× faster |
| copysign | 1,024 elements | 741.8 | 319.0 | 2.33× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,965.8 | 6,435.7 | 2.33× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,816.2 | 3,788.4 | 2.33× faster |
| Array protocol: unpickle | 3 int64 elements | 2,561.6 | 1,100.4 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,100.0 | 3,050.0 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 687.5 | 295.3 | 2.33× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 887.3 | 381.0 | 2.33× faster |
| Output reuse: multiply | 512 × 3, float64 | 571.7 | 245.5 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 566.0 | 243.0 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,987.7 | 3,428.0 | 2.33× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,852.2 | 3,798.8 | 2.33× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,600.0 | 686.6 | 2.33× faster |
| atleast 2d | 1,024 elements | 396.7 | 170.2 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,185.5 | 937.5 | 2.33× faster |
| reshape | 1,024 elements | 511.2 | 219.2 | 2.33× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,825.2 | 10,212.5 | 2.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 770.0 | 330.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 509.7 | 218.3 | 2.34× faster |
| abs | 3 elements | 228.9 | 98.0 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 690.2 | 295.3 | 2.34× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 613.7 | 262.5 | 2.34× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,969.0 | 2,125.5 | 2.34× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,789.3 | 3,756.7 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 480.0 | 205.1 | 2.34× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 6,687.2 | 2,856.7 | 2.34× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,030.0 | 440.0 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 771.9 | 329.7 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.6 | 249.2 | 2.34× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,226.4 | 2,658.6 | 2.34× faster |
| Arguments: fromiter count | 8 Python integers | 561.0 | 239.5 | 2.34× faster |
| integer abs | 3 elements, int64 | 227.0 | 96.9 | 2.34× faster |
| Array method: min | 1,024 elements | 511.0 | 218.1 | 2.34× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 8,720.5 | 3,721.6 | 2.34× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,507.5 | 2,777.1 | 2.34× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,280.0 | 116,160.0 | 2.34× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,771.1 | 7,580.9 | 2.34× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,130.2 | 908.5 | 2.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 241.8 | 2.35× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,045.0 | 6,834.3 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 735.5 | 313.3 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 719.1 | 306.3 | 2.35× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,985.7 | 3,400.0 | 2.35× faster |
| bitwise not | 1,024 elements | 455.9 | 194.1 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.6 | 248.4 | 2.35× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,766.6 | 3,729.8 | 2.35× faster |
| Output reuse: signbit | 512 × 3, float64 | 345.0 | 146.7 | 2.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,158.2 | 1,343.4 | 2.35× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 279,980.0 | 118,940.0 | 2.35× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,130.0 | 480.0 | 2.35× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 16,008.5 | 6,797.2 | 2.36× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,081.8 | 5,554.5 | 2.36× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,685.6 | 715.5 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 589.1 | 250.0 | 2.36× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,833.5 | 3,748.8 | 2.36× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 800.8 | 339.7 | 2.36× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,763.0 | 3,717.4 | 2.36× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,876.5 | 2,068.5 | 2.36× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,677.3 | 711.3 | 2.36× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,655.0 | 1,550.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,556.6 | 1,084.0 | 2.36× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,729.8 | 733.3 | 2.36× faster |
| 2D vector unary plus | pre-existing rows | 230.9 | 97.9 | 2.36× faster |
| column stack | 3 elements | 1,213.5 | 514.2 | 2.36× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,191.7 | 1,775.0 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 718.0 | 303.9 | 2.36× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,410.0 | 1,020.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 679.3 | 287.5 | 2.36× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,456.9 | 1,461.7 | 2.37× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,208.3 | 1,779.2 | 2.37× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,179.2 | 1,766.7 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 232.0 | 2.37× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,601.0 | 676.3 | 2.37× faster |
| logical xor | 3 elements | 244.0 | 103.1 | 2.37× faster |
| absolute | 3 elements | 221.4 | 93.5 | 2.37× faster |
| Output reuse: floor divide | 8 × 3, float64 | 428.8 | 181.0 | 2.37× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,440.0 | 1,030.0 | 2.37× faster |
| add | 3 elements | 257.3 | 108.6 | 2.37× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,495.0 | 2,740.5 | 2.37× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,170.8 | 1,758.3 | 2.37× faster |
| integer positive | 3 elements, int64 | 223.8 | 94.3 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 584.0 | 246.1 | 2.37× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,644.3 | 692.8 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 542.6 | 228.5 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 231.3 | 2.37× faster |
| Output reuse: concatenate | 8 × 3, float64 | 475.0 | 200.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,104.3 | 885.2 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.2 | 246.1 | 2.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 4,450.0 | 1,871.3 | 2.38× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,036.4 | 5,481.8 | 2.38× faster |
| logical and: int64 / float scalar | 576 elements | 1,123.2 | 472.3 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 740.2 | 310.9 | 2.38× faster |
| logical and | 1,024 elements | 797.7 | 335.1 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 582.8 | 244.5 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 260.5 | 2.38× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 84,800.0 | 35,566.7 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 646.9 | 271.1 | 2.39× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,867.0 | 33,466.7 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 587.5 | 246.1 | 2.39× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 6,513.6 | 2,728.4 | 2.39× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,602.3 | 1,507.0 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 582.8 | 243.8 | 2.39× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,875.4 | 784.2 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 587.1 | 245.3 | 2.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 55,533.3 | 23,200.0 | 2.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 20,025.0 | 8,362.5 | 2.39× faster |
| arange | 3 elements | 313.7 | 131.0 | 2.40× faster |
| unravel index | 1,024 elements | 1,945.0 | 811.8 | 2.40× faster |
| integer operator.negative | 3 elements, int64 | 236.7 | 98.7 | 2.40× faster |
| integer operator.positive | 3 elements, int64 | 234.8 | 98.0 | 2.40× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,589.7 | 662.9 | 2.40× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,001.3 | 417.5 | 2.40× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,666.7 | 33,633.3 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,885.7 | 3,285.7 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| copysign | 3 elements | 262.2 | 109.2 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 594.5 | 247.7 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 748.4 | 311.7 | 2.40× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,066.5 | 2,110.0 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.6 | 229.7 | 2.40× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 9,177.3 | 3,820.3 | 2.40× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,612.4 | 671.1 | 2.40× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 6,323.7 | 2,630.1 | 2.40× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,673.2 | 695.9 | 2.40× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,579.4 | 656.7 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 650.5 | 270.2 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 561.7 | 233.2 | 2.41× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 20,087.5 | 8,337.5 | 2.41× faster |
| 3D vector unary plus | pre-existing rows | 235.5 | 97.8 | 2.41× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,018.2 | 5,400.0 | 2.41× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,455.7 | 2,677.7 | 2.41× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,800.0 | 8,212.5 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 234.0 | 97.0 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,307.8 | 956.3 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 556.3 | 230.5 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,290.2 | 948.4 | 2.41× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,063.6 | 5,409.1 | 2.42× faster |
| searchsorted | 1,024 elements | 9,622.5 | 3,975.0 | 2.42× faster |
| result type | 3 elements | 175.6 | 72.6 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 20,200.1 | 8,337.5 | 2.42× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 85,233.3 | 35,166.7 | 2.42× faster |
| operator.divmod | 1,024 elements | 1,954.1 | 806.0 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 725.8 | 299.2 | 2.43× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,449.2 | 1,422.0 | 2.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,385.0 | 570.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 684.4 | 281.6 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,306.6 | 949.2 | 2.43× faster |
| floor | 3 elements | 220.1 | 90.5 | 2.43× faster |
| bincount | 3 elements | 261.0 | 107.3 | 2.43× faster |
| invert | 1,024 elements | 472.5 | 194.1 | 2.43× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 8,835.4 | 3,629.0 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 445.3 | 182.8 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 465.1 | 190.6 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 637.9 | 261.3 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,311.3 | 946.9 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 641.0 | 262.5 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 566.8 | 232.0 | 2.44× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,757.7 | 3,584.8 | 2.44× faster |
| equal | 3 elements | 245.5 | 100.5 | 2.44× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 536.7 | 219.5 | 2.45× faster |
| divmod | 1,024 elements | 5,244.0 | 2,144.2 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 446.5 | 182.4 | 2.45× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 310,160.0 | 126,660.0 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 20,325.0 | 8,300.0 | 2.45× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,067.5 | 844.0 | 2.45× faster |
| Output reuse: fmax | 512 × 3, float64 | 885.0 | 361.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,518.8 | 1,027.3 | 2.45× faster |
| round.decimals | 3 elements | 1,667.0 | 679.8 | 2.45× faster |
| fmax | 3 elements | 271.0 | 110.5 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 485.4 | 197.8 | 2.45× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,637.1 | 667.0 | 2.45× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,066.7 | 2,471.5 | 2.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 460.0 | 2.46× faster |
| fmin | 3 elements | 270.3 | 110.0 | 2.46× faster |
| Arguments: tobytes order | 512 × 3, float64 | 860.0 | 350.0 | 2.46× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 153,100.0 | 62,266.7 | 2.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,208.3 | 491.3 | 2.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 681.3 | 276.6 | 2.46× faster |
| frombuffer | 3 elements | 227.2 | 92.2 | 2.46× faster |
| around.decimals | 3 elements | 1,542.2 | 626.0 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.7 | 235.2 | 2.47× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,766.7 | 4,366.7 | 2.47× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,095.8 | 850.0 | 2.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,166.7 | 22,366.7 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| integer power | 3 elements, int64 | 244.6 | 99.0 | 2.47× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 630.9 | 255.5 | 2.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,533.3 | 22,467.0 | 2.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 249.2 | 2.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 595.3 | 240.6 | 2.47× faster |
| logical or | 1,024 elements | 797.4 | 322.3 | 2.47× faster |
| copy | 1,024 elements | 484.5 | 195.8 | 2.48× faster |
| Arguments: diag offset | 512 × 3, float64 | 780.0 | 315.0 | 2.48× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,633.3 | 22,466.7 | 2.48× faster |
| frombuffer | 1,024 elements | 226.7 | 91.5 | 2.48× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,165.7 | 4,503.7 | 2.48× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 6,387.7 | 2,571.3 | 2.48× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,733.4 | 22,433.3 | 2.48× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,659.8 | 668.1 | 2.48× faster |
| floor divide | 3 elements | 250.8 | 100.9 | 2.48× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 919.0 | 369.7 | 2.49× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 652.7 | 262.5 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 656.6 | 264.1 | 2.49× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,818.1 | 3,546.1 | 2.49× faster |
| Output reuse: not equal | 512 × 3, float64 | 590.3 | 237.2 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,700.0 | 2.49× faster |
| 3D vector negation | pre-existing rows | 237.2 | 95.3 | 2.49× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,370.0 | 550.0 | 2.49× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,410.3 | 6,186.0 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 225.8 | 2.49× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,800.0 | 4,333.3 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 234.2 | 93.9 | 2.49× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,300.0 | 8,133.3 | 2.50× faster |
| Output reuse: divide | 99 × 331, float64, column-major input and output | 8,469.4 | 3,391.4 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,362.1 | 945.7 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 585.5 | 234.4 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 396.9 | 158.6 | 2.50× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 76,666.7 | 30,633.3 | 2.50× faster |
| integer pow | 3 elements, int64 | 247.7 | 99.0 | 2.50× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,108.7 | 4,435.8 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.2 | 232.8 | 2.51× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,145.8 | 1,654.2 | 2.51× faster |
| arange: fractional step | 10,000 elements | 3,693.3 | 1,472.0 | 2.51× faster |
| diag | 32 elements | 985.0 | 392.5 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 919.9 | 366.4 | 2.51× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,891.7 | 1,550.0 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 246.1 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,500.0 | 2.51× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,130.0 | 450.0 | 2.51× faster |
| arange: descending float | 10,000 elements | 3,721.5 | 1,481.8 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,760.9 | 700.8 | 2.51× faster |
| greater | 3 elements | 250.1 | 99.5 | 2.51× faster |
| bitwise and | 3 elements | 242.7 | 96.6 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 724.7 | 288.3 | 2.51× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,232.7 | 4,463.3 | 2.52× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 520.0 | 206.5 | 2.52× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,500.5 | 2,978.3 | 2.52× faster |
| integer less equal | 3 elements, int64 | 246.4 | 97.8 | 2.52× faster |
| divide | 3 elements | 239.3 | 95.0 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.7 | 259.8 | 2.52× faster |
| Output reuse: minimum | 512 × 3, float64 | 754.2 | 299.2 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,544.1 | 1,009.4 | 2.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,600.0 | 5,395.0 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 657.8 | 260.9 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 693.4 | 275.0 | 2.52× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 38,833.3 | 15,400.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,425.8 | 961.7 | 2.52× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 14,722.7 | 5,835.0 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 418.0 | 165.5 | 2.53× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,095.8 | 1,620.8 | 2.53× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,975.3 | 43,867.5 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,541.8 | 1,004.7 | 2.53× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,652.6 | 3,419.2 | 2.53× faster |
| integer equal | 3 elements, int64 | 240.8 | 95.1 | 2.53× faster |
| Arguments: sort axis | 8 × 3, float64 | 827.5 | 326.8 | 2.53× faster |
| around.decimals | 1,024 elements | 2,207.7 | 871.7 | 2.53× faster |
| subtract | 3 elements | 246.1 | 97.2 | 2.53× faster |
| greater equal | 3 elements | 247.5 | 97.7 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,546.9 | 1,005.5 | 2.53× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,331.5 | 3,683.5 | 2.53× faster |
| result type | 1,024 elements | 175.3 | 69.2 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,392.6 | 943.7 | 2.54× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,055.2 | 810.0 | 2.54× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,300.3 | 8,000.0 | 2.54× faster |
| Arguments: unravel index order | 8 coordinates, F order | 865.5 | 341.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,543.0 | 1,001.2 | 2.54× faster |
| Output reuse: square | 8 × 3, float64 | 205.7 | 81.0 | 2.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,602.5 | 1,024.5 | 2.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 659.0 | 259.4 | 2.54× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,445.0 | 2,930.0 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.7 | 228.1 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 643.4 | 253.1 | 2.54× faster |
| integer not equal | 3 elements, int64 | 243.5 | 95.7 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 600.4 | 235.9 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 641.0 | 251.6 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,450.0 | 4,100.0 | 2.55× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,126.2 | 2,011.3 | 2.55× faster |
| integer greater equal | 3 elements, int64 | 248.0 | 97.3 | 2.55× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 304,780.2 | 119,560.0 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 246.1 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 394.3 | 154.5 | 2.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 760.5 | 298.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 382.8 | 150.0 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.3 | 243.0 | 2.55× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 612.9 | 239.8 | 2.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 204.5 | 80.0 | 2.56× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,852.6 | 1,115.8 | 2.56× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,997,699.6 | 781,359.8 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 581.3 | 227.3 | 2.56× faster |
| mod | 3 elements | 251.1 | 98.2 | 2.56× faster |
| operator.floordiv | 1,024 elements | 1,289.8 | 503.8 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 644.1 | 251.6 | 2.56× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,129.2 | 1,612.5 | 2.56× faster |
| bool | scalar 1,024 | 182.0 | 71.0 | 2.56× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,933.0 | 754.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,827.3 | 712.5 | 2.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,294.5 | 1,284.4 | 2.57× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 8,876.4 | 3,460.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 429.3 | 167.2 | 2.57× faster |
| integer less | 3 elements, int64 | 245.3 | 95.5 | 2.57× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,866.7 | 2,283.3 | 2.57× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 97,133.3 | 37,800.0 | 2.57× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,271.5 | 883.8 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.3 | 216.4 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,800.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 465.7 | 181.1 | 2.57× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 199,382.3 | 77,514.3 | 2.57× faster |
| not equal | 3 elements | 247.0 | 95.9 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 656.2 | 254.7 | 2.58× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 6,568.9 | 2,548.2 | 2.58× faster |
| bitwise or | 3 elements | 248.8 | 96.4 | 2.58× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 11,077.0 | 4,291.2 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 655.5 | 253.9 | 2.58× faster |
| less | 3 elements | 247.1 | 95.7 | 2.58× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,238.1 | 866.7 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.8 | 252.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| less equal | 3 elements | 263.7 | 102.1 | 2.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,085.0 | 420.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| integer add | 3 elements, int64 | 245.0 | 94.8 | 2.58× faster |
| ceil | 3 elements | 228.7 | 88.4 | 2.59× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 224.2 | 2.59× faster |
| bool | scalar 3 | 183.7 | 71.0 | 2.59× faster |
| round.decimals | 1,024 elements | 2,228.0 | 860.8 | 2.59× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 8,743.5 | 3,376.2 | 2.59× faster |
| Array protocol: pickle | 3 int64 elements | 3,936.9 | 1,519.3 | 2.59× faster |
| right shift | 3 elements | 244.0 | 94.1 | 2.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 215.2 | 83.0 | 2.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 689.5 | 265.6 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 655.5 | 252.3 | 2.60× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 99,000.3 | 38,100.0 | 2.60× faster |
| true divide | 3 elements | 248.1 | 95.5 | 2.60× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,103.8 | 809.5 | 2.60× faster |
| 2D vector negation | pre-existing rows | 236.0 | 90.8 | 2.60× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 568.8 | 218.7 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 564.8 | 217.2 | 2.60× faster |
| multiply | 3 elements | 252.0 | 96.9 | 2.60× faster |
| Arguments: interp boundaries | 512 elements | 2,030.0 | 780.0 | 2.60× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,815.0 | 3,000.0 | 2.61× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,846.0 | 708.0 | 2.61× faster |
| arange: integer step float dtype | 10,000 elements | 3,864.8 | 1,481.8 | 2.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 572.7 | 219.5 | 2.61× faster |
| bitwise xor | 3 elements | 241.0 | 92.3 | 2.61× faster |
| bitwise invert | 1,024 elements | 481.6 | 184.4 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,180.0 | 1,600.0 | 2.61× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,998.2 | 1,147.4 | 2.61× faster |
| fmin.different | 3 elements | 251.0 | 96.0 | 2.61× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,826.5 | 1,843.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 648.8 | 247.7 | 2.62× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 70,272.5 | 26,822.5 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.7 | 210.9 | 2.62× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 541.5 | 206.5 | 2.62× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 11,347.2 | 4,324.8 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.5 | 210.9 | 2.62× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 8,859.5 | 3,374.7 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 660.5 | 251.6 | 2.63× faster |
| shape | 1,024 elements | 182.5 | 69.5 | 2.63× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 76,333.3 | 29,066.7 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 677.3 | 257.8 | 2.63× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 107,091.0 | 40,751.7 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 585.2 | 222.7 | 2.63× faster |
| integer divmod | 1,024 elements, int64 | 2,030.9 | 772.7 | 2.63× faster |
| full | 1,024 elements | 770.3 | 293.0 | 2.63× faster |
| integer greater | 3 elements, int64 | 250.8 | 95.4 | 2.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 218.4 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,379.3 | 904.7 | 2.63× faster |
| reshape | 3 elements | 526.0 | 200.0 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,494.9 | 948.4 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.0 | 221.1 | 2.63× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 585.2 | 221.9 | 2.64× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,921.1 | 1,107.0 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.4 | 261.7 | 2.64× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 112,261.5 | 42,489.0 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 652.3 | 246.9 | 2.64× faster |
| shape | 3 elements | 182.5 | 69.0 | 2.64× faster |
| ones | 1,024 elements | 819.3 | 309.6 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 587.5 | 221.9 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,327.0 | 878.5 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 3,850.0 | 2.65× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 201,663.0 | 76,040.8 | 2.65× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,478.8 | 1,311.5 | 2.65× faster |
| left shift | 3 elements | 252.7 | 95.3 | 2.65× faster |
| diag | 3 elements | 760.0 | 286.5 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 692.5 | 261.0 | 2.65× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,778.9 | 1,047.4 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,302.3 | 867.2 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 653.5 | 246.1 | 2.66× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 131,790.7 | 49,600.5 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,505.9 | 943.0 | 2.66× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 201,781.7 | 75,872.4 | 2.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,200.0 | 4,960.0 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 962.9 | 361.7 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,528.1 | 949.6 | 2.66× faster |
| Arguments: array dtype | 512 × 3, int64 | 86,180.0 | 32,365.0 | 2.66× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,625.0 | 610.0 | 2.66× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,166.7 | 2,690.0 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.8 | 246.9 | 2.66× faster |
| Arguments: diag offset | 8 × 3, float64 | 747.8 | 280.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,120.0 | 1,170.0 | 2.67× faster |
| in-place subtract | 3 elements | 800.0 | 300.0 | 2.67× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,866.7 | 2,200.0 | 2.67× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,174.0 | 12,813.0 | 2.67× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,702.0 | 6,255.5 | 2.67× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 131,538.1 | 49,186.3 | 2.67× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,455.7 | 39,417.5 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,293.5 | 857.2 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 688.7 | 257.0 | 2.68× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,051.8 | 765.8 | 2.68× faster |
| Output reuse: sign | 8 × 3, float64 | 217.7 | 81.3 | 2.68× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 203,225.5 | 75,824.0 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,460.5 | 918.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 4,100.0 | 2.68× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 212.5 | 2.69× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,477.0 | 38,870.5 | 2.69× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,338.0 | 11,283.5 | 2.69× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,885.0 | 701.0 | 2.69× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 200,645.2 | 74,611.7 | 2.69× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 304.0 | 113.0 | 2.69× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,866.7 | 13,700.0 | 2.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,530.0 | 940.0 | 2.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,965.0 | 730.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.3 | 98.0 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.9 | 218.0 | 2.70× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 337,379.8 | 125,080.0 | 2.70× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,066.0 | 38,948.0 | 2.70× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.1 | 97.5 | 2.70× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,711.5 | 1,745.5 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,515.5 | 1,671.8 | 2.70× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,243.0 | 1,939.8 | 2.70× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,190.0 | 440.0 | 2.70× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 201,021.5 | 74,308.8 | 2.71× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,964.9 | 726.3 | 2.71× faster |
| remainder | 3 elements | 252.8 | 93.4 | 2.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 651.6 | 240.6 | 2.71× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,374.2 | 1,984.2 | 2.71× faster |
| integer subtract | 3 elements, int64 | 251.5 | 92.8 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 3,800.0 | 2.71× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,373.5 | 38,865.0 | 2.71× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 8,653.5 | 3,191.5 | 2.71× faster |
| diagonal | 32 × 32 | 507.2 | 187.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,560.2 | 943.8 | 2.71× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 924,520.2 | 340,700.0 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 685.9 | 252.7 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 4,200.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| full like | 1,024 elements | 918.0 | 337.8 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 4,300.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 4,300.0 | 2.72× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 498.8 | 183.2 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 689.1 | 253.1 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 679.7 | 249.6 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,472.7 | 907.0 | 2.73× faster |
| integer multiply | 3 elements, int64 | 245.0 | 89.9 | 2.73× faster |
| 2D vector subtraction | pre-existing rows | 266.2 | 97.6 | 2.73× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 422.8 | 155.0 | 2.73× faster |
| diagonal | 1 × 3 | 523.7 | 192.0 | 2.73× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,450.3 | 5,659.5 | 2.73× faster |
| transpose | 16 × 64 | 320.3 | 117.3 | 2.73× faster |
| Output reuse: sum | 512 × 3, float64 | 4,694.0 | 1,718.0 | 2.73× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,746.2 | 99,778.5 | 2.73× faster |
| arange: integer step | 10,000 elements | 3,342.5 | 1,222.5 | 2.73× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,249,020.6 | 1,552,940.2 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 242.6 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,418.0 | 882.0 | 2.74× faster |
| nonzero | 3 elements | 431.2 | 157.3 | 2.74× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,347.0 | 855.5 | 2.74× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 15,466.7 | 5,633.3 | 2.75× faster |
| Array method: max | 3 elements | 368.6 | 134.1 | 2.75× faster |
| Output reuse: invert | 512 × 3, int64 | 501.0 | 182.2 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,864,680.2 | 677,840.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 709.4 | 257.8 | 2.75× faster |
| Array method: all | 1,024 elements | 805.9 | 292.7 | 2.75× faster |
| floor divide | 1,024 elements | 5,098.2 | 1,849.4 | 2.76× faster |
| transpose | 1 × 3 | 322.0 | 116.8 | 2.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.9 | 216.4 | 2.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,229.3 | 445.0 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 662.9 | 239.8 | 2.76× faster |
| vstack | 1,024 elements | 1,755.3 | 634.8 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 221.1 | 2.77× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 430.0 | 2.77× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 696.9 | 251.6 | 2.77× faster |
| Output reuse: ceil | 8 × 3, float64 | 214.0 | 77.3 | 2.77× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,063.2 | 1,105.3 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,405.9 | 868.0 | 2.77× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 947,900.2 | 341,920.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,000.0 | 2.78× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 15,633.3 | 5,633.3 | 2.78× faster |
| Array method: min | 3 elements | 364.9 | 131.4 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,418.0 | 870.3 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,100.0 | 2.78× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,385.0 | 3,014.2 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 668.4 | 240.2 | 2.78× faster |
| Output reuse: negative | 8 × 3, float64 | 208.7 | 75.0 | 2.78× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,029.8 | 1,087.7 | 2.79× faster |
| Output reuse: floor | 8 × 3, float64 | 209.0 | 75.0 | 2.79× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 294,480.0 | 105,660.0 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.8 | 235.9 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,677.7 | 959.8 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 650.8 | 233.2 | 2.79× faster |
| Output reuse: abs | 8 × 3, float64 | 208.7 | 74.7 | 2.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,910.0 | 4,980.0 | 2.79× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,685.2 | 1,318.0 | 2.80× faster |
| Output reuse: rint | 8 × 3, float64 | 202.8 | 72.5 | 2.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 381.6 | 136.3 | 2.80× faster |
| 3D vector addition | pre-existing rows | 265.5 | 94.8 | 2.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,190.0 | 425.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 999.9 | 2.80× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,284.0 | 1,886.0 | 2.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 196,217.5 | 69,938.0 | 2.81× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 218,500.0 | 77,880.0 | 2.81× faster |
| normalize | 1,024 elements | 1,928.0 | 686.5 | 2.81× faster |
| eye | 32 × 32 | 1,095.5 | 390.0 | 2.81× faster |
| arange: float dtype | 576 elements | 517.0 | 184.0 | 2.81× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,674.5 | 595.7 | 2.81× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 31,062.0 | 11,048.5 | 2.81× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,287.5 | 1,525.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.5 | 226.6 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,951.8 | 6,377.3 | 2.81× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 707.2 | 251.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,468.0 | 875.8 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,392.8 | 1,558.5 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,850.0 | 4,200.0 | 2.82× faster |
| Output reuse: positive | 8 × 3, float64 | 211.0 | 74.7 | 2.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,130.0 | 400.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,185.2 | 773.4 | 2.83× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 707.7 | 250.5 | 2.83× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,234.2 | 790.8 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.9 | 234.4 | 2.83× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,948,100.4 | 688,760.0 | 2.83× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 204,026.5 | 72,122.1 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,471.1 | 873.4 | 2.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,668.0 | 27,447.5 | 2.83× faster |
| count nonzero | 3 elements | 231.5 | 81.7 | 2.83× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,079.5 | 734.3 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,484,880.6 | 1,581,540.2 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,551.2 | 899.2 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 712.5 | 251.0 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.5 | 896.1 | 2.84× faster |
| 3D vector subtraction | pre-existing rows | 264.8 | 93.2 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| Output reuse: signbit | 8 × 3, float64 | 204.0 | 71.7 | 2.84× faster |
| outer | 1,024 elements | 6,866.0 | 2,413.3 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.7 | 74.0 | 2.85× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.8 | 74.0 | 2.85× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,095.8 | 1,437.5 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 4,650.0 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 276,964.2 | 97,087.2 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,529.2 | 1,585.5 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,200.0 | 420.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 278.3 | 97.4 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,705.5 | 946.5 | 2.86× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,366.0 | 1,877.0 | 2.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 209.7 | 73.2 | 2.86× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,443.5 | 853.2 | 2.86× faster |
| Output reuse: invert | 8 × 3, int64 | 206.2 | 72.0 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 421.1 | 146.9 | 2.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.0 | 214.8 | 2.87× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,045.5 | 5,592.0 | 2.87× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,102.0 | 5,611.0 | 2.87× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,766.7 | 4,100.0 | 2.87× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,028.0 | 706.5 | 2.87× faster |
| 2D vector addition | pre-existing rows | 264.3 | 91.9 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.8 | 239.8 | 2.88× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,566.7 | 3,666.7 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,829.7 | 981.2 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,616.8 | 907.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,617.6 | 907.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 4,400.0 | 2.89× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,727.3 | 1,290.9 | 2.89× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,081.5 | 1,759.5 | 2.89× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,207.5 | 764.2 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| sort | 3 elements, non-monotonic | 569.5 | 197.0 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 214.8 | 2.89× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 808,860.0 | 279,780.0 | 2.89× faster |
| Arguments: unique equal nan | 512 elements | 7,575.0 | 2,620.0 | 2.89× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,463.0 | 1,197.8 | 2.89× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,033.3 | 3,466.7 | 2.89× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,066.7 | 6,933.3 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,656.2 | 1,608.5 | 2.89× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,097.0 | 2,449.5 | 2.90× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,251.5 | 6,644.3 | 2.90× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,913.0 | 660.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 200,548.5 | 69,114.3 | 2.90× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,202.8 | 759.0 | 2.90× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,098.0 | 1,756.5 | 2.90× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,575.0 | 1,575.0 | 2.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 660.5 | 227.3 | 2.91× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,412.3 | 1,173.8 | 2.91× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,112.3 | 726.3 | 2.91× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,036.0 | 700.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 307,660.0 | 105,660.0 | 2.91× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,166.7 | 3,833.3 | 2.91× faster |
| copy | 3 elements | 313.3 | 107.5 | 2.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,500.0 | 2.91× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,829.8 | 970.2 | 2.92× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,114.0 | 724.6 | 2.92× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,708.0 | 928.0 | 2.92× faster |
| Array method: prod | 3 elements | 459.8 | 157.5 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,318.2 | 1,136.4 | 2.92× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 21,133.3 | 7,233.7 | 2.92× faster |
| Output reuse: copysign | 512 × 3, float64 | 985.7 | 337.2 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 4,550.0 | 2.92× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 650.0 | 2.92× faster |
| squeeze | 1 × 3 | 241.3 | 82.5 | 2.92× faster |
| logical and: int64 / float scalar first | 576 elements | 1,099.2 | 375.8 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,822,939.6 | 622,739.8 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 283.1 | 96.7 | 2.93× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,428.0 | 1,169.8 | 2.93× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,989.5 | 1,019.3 | 2.93× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,320.0 | 450.0 | 2.93× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,387.5 | 472.9 | 2.93× faster |
| frombuffer.offset | 1,024 elements | 413.0 | 140.7 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 284.0 | 96.7 | 2.94× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,072.3 | 1,046.2 | 2.94× faster |
| integer operator.less equal | 3 elements, int64 | 283.7 | 96.6 | 2.94× faster |
| Array method: any | 3 elements | 735.3 | 250.2 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,794.5 | 610.2 | 2.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,950.0 | 4,400.0 | 2.94× faster |
| operator.right shift | 3 elements | 269.8 | 91.6 | 2.94× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,425.8 | 1,163.5 | 2.94× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,402.0 | 1,494.3 | 2.95× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 204,661.7 | 69,428.4 | 2.95× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,628.5 | 1,569.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,228.0 | 1,767.9 | 2.96× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,043.5 | 12,862.0 | 2.96× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,911.0 | 1,321.5 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,234.4 | 754.7 | 2.96× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,232,740.2 | 753,460.0 | 2.96× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,738.0 | 6,657.2 | 2.96× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 690.6 | 232.8 | 2.97× faster |
| flip | 3 elements | 345.7 | 116.5 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,693.4 | 907.4 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 584.4 | 196.9 | 2.97× faster |
| integer pow | 1,024 elements, int64 | 1,514.8 | 510.3 | 2.97× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.1 | 92.0 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 3,950.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 4,100.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,200.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.0 | 4,300.0 | 2.98× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 390.7 | 131.2 | 2.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 694.5 | 233.2 | 2.98× faster |
| frombuffer.offset | 3 elements | 420.5 | 141.0 | 2.98× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 3,600.0 | 2.99× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,719.2 | 6,601.4 | 2.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 4,300.0 | 2.99× faster |
| integer operator.greater | 3 elements, int64 | 289.2 | 96.7 | 2.99× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,820.8 | 608.3 | 2.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,825.0 | 608.3 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,768.7 | 4,920.0 | 3.00× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,247.7 | 415.4 | 3.00× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,127.8 | 375.3 | 3.01× faster |
| intp | scalar 3 | 209.7 | 69.8 | 3.01× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 123,222.5 | 40,953.0 | 3.01× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,412.5 | 1,133.5 | 3.01× faster |
| operator.left shift | 3 elements | 270.7 | 89.8 | 3.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,600.0 | 1,525.0 | 3.02× faster |
| arange | 1,024 elements | 668.8 | 221.6 | 3.02× faster |
| intp | scalar 1,024 | 211.3 | 70.0 | 3.02× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 207,260.0 | 68,560.0 | 3.02× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,545.5 | 1,172.7 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,000.0 | 3.02× faster |
| interp.periodic | 1,024 elements | 25,316.2 | 8,364.2 | 3.03× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,519.8 | 37,171.5 | 3.03× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,480.0 | 3,790.2 | 3.03× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,232.5 | 1,066.5 | 3.03× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,542.1 | 838.6 | 3.03× faster |
| logical xor | 1,024 elements | 866.1 | 285.7 | 3.03× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,500.0 | 1,154.5 | 3.03× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,682.5 | 884.2 | 3.03× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 19,395.2 | 6,393.2 | 3.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,887.1 | 621.9 | 3.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 210.3 | 69.2 | 3.04× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,472.8 | 1,143.7 | 3.04× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,160.3 | 711.0 | 3.04× faster |
| int64 | scalar 3 | 214.3 | 70.5 | 3.04× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,143.7 | 376.2 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| integer operator.less | 3 elements, int64 | 279.1 | 91.7 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,878.9 | 617.2 | 3.04× faster |
| Output reuse: fabs | 8 × 3, float64 | 223.0 | 73.2 | 3.04× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,483.3 | 1,800.0 | 3.05× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,241.7 | 1,391.7 | 3.05× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 206,400.0 | 67,700.0 | 3.05× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,021.5 | 36,377.8 | 3.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 5,600.0 | 3.05× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,241.7 | 1,387.5 | 3.06× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 205,500.0 | 67,220.0 | 3.06× faster |
| fliplr | 1,024 elements | 283.0 | 92.5 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,850.0 | 4,200.0 | 3.06× faster |
| flip | 1,024 elements | 358.0 | 117.0 | 3.06× faster |
| Arguments: bincount weights | 512 elements | 1,010.0 | 330.0 | 3.06× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,598.7 | 4,105.5 | 3.07× faster |
| Arguments: bincount minlength | 512 elements | 860.0 | 280.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,150.0 | 699.9 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,150.0 | 699.9 | 3.07× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.0 | 88.2 | 3.07× faster |
| int64 | scalar 1,024 | 224.5 | 73.0 | 3.08× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 375.2 | 122.0 | 3.08× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 123,347.7 | 40,090.2 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| operator.xor | 3 elements | 280.9 | 91.3 | 3.08× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,243.8 | 1,053.7 | 3.08× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,520.5 | 1,468.2 | 3.08× faster |
| 3D vector component-wise division | pre-existing rows | 272.7 | 88.5 | 3.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 408.2 | 132.5 | 3.08× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 408.7 | 132.5 | 3.08× faster |
| fliplr | 3 elements | 282.5 | 91.5 | 3.09× faster |
| eye | 2 × 2 | 932.3 | 301.8 | 3.09× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,148.2 | 371.2 | 3.09× faster |
| integer operator.multiply | 3 elements, int64 | 270.0 | 87.2 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 851.0 | 274.8 | 3.10× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,354.0 | 16,549.7 | 3.10× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,526.5 | 1,136.3 | 3.10× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,061.0 | 664.0 | 3.10× faster |
| integer operator.add | 3 elements, int64 | 266.6 | 85.7 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,187.7 | 1,024.6 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,000.0 | 2,250.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 207,140.0 | 66,560.0 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,663.7 | 855.9 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,696.1 | 864.8 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 363.3 | 116.5 | 3.12× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,209.0 | 1,670.2 | 3.12× faster |
| integer operator.power | 1,024 elements, int64 | 1,601.2 | 513.3 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,500.0 | 3.12× faster |
| integer power | 1,024 elements, int64 | 1,523.8 | 488.3 | 3.12× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,544.8 | 495.0 | 3.12× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,466.7 | 1,750.0 | 3.12× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 415.0 | 132.7 | 3.13× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,232.0 | 2,312.0 | 3.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 730.0 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,358.9 | 433.8 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,075.8 | 661.7 | 3.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,086.0 | 664.8 | 3.14× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 27,498.0 | 8,758.5 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,023.0 | 961.7 | 3.14× faster |
| Arguments: interp period | 512 elements | 10,280.0 | 3,270.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,800.0 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 710.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,350.0 | 3.15× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,112.5 | 670.8 | 3.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,010.5 | 637.9 | 3.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,335.2 | 422.5 | 3.16× faster |
| random.randint | 1,024 elements | 9,313.8 | 2,946.8 | 3.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 347.8 | 110.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,008.2 | 633.6 | 3.17× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 210,760.0 | 66,460.0 | 3.17× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 27,250.0 | 8,587.5 | 3.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,893.4 | 911.7 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,343.8 | 422.5 | 3.18× faster |
| array equiv | 1,024 elements | 1,400.8 | 440.0 | 3.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 689.1 | 216.4 | 3.18× faster |
| diff | 1,024 elements | 1,625.5 | 509.2 | 3.19× faster |
| positive | 1,024 elements | 618.6 | 193.8 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,350.0 | 2,300.0 | 3.20× faster |
| fromiter | 1,024 elements | 14,203.0 | 4,442.0 | 3.20× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,521.5 | 5,165.0 | 3.20× faster |
| mean: empty rows | 10,000 elements | 7,727.5 | 2,415.3 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 728.9 | 227.7 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,823.0 | 881.2 | 3.20× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,428.8 | 1,070.3 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,870.0 | 2,142.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,800.0 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 720.0 | 3.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.5 | 216.4 | 3.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Array protocol: iter | 3 int64 elements | 478.9 | 149.1 | 3.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 700.0 | 3.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 352.0 | 109.5 | 3.21× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,619.5 | 2,680.3 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,813.7 | 874.2 | 3.22× faster |
| broadcast arrays | 1,024 elements | 979.0 | 304.0 | 3.22× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,097.5 | 651.3 | 3.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,813.7 | 873.4 | 3.22× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,795.0 | 867.5 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,414.8 | 1,059.8 | 3.22× faster |
| count nonzero | 1,024 elements | 539.8 | 167.5 | 3.22× faster |
| logical not | 1,024 elements | 675.9 | 209.5 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,557.5 | 5,441.4 | 3.23× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 123,142.9 | 38,152.6 | 3.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,213.3 | 685.5 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,150.0 | 5,000.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,329.7 | 721.1 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 588.3 | 182.0 | 3.23× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,149.7 | 664.7 | 3.23× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,205.8 | 682.0 | 3.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,098.2 | 648.0 | 3.24× faster |
| Arguments: full dtype | 8 × 3, int64 | 670.5 | 207.0 | 3.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,164.5 | 668.0 | 3.24× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,850.0 | 570.8 | 3.24× faster |
| ix | 1,024 elements | 1,661.2 | 512.1 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,973.4 | 916.4 | 3.24× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 506.2 | 156.0 | 3.25× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 147,013.7 | 45,290.7 | 3.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,623.4 | 808.2 | 3.25× faster |
| trace | 32 × 32 | 772.8 | 238.0 | 3.25× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 213,940.0 | 65,880.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,000.0 | 1,534.7 | 3.26× faster |
| integer operator.subtract | 3 elements, int64 | 279.5 | 85.7 | 3.26× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,048.5 | 3,693.8 | 3.26× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,150.8 | 658.7 | 3.26× faster |
| Arguments: interp boundaries | 8 elements | 1,234.7 | 378.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,050.0 | 3.27× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,126,200.2 | 650,400.0 | 3.27× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,284.2 | 698.5 | 3.27× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,814.0 | 4,528.0 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,865.0 | 570.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,147.4 | 656.1 | 3.27× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,125.2 | 343.2 | 3.28× faster |
| vstack | 3 elements | 1,341.8 | 409.3 | 3.28× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 131,817.4 | 40,187.8 | 3.28× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 149,333.7 | 45,490.7 | 3.28× faster |
| broadcast arrays | 3 elements | 979.3 | 298.3 | 3.28× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 7,000.0 | 2,130.0 | 3.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.2 | 177.3 | 3.29× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,366.7 | 1,631.6 | 3.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.0 | 167.2 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,164.8 | 657.8 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,103.5 | 943.0 | 3.29× faster |
| random.rand | 3 elements | 487.5 | 148.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,625.0 | 493.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,954.3 | 896.1 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,119.1 | 946.1 | 3.30× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,699.5 | 3,548.3 | 3.30× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,603.0 | 486.0 | 3.30× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,016.8 | 611.3 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,919.1 | 581.2 | 3.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.3 | 167.2 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 756.2 | 228.9 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 169.5 | 3.30× faster |
| Arguments: take clip | 512 × 3, float64 | 2,050.0 | 620.0 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,133.6 | 947.7 | 3.31× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,675.0 | 7,762.5 | 3.31× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,093.0 | 632.5 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,960.9 | 894.5 | 3.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,350.0 | 2,220.0 | 3.31× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,862.5 | 562.5 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,998.4 | 905.5 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,998.8 | 905.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,073.4 | 927.7 | 3.31× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 121,914.0 | 36,795.0 | 3.31× faster |
| integer remainder | 1,024 elements, int64 | 1,650.4 | 497.9 | 3.31× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 26,975.0 | 8,137.5 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,202.0 | 362.5 | 3.32× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 26,875.0 | 8,100.0 | 3.32× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,230.5 | 671.8 | 3.32× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,200.0 | 8,187.5 | 3.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,997.3 | 600.8 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,650.0 | 2,000.0 | 3.33× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,388.7 | 718.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 518.4 | 155.7 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,559.8 | 768.7 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 4,800.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,056.5 | 81,615.2 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 524.0 | 157.0 | 3.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,810.9 | 841.8 | 3.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,025.0 | 8,087.5 | 3.34× faster |
| Arguments: take clip | 8 × 3, float64 | 763.7 | 228.5 | 3.34× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,187.7 | 654.4 | 3.34× faster |
| integer mod | 1,024 elements, int64 | 1,711.8 | 511.9 | 3.34× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 275,428.0 | 82,316.7 | 3.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,600.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,233.3 | 666.7 | 3.35× faster |
| random.rand | 1,024 elements | 3,999.8 | 1,192.2 | 3.35× faster |
| ix | 3 elements | 1,664.0 | 495.7 | 3.36× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 47,000.0 | 14,000.0 | 3.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,700.0 | 3.36× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,762.8 | 1,118.5 | 3.36× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,300.0 | 8,112.5 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 25,800.0 | 7,650.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,106.0 | 624.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,482.5 | 1,326.5 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,216.8 | 951.6 | 3.38× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,642.1 | 780.7 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 2,675.0 | 790.0 | 3.39× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 127,943,042.8 | 37,772,247.2 | 3.39× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 26,187.5 | 7,725.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 503.9 | 148.6 | 3.39× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,642.1 | 778.9 | 3.39× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 402,660.0 | 118,640.0 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,382.0 | 701.6 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,345.5 | 4,218.2 | 3.40× faster |
| Output reuse: add | 8 × 3, float64 | 345.3 | 101.5 | 3.40× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,769.5 | 2,284.0 | 3.40× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,762.5 | 1,987.0 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 570.0 | 3.40× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,080.2 | 317.3 | 3.41× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 132,053.9 | 38,777.6 | 3.41× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,570.3 | 1,340.8 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| flatnonzero | 3 elements | 742.0 | 217.3 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| random.uniform | 1,024 elements | 4,994.0 | 1,460.2 | 3.42× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,758.5 | 514.0 | 3.42× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,671.0 | 488.2 | 3.42× faster |
| trace | 1 × 3 | 769.5 | 224.7 | 3.42× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 26,762.5 | 7,812.5 | 3.43× faster |
| Array method: sum | 1,024 elements | 537.0 | 156.7 | 3.43× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 929.7 | 271.3 | 3.43× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,286.5 | 375.0 | 3.43× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,060.0 | 600.0 | 3.43× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 627.7 | 182.8 | 3.43× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 682.5 | 198.8 | 3.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,985.0 | 3,195.2 | 3.44× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,441.7 | 418.7 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,134.0 | 619.5 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.5 | 148.7 | 3.45× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,836.5 | 1,402.3 | 3.45× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,814.5 | 1,395.3 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.8 | 144.8 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 886.5 | 256.5 | 3.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 4,600.0 | 3.46× faster |
| array equiv | 3 elements | 1,113.5 | 322.0 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 293,017.2 | 84,632.2 | 3.46× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 987.7 | 285.2 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 275,669.7 | 79,593.7 | 3.46× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 518.0 | 149.5 | 3.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,950.0 | 4,600.0 | 3.47× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 15,072.7 | 4,345.5 | 3.47× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 660.0 | 3.47× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,078.0 | 80,104.7 | 3.47× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,569.0 | 3,618.7 | 3.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,939.0 | 558.0 | 3.47× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,441,780.6 | 1,277,720.2 | 3.48× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 550.2 | 158.0 | 3.48× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 296,492.2 | 85,060.0 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,102.5 | 2,037.5 | 3.49× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,036.0 | 584.0 | 3.49× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,362.5 | 1,250.0 | 3.49× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,320.2 | 664.7 | 3.49× faster |
| matmul | 3 elements | 491.5 | 140.8 | 3.49× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.4 | 157.0 | 3.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.0 | 167.2 | 3.49× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 766.8 | 219.5 | 3.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 157.8 | 3.50× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 69,144.5 | 19,782.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 688.3 | 196.9 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,704.7 | 773.4 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,550.0 | 1,300.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 158.6 | 3.50× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,058.0 | 587.0 | 3.51× faster |
| array equal | 1,024 elements | 1,290.0 | 367.5 | 3.51× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,626.0 | 463.0 | 3.51× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,775.0 | 790.0 | 3.51× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,252.6 | 1,494.7 | 3.51× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,745.0 | 496.0 | 3.52× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,821.0 | 517.0 | 3.52× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 530.5 | 150.6 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,407.8 | 683.2 | 3.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 159.4 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,080.0 | 590.0 | 3.53× faster |
| isclose | 128 × 128, strided float64, broadcast column | 49,644.7 | 14,078.0 | 3.53× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,321.1 | 1,508.8 | 3.53× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 603.5 | 171.1 | 3.53× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,052.6 | 1,431.6 | 3.53× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 493.2 | 139.7 | 3.53× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,130.0 | 320.0 | 3.53× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,315,220.2 | 372,340.0 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,041.0 | 577.3 | 3.54× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,920.0 | 543.0 | 3.54× faster |
| mod | 1,024 elements | 5,140.8 | 1,453.5 | 3.54× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,418.0 | 683.6 | 3.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 650.0 | 3.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,703.1 | 481.3 | 3.54× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,314,820.0 | 371,500.0 | 3.54× faster |
| Output reuse: divide | 8 × 3, float64 | 332.8 | 94.0 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 526.0 | 148.5 | 3.54× faster |
| Arguments: full like dtype | 8 × 3, int64 | 835.8 | 236.0 | 3.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 707.0 | 199.6 | 3.54× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,242.7 | 3,737.3 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 7,344.0 | 2,069.5 | 3.55× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,294.8 | 646.2 | 3.55× faster |
| Arguments: ones dtype | 8 × 3, int64 | 650.0 | 183.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,466.5 | 9,973.0 | 3.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 778.0 | 218.8 | 3.56× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,989.0 | 559.0 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 619.9 | 174.2 | 3.56× faster |
| arange: float stop | 10,000 elements | 3,690.8 | 1,037.0 | 3.56× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,933.0 | 543.0 | 3.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,734.0 | 486.8 | 3.56× faster |
| Output reuse: logical not | 512 × 3, float64 | 874.5 | 245.5 | 3.56× faster |
| allclose | 128 × 128, strided float64, broadcast column | 50,885.0 | 14,275.5 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 529.2 | 148.5 | 3.56× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,082.3 | 583.8 | 3.57× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,822.5 | 1,071.5 | 3.57× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 7,251.5 | 2,032.5 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 715.2 | 200.4 | 3.57× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,530.5 | 708.3 | 3.57× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,837.0 | 514.0 | 3.57× faster |
| vecdot | 3 elements | 446.7 | 125.0 | 3.57× faster |
| remainder | 1,024 elements | 4,954.8 | 1,385.8 | 3.58× faster |
| Array method: prod | 1,024 elements | 1,714.5 | 479.5 | 3.58× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,713.0 | 479.0 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 603.5 | 168.7 | 3.58× faster |
| squared distance | 1,024 elements | 1,382.9 | 386.3 | 3.58× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,654.0 | 462.0 | 3.58× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,713.0 | 478.0 | 3.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.9 | 144.7 | 3.59× faster |
| diff | 3 elements | 1,390.7 | 387.8 | 3.59× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,851.0 | 516.0 | 3.59× faster |
| identity | 32 × 32 | 1,485.2 | 414.0 | 3.59× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,855.0 | 1,073.5 | 3.59× faster |
| ones like | 1,024 elements | 1,065.0 | 296.5 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 614.8 | 171.1 | 3.59× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 11,361.5 | 3,161.3 | 3.59× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,406.5 | 1,504.0 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 660.2 | 183.6 | 3.60× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.2 | 114.8 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,263.0 | 906.0 | 3.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,949.2 | 818.0 | 3.61× faster |
| integer operator.matmul | 3 elements, int64 | 456.2 | 126.5 | 3.61× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 8,714.5 | 2,415.5 | 3.61× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,849.0 | 512.5 | 3.61× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,393.5 | 940.5 | 3.61× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,308.3 | 916.7 | 3.61× faster |
| ravel multi index | 3 elements | 668.0 | 185.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| where | 1,024 elements | 1,087.2 | 301.1 | 3.61× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,937.5 | 1,643.8 | 3.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,516.4 | 1,249.6 | 3.61× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 147,900.0 | 40,920.0 | 3.61× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 115,735.7 | 32,005.8 | 3.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,170.0 | 600.0 | 3.62× faster |
| take | 1,024 elements | 1,490.2 | 411.0 | 3.63× faster |
| Output reuse: positive | 512 × 3, float64 | 754.2 | 208.0 | 3.63× faster |
| 2D vector addition | indexed row, tuple as right operand | 529.6 | 146.0 | 3.63× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,116.7 | 858.3 | 3.63× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 869,899.8 | 239,360.0 | 3.63× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 130,075.5 | 35,782.5 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,720.8 | 473.0 | 3.64× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,114.3 | 581.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,962.5 | 813.7 | 3.64× faster |
| argmax | 1,024 elements | 1,077.3 | 295.7 | 3.64× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,115.5 | 306.2 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 634.8 | 174.2 | 3.64× faster |
| integer true divide | 3 elements, int64 | 527.3 | 144.6 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 622.7 | 170.7 | 3.65× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.7 | 147.2 | 3.65× faster |
| 2D vector addition | existing row, tuple as right operand | 423.5 | 115.9 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,169.1 | 593.7 | 3.65× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 918.8 | 251.3 | 3.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,697.7 | 464.1 | 3.66× faster |
| divmod | 3 elements | 598.0 | 163.4 | 3.66× faster |
| Output reuse: minimum | 8 × 3, float64 | 343.2 | 93.7 | 3.66× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,223.1 | 333.8 | 3.66× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 936.5 | 255.5 | 3.67× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 42,093.5 | 11,481.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,705.0 | 1,282.7 | 3.67× faster |
| Array method: any | 1,024 elements | 922.3 | 251.3 | 3.67× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.8 | 149.9 | 3.67× faster |
| squared length | 128 values, packed bool | 205.7 | 56.0 | 3.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.3 | 117.6 | 3.68× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,249.1 | 1,428.1 | 3.68× faster |
| integer divide | 3 elements, int64 | 525.0 | 142.7 | 3.68× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,553.5 | 693.3 | 3.68× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,527.7 | 414.7 | 3.68× faster |
| Output reuse: mean | 512 × 3, float64 | 6,374.5 | 1,730.5 | 3.68× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,280.7 | 1,433.3 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 551.8 | 149.7 | 3.69× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,633.3 | 2,071.4 | 3.69× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,875.8 | 1,321.8 | 3.69× faster |
| stack | 1,024 elements | 1,859.4 | 503.8 | 3.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 704.0 | 190.7 | 3.69× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 650.0 | 3.69× faster |
| Output reuse: maximum | 8 × 3, float64 | 343.0 | 92.7 | 3.70× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 42,664.5 | 11,533.5 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,588.7 | 1,240.0 | 3.70× faster |
| Output reuse: left shift | 512 × 3, int64 | 713.5 | 192.8 | 3.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,197.2 | 6,256.8 | 3.71× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,408.0 | 30,504.7 | 3.72× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 129,957.7 | 34,945.7 | 3.72× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,326.3 | 1,431.6 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.0 | 148.8 | 3.72× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,875.8 | 1,309.5 | 3.72× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,160.0 | 580.0 | 3.72× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 790.2 | 212.0 | 3.73× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,078.9 | 1,361.4 | 3.73× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,584.3 | 1,227.5 | 3.73× faster |
| array equal | 3 elements | 879.2 | 235.3 | 3.74× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,962.5 | 525.0 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 701.2 | 187.5 | 3.74× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,638.0 | 438.0 | 3.74× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 185,172.7 | 49,471.0 | 3.74× faster |
| Output reuse: multiply | 8 × 3, float64 | 346.3 | 92.5 | 3.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,697.3 | 453.1 | 3.75× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,128.1 | 1,368.4 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,363.2 | 1,429.8 | 3.75× faster |
| linalg.norm | 1,024 elements | 1,209.7 | 322.4 | 3.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,961.0 | 1,322.0 | 3.75× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 926.3 | 246.7 | 3.75× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 130,977.0 | 34,881.2 | 3.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,505.5 | 667.2 | 3.76× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,840.4 | 756.1 | 3.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.3 | 119.3 | 3.76× faster |
| count nonzero | 16,384 values, packed bool | 856.5 | 228.0 | 3.76× faster |
| Output reuse: subtract | 8 × 3, float64 | 344.7 | 91.8 | 3.76× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,445.6 | 1,449.1 | 3.76× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,218.5 | 590.3 | 3.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,463.7 | 1,187.5 | 3.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 587.5 | 156.2 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,182.8 | 846.5 | 3.76× faster |
| Arguments: full like shape | 8 × 3, float64 | 807.8 | 214.8 | 3.76× faster |
| 3D vector addition | existing row, tuple as left operand | 465.4 | 123.5 | 3.77× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,001.0 | 5,837.0 | 3.77× faster |
| rollaxis | 16 × 64 | 510.0 | 135.3 | 3.77× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,652.0 | 438.0 | 3.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,996.0 | 1,321.0 | 3.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,016.3 | 2,383.5 | 3.78× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 136,089.5 | 35,974.7 | 3.78× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,907,960.6 | 1,293,660.2 | 3.79× faster |
| identity | 2 × 2 | 1,173.3 | 309.2 | 3.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,635.9 | 694.5 | 3.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,714.1 | 451.6 | 3.80× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 186,179.5 | 49,013.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,250.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 668.0 | 175.8 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as right operand | 421.9 | 110.7 | 3.81× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 14,931.0 | 3,918.5 | 3.81× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,598.8 | 1,206.8 | 3.81× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,538.0 | 1,977.5 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,552.0 | 6,175.3 | 3.81× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,376.7 | 3,766.7 | 3.82× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| squared length | 16,384 values, packed bool | 858.2 | 224.5 | 3.82× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,782.8 | 466.3 | 3.82× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,880.7 | 752.6 | 3.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,045.7 | 534.4 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,218.7 | 578.9 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 14,449.0 | 3,765.6 | 3.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,025.0 | 1,570.0 | 3.84× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 229,900.0 | 59,900.0 | 3.84× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 14,286.0 | 3,721.8 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 428.9 | 111.5 | 3.85× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,067.7 | 277.5 | 3.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,197.3 | 570.3 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,091.8 | 542.2 | 3.86× faster |
| 2D vector addition | existing row, tuple as left operand | 432.2 | 111.8 | 3.87× faster |
| 2D vector subtraction | existing row, tuple as left operand | 440.9 | 114.0 | 3.87× faster |
| Arguments: index range | 512 × 3, float64 | 18,005.0 | 4,655.0 | 3.87× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,383,900.4 | 616,200.0 | 3.87× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 41,186,799.3 | 10,634,333.2 | 3.87× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,817.3 | 3,566.7 | 3.87× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.5 | 211.8 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 930.5 | 240.0 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 417.7 | 107.7 | 3.88× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,901.0 | 490.0 | 3.88× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 858.0 | 221.0 | 3.88× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,563.8 | 1,175.0 | 3.88× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,891.0 | 20,052.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,171.1 | 557.8 | 3.89× faster |
| rollaxis | 1 × 3 | 535.3 | 137.5 | 3.89× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,908.0 | 489.0 | 3.90× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,230.8 | 315.4 | 3.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,198.4 | 563.3 | 3.90× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,824.0 | 10,198.5 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,214.1 | 823.0 | 3.91× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 212,740.0 | 54,340.0 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,167.6 | 553.1 | 3.92× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,907.3 | 1,251.7 | 3.92× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,711.2 | 6,048.3 | 3.92× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 456.7 | 116.5 | 3.92× faster |
| hstack | 1,024 elements | 1,380.1 | 351.9 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| rad2deg | 1,024 elements | 1,202.3 | 305.9 | 3.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,819.1 | 1,985.7 | 3.94× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 23,121.5 | 5,867.5 | 3.94× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,212.5 | 561.3 | 3.94× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,077.2 | 526.7 | 3.94× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,237.0 | 1,074.3 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| integer operator.true divide | 3 elements, int64 | 537.0 | 135.9 | 3.95× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 112,110.5 | 28,360.3 | 3.95× faster |
| Arguments: searchsorted right | 512 elements | 870.0 | 220.0 | 3.95× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,980.0 | 500.0 | 3.96× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,987.3 | 1,259.3 | 3.96× faster |
| matmul | 1,024 elements | 889.5 | 224.5 | 3.96× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,127.7 | 536.7 | 3.96× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,000.0 | 2,520.0 | 3.97× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 111,836.0 | 28,141.1 | 3.97× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,343.7 | 2,853.7 | 3.98× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,510.8 | 1,383.5 | 3.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.9 | 111.2 | 3.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 453.2 | 113.5 | 3.99× faster |
| Output reuse: radians | 512 × 3, float64 | 1,613.5 | 403.7 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 111,088.3 | 27,676.1 | 4.01× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 112,252.3 | 27,955.3 | 4.02× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,425.0 | 354.2 | 4.02× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,819.0 | 452.0 | 4.02× faster |
| count nonzero | 128 values, packed bool | 208.5 | 51.8 | 4.03× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,914.0 | 475.0 | 4.03× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,424.8 | 849.0 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.0 | 110.5 | 4.04× faster |
| where | 3 elements | 541.0 | 133.8 | 4.04× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,965.8 | 1,228.2 | 4.04× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 113,524.3 | 28,055.5 | 4.05× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 114,393.8 | 28,268.0 | 4.05× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,512.0 | 373.0 | 4.05× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,564.0 | 385.0 | 4.06× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,167.7 | 533.5 | 4.06× faster |
| repeat | 1,024 elements | 1,871.2 | 460.3 | 4.07× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,720.7 | 3,364.8 | 4.08× faster |
| Output reuse: amax | 512 × 3, float64 | 8,492.5 | 2,082.2 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 748.8 | 183.6 | 4.08× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,612.0 | 3,091.8 | 4.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| arange: float dtype | 10,000 elements | 3,712.3 | 908.7 | 4.09× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,090.8 | 511.7 | 4.09× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| degrees | 1,024 elements | 1,197.7 | 292.0 | 4.10× faster |
| deg2rad | 1,024 elements | 1,200.9 | 292.7 | 4.10× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,547.5 | 863.8 | 4.11× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,903.0 | 1,193.3 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 744.9 | 181.3 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 768.4 | 186.7 | 4.12× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,303.8 | 802.0 | 4.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,855.0 | 450.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| operator.matmul | 3 elements | 458.0 | 111.0 | 4.13× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,783.0 | 432.0 | 4.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 783.6 | 189.8 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 755.1 | 182.8 | 4.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 1,150.0 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 742.6 | 179.7 | 4.13× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,680.0 | 1,132.0 | 4.13× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,553.0 | 2,066.0 | 4.14× faster |
| 3D vector addition | existing row, tuple as right operand | 461.9 | 111.4 | 4.15× faster |
| full like | 3 elements | 649.8 | 156.5 | 4.15× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,366.5 | 6,584.2 | 4.16× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,034.8 | 14,681.8 | 4.16× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,534.8 | 850.2 | 4.16× faster |
| Array method: sum | 3 elements | 374.4 | 90.0 | 4.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,610.8 | 626.2 | 4.17× faster |
| Output reuse: round | 512 × 3, float64 | 860.8 | 206.2 | 4.17× faster |
| interp.unordered | 3 elements | 595.0 | 142.5 | 4.18× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,689.0 | 404.0 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 465.8 | 111.4 | 4.18× faster |
| integer true divide | 1,024 elements, int64 | 1,267.4 | 303.1 | 4.18× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 19,378.2 | 4,633.5 | 4.18× faster |
| zeros like: dtype=bool | 8 elements | 795.0 | 190.0 | 4.18× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,535.0 | 1,800.0 | 4.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,760.0 | 420.0 | 4.19× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,686.0 | 402.0 | 4.19× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,280.0 | 4.20× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 111,090.0 | 26,464.3 | 4.20× faster |
| squared length | 128 values, stepped bool | 233.0 | 55.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| full | 3 elements | 488.3 | 116.3 | 4.20× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,456.8 | 346.8 | 4.20× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,498.3 | 831.7 | 4.21× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,369.0 | 1,038.5 | 4.21× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,788.0 | 425.0 | 4.21× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 267,320.0 | 63,520.0 | 4.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,421.1 | 575.0 | 4.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,259.4 | 773.4 | 4.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,222.7 | 527.3 | 4.21× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,395.0 | 1,280.0 | 4.21× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,378.0 | 1,038.5 | 4.22× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 268,180.0 | 63,600.0 | 4.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,991.0 | 1,181.7 | 4.22× faster |
| integer divide | 1,024 elements, int64 | 1,344.2 | 318.1 | 4.23× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,872.5 | 1,152.0 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.2 | 43.8 | 4.23× faster |
| broadcast shapes | 1,024 elements | 951.2 | 224.7 | 4.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,938.3 | 1,165.0 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 851.2 | 200.8 | 4.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,512.5 | 592.2 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 459.6 | 108.3 | 4.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,550.0 | 600.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 185.9 | 43.8 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 774.2 | 182.0 | 4.25× faster |
| meshgrid | two 32-element vectors | 7,967.7 | 1,873.0 | 4.25× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,855.0 | 436.0 | 4.25× faster |
| radians | 1,024 elements | 1,255.7 | 294.6 | 4.26× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,646.8 | 1,090.0 | 4.26× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,984.2 | 1,168.7 | 4.26× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 6,116.8 | 1,434.0 | 4.27× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 429,240.0 | 100,620.0 | 4.27× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,892.3 | 1,146.8 | 4.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 898.8 | 210.5 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,552.0 | 831.8 | 4.27× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,877.2 | 673.7 | 4.27× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,317.7 | 776.8 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,901.8 | 678.9 | 4.27× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,417.6 | 565.6 | 4.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,078.9 | 720.3 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 739.1 | 172.7 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 796.1 | 185.9 | 4.28× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,574,239.2 | 834,119.8 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 187.5 | 43.8 | 4.29× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,437.5 | 335.4 | 4.29× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,458.5 | 1,039.0 | 4.29× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,957.0 | 456.0 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 798.0 | 185.9 | 4.29× faster |
| broadcast shapes | 3 elements | 959.5 | 223.5 | 4.29× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,073.2 | 249.5 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 188.3 | 43.8 | 4.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,219.9 | 515.6 | 4.31× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 747.0 | 173.5 | 4.31× faster |
| Output reuse: less | 8 × 3, float64 | 348.8 | 81.0 | 4.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,217.6 | 514.8 | 4.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,133.2 | 262.7 | 4.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 746.9 | 173.0 | 4.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,620.0 | 606.5 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 189.1 | 43.7 | 4.32× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,284.6 | 296.9 | 4.33× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,599.2 | 1,062.2 | 4.33× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,496.5 | 1,038.5 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,200.0 | 4.33× faster |
| interp | 3 elements | 608.0 | 140.3 | 4.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,388.3 | 550.4 | 4.34× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,428.9 | 559.4 | 4.34× faster |
| distance | 1,024 elements | 1,778.0 | 408.9 | 4.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,273.8 | 522.7 | 4.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,034.5 | 5,054.2 | 4.36× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,095.5 | 480.0 | 4.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 346.5 | 79.3 | 4.37× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,898.0 | 434.0 | 4.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 346.8 | 79.3 | 4.38× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,558.0 | 1,041.5 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 770.3 | 175.8 | 4.38× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 280,680.0 | 64,000.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,476.0 | 1,020.3 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,557.0 | 1,038.0 | 4.39× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 761.7 | 173.4 | 4.39× faster |
| Array protocol: iter | 1,024 int64 elements | 22,028.5 | 5,010.6 | 4.40× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,001.0 | 455.0 | 4.40× faster |
| Output reuse: equal | 8 × 3, float64 | 349.8 | 79.5 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 20,075.0 | 4,562.5 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,551.0 | 1,034.0 | 4.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,315.0 | 298.7 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 731.2 | 166.0 | 4.40× faster |
| Output reuse: greater | 8 × 3, float64 | 348.0 | 79.0 | 4.41× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 25,512.5 | 5,787.5 | 4.41× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,040.5 | 1,143.2 | 4.41× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 26,825.0 | 6,075.0 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 795.0 | 180.0 | 4.42× faster |
| indices | 32 × 32 | 2,560.0 | 579.0 | 4.42× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,809.2 | 6,063.2 | 4.42× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,654.8 | 1,052.2 | 4.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 400.0 | 4.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 20,175.0 | 4,550.0 | 4.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,150.0 | 4.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,463.7 | 555.5 | 4.44× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,133.8 | 480.8 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 345.6 | 77.8 | 4.44× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,469.0 | 780.3 | 4.45× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 112,150.0 | 25,180.5 | 4.45× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,355.3 | 752.8 | 4.46× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,050.3 | 459.8 | 4.46× faster |
| around | 1,024 elements | 923.3 | 207.0 | 4.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,250.0 | 5,880.0 | 4.46× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 324.0 | 72.5 | 4.47× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 908,040.2 | 202,500.0 | 4.48× faster |
| vecdot | 1,024 elements | 859.2 | 191.5 | 4.49× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,845.0 | 411.0 | 4.49× faster |
| Output reuse: stack | 8 × 3, float64 | 1,691.2 | 376.5 | 4.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,651.0 | 1,034.3 | 4.50× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,710.3 | 1,047.2 | 4.50× faster |
| array | 1,024 elements | 18,602.0 | 4,132.7 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,812.5 | 2,623.8 | 4.50× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 135,409.2 | 30,075.3 | 4.50× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,505.3 | 777.0 | 4.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,884.8 | 639.5 | 4.51× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,880.0 | 860.0 | 4.51× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,752.0 | 388.0 | 4.52× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,260.0 | 500.0 | 4.52× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,855.0 | 410.0 | 4.52× faster |
| Output reuse: less equal | 8 × 3, float64 | 359.7 | 79.5 | 4.53× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,753.0 | 387.0 | 4.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,696.5 | 1,035.5 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,411.7 | 2,515.6 | 4.54× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,506.3 | 771.8 | 4.54× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,075.0 | 6,390.0 | 4.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,906.6 | 638.7 | 4.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,763.7 | 825.0 | 4.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,276.6 | 718.0 | 4.56× faster |
| stack | 3 elements | 1,385.6 | 302.7 | 4.58× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,294.2 | 719.3 | 4.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,200.0 | 4.58× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,543,859.0 | 990,439.8 | 4.59× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,121.7 | 244.3 | 4.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 397.5 | 86.3 | 4.61× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,201.0 | 1,561.0 | 4.61× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,321.1 | 1,152.6 | 4.62× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 210.0 | 4.62× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,645.5 | 6,418.0 | 4.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,940.0 | 6,690.0 | 4.62× faster |
| all | 1,024 elements | 1,409.8 | 304.3 | 4.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| clip | 1,024 elements | 1,687.5 | 363.8 | 4.64× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,536.0 | 331.0 | 4.64× faster |
| 3D vector dot product | pre-existing rows | 353.7 | 76.2 | 4.64× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,052.6 | 1,087.7 | 4.65× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,375.8 | 726.5 | 4.65× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 370.0 | 4.65× faster |
| hypot | 1,024 elements | 4,252.4 | 914.5 | 4.65× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 398.7 | 85.7 | 4.65× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 27,262.5 | 5,862.5 | 4.65× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 295,759.8 | 63,580.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,740.2 | 2,522.3 | 4.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,031.3 | 866.0 | 4.65× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,679.0 | 6,362.5 | 4.66× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,067.5 | 29,158.5 | 4.67× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 314,040.0 | 67,260.0 | 4.67× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 114,202.7 | 24,432.2 | 4.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 5,104.0 | 1,091.3 | 4.68× faster |
| operator.matmul | 1,024 elements | 918.5 | 196.2 | 4.68× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,635.0 | 990.0 | 4.68× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,541.0 | 756.2 | 4.68× faster |
| unique: return index | 512 elements | 8,670.0 | 1,850.0 | 4.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,678.1 | 783.6 | 4.69× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,000.0 | 426.0 | 4.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,968.8 | 632.0 | 4.70× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,599.3 | 765.5 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,398.4 | 2,635.9 | 4.70× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,908.0 | 405.0 | 4.71× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,715.0 | 364.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,037.1 | 1,066.8 | 4.72× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,922,699.6 | 406,960.0 | 4.72× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 315,220.0 | 66,718.5 | 4.72× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,645.0 | 348.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 220.0 | 4.73× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,721.0 | 364.0 | 4.73× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,488.8 | 737.8 | 4.73× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,695.8 | 23,819.6 | 4.73× faster |
| repeat | 3 elements | 642.7 | 135.8 | 4.73× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,439.7 | 726.0 | 4.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 55,800.0 | 11,766.7 | 4.74× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 48,017.0 | 10,118.7 | 4.75× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,785.3 | 5,850.2 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,756.0 | 790.5 | 4.75× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,961.5 | 23,325.8 | 4.76× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,114.2 | 444.2 | 4.76× faster |
| ptp | 1,024 elements | 1,717.0 | 360.3 | 4.77× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 316,278.3 | 66,344.5 | 4.77× faster |
| argwhere | 1,024 elements | 3,535.8 | 741.4 | 4.77× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,108.0 | 28,512.7 | 4.77× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,235.0 | 1,096.3 | 4.78× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,346.5 | 700.5 | 4.78× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 55,294.2 | 11,573.0 | 4.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,744.1 | 783.6 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,278.9 | 476.6 | 4.78× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 111,926.3 | 23,404.8 | 4.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.7 | 492.2 | 4.78× faster |
| Arguments: index range | 8 × 3, float64 | 1,483.2 | 310.0 | 4.78× faster |
| Arguments: searchsorted right | 8 elements | 758.5 | 158.5 | 4.79× faster |
| round | 1,024 elements | 870.3 | 181.9 | 4.79× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,792.5 | 3,295.5 | 4.79× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,933,219.6 | 403,339.8 | 4.79× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,557.0 | 950.5 | 4.79× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 982,980.2 | 204,800.0 | 4.80× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,418.3 | 23,421.8 | 4.80× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 135,423.0 | 28,154.7 | 4.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 58,000.0 | 12,000.0 | 4.83× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,950.0 | 610.0 | 4.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,305.0 | 5,850.0 | 4.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,619.2 | 334.5 | 4.84× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,557.5 | 941.0 | 4.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,004.7 | 825.8 | 4.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,650.0 | 2,400.0 | 4.85× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 216,018.0 | 44,460.8 | 4.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 802.3 | 4.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,814.0 | 784.5 | 4.86× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 173,133.5 | 35,564.1 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 863.7 | 177.3 | 4.87× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,667.5 | 342.0 | 4.88× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,826.0 | 3,245.5 | 4.88× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,737.0 | 2,817.0 | 4.88× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,300.5 | 676.5 | 4.88× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 198.4 | 40.6 | 4.88× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,980.0 | 610.0 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,233.2 | 1,071.1 | 4.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,290.2 | 1,287.3 | 4.89× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,250.0 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 764.1 | 156.2 | 4.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,139.8 | 846.2 | 4.89× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,764.2 | 360.5 | 4.89× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,507.5 | 308.0 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,303.5 | 469.9 | 4.90× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,500.8 | 1,937.5 | 4.90× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,449.3 | 702.5 | 4.91× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 26,045.5 | 5,303.5 | 4.91× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,682.3 | 342.0 | 4.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,297.0 | 668.8 | 4.93× faster |
| 2D vector dot product | pre-existing rows | 359.9 | 73.0 | 4.93× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,825.0 | 370.0 | 4.93× faster |
| broadcast to | 1,024 elements | 1,710.7 | 346.5 | 4.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,553.3 | 719.5 | 4.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,668.4 | 539.5 | 4.95× faster |
| Output reuse: argmax | 8 × 3, float64 | 688.5 | 139.0 | 4.95× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,478.0 | 701.7 | 4.96× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 470.0 | 4.96× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,649.0 | 734.3 | 4.97× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 314,641.6 | 63,232.5 | 4.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,505.8 | 704.5 | 4.98× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,157.0 | 633.8 | 4.98× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 26,050.0 | 5,225.0 | 4.99× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 349.0 | 70.0 | 4.99× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 8,651.0 | 1,733.0 | 4.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,345.8 | 669.5 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,868.8 | 573.8 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 799.9 | 5.00× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,347.8 | 668.5 | 5.01× faster |
| Output reuse: argmin | 8 × 3, float64 | 700.0 | 139.8 | 5.01× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,635.0 | 724.5 | 5.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 420.0 | 5.02× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.0 | 390.0 | 5.03× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,383.8 | 673.3 | 5.03× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,546.5 | 703.8 | 5.04× faster |
| broadcast to | 3 elements | 1,636.7 | 324.7 | 5.04× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 400.8 | 79.5 | 5.04× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 734.8 | 145.7 | 5.04× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 740.3 | 146.5 | 5.05× faster |
| moveaxis | 1 × 3 | 2,031.8 | 402.0 | 5.05× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 824.5 | 163.0 | 5.06× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 120,501.9 | 23,795.5 | 5.06× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 405.2 | 80.0 | 5.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,622.3 | 517.2 | 5.07× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,020.0 | 990.0 | 5.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,783.0 | 746.0 | 5.07× faster |
| moveaxis | 16 × 64 | 2,012.2 | 396.8 | 5.07× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 310,285.0 | 61,163.3 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,375.8 | 271.1 | 5.07× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,839.0 | 362.0 | 5.08× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,400.0 | 669.3 | 5.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,828.3 | 359.5 | 5.09× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,178.0 | 1,214.5 | 5.09× faster |
| prod | 1,024 elements | 2,352.8 | 461.8 | 5.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,345.3 | 656.2 | 5.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,642.6 | 518.0 | 5.10× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,900.0 | 5,075.0 | 5.10× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,321.3 | 650.3 | 5.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| bincount | 1,024 elements | 1,262.3 | 246.3 | 5.13× faster |
| Arguments: split axis | 512 × 3, float64 | 4,570.0 | 890.0 | 5.13× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 256,603.1 | 49,955.1 | 5.14× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 9,815.0 | 1,910.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,106.6 | 603.9 | 5.14× faster |
| linspace: dtype=int64 | 512 samples | 4,015.0 | 780.0 | 5.15× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,656.5 | 6,535.7 | 5.15× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,870.0 | 363.0 | 5.15× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 120,763.4 | 23,423.5 | 5.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,434.0 | 665.6 | 5.16× faster |
| Output reuse: prod | 512 × 3, float64 | 4,571.0 | 885.0 | 5.16× faster |
| inner | 3 elements | 504.0 | 97.5 | 5.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,621.5 | 507.0 | 5.17× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,979.5 | 769.5 | 5.17× faster |
| dot | 1,024 elements | 824.8 | 159.5 | 5.17× faster |
| interp | 1,024 elements | 3,537.0 | 683.5 | 5.17× faster |
| dot | 3 elements | 384.5 | 74.3 | 5.18× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 315.6 | 60.9 | 5.18× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 315.6 | 60.9 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,467.5 | 669.0 | 5.18× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 121,892.0 | 23,485.2 | 5.19× faster |
| nonzero | 1,024 elements | 2,384.0 | 459.2 | 5.19× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 317,456.0 | 61,100.3 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,443.4 | 277.7 | 5.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,292.2 | 1,016.8 | 5.20× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 26,875.0 | 5,162.5 | 5.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 355.0 | 5.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 912.1 | 175.0 | 5.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 420.0 | 5.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,045.7 | 775.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,317.0 | 825.5 | 5.23× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,930.5 | 1,324.7 | 5.23× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,723.5 | 38,732.8 | 5.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,094.5 | 591.0 | 5.24× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 107,763.5 | 20,562.5 | 5.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,708.2 | 516.4 | 5.24× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,346.8 | 638.0 | 5.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,544.5 | 484.8 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,160.5 | 602.0 | 5.25× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 314,445.5 | 59,835.0 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,437.9 | 273.4 | 5.26× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,687.5 | 320.7 | 5.26× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 314,035.4 | 59,676.3 | 5.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 204,349.8 | 38,829.3 | 5.26× faster |
| Array method: mean | 1,024 elements | 1,612.5 | 306.3 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 926.6 | 175.8 | 5.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,409.4 | 267.2 | 5.27× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 314,924.4 | 59,640.5 | 5.28× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 121,127.5 | 22,930.5 | 5.28× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 122,172.0 | 23,128.0 | 5.28× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,282.5 | 621.2 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 125,027.7 | 23,629.5 | 5.29× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 125,541.3 | 23,697.7 | 5.30× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,675.0 | 881.8 | 5.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 921.5 | 173.4 | 5.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 107,176.7 | 20,052.2 | 5.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 340.0 | 5.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,574.6 | 294.1 | 5.35× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 313,536.7 | 58,544.5 | 5.36× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 313,413.2 | 58,477.3 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 938.3 | 175.0 | 5.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 319,050.9 | 59,493.8 | 5.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,614.8 | 487.5 | 5.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,713.7 | 878.5 | 5.37× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,424.0 | 638.0 | 5.37× faster |
| Output reuse: left shift | 8 × 3, int64 | 402.8 | 75.0 | 5.37× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 313,632.1 | 58,298.3 | 5.38× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,290.0 | 2,470.0 | 5.38× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,290.0 | 2,470.0 | 5.38× faster |
| linalg.det | 32 × 32 | 6,855.0 | 1,272.7 | 5.39× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 312,446.7 | 58,001.8 | 5.39× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,401.0 | 630.8 | 5.39× faster |
| Output reuse: right shift | 8 × 3, int64 | 403.5 | 74.7 | 5.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,087.1 | 1,683.2 | 5.40× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 16,740.0 | 3,100.0 | 5.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,760.2 | 1,251.7 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,544.1 | 285.5 | 5.41× faster |
| inner | 1,024 elements | 972.7 | 179.5 | 5.42× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,078.9 | 936.8 | 5.42× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,433.2 | 1,185.3 | 5.43× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,997.5 | 368.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 390.0 | 5.44× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 310,026.4 | 57,026.3 | 5.44× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,978.5 | 912.7 | 5.45× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,281.8 | 1,151.5 | 5.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,455.0 | 450.0 | 5.46× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,260.0 | 597.3 | 5.46× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 294,988.8 | 54,020.3 | 5.46× faster |
| Arguments: split axis | 8 × 3, float64 | 4,901.7 | 897.2 | 5.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,496.9 | 457.0 | 5.46× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 293,970.5 | 53,793.0 | 5.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,467.0 | 1,183.0 | 5.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 313,863.7 | 57,388.8 | 5.47× faster |
| determinant | 32 × 32 | 6,552.9 | 1,196.1 | 5.48× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,199.5 | 1,129.5 | 5.49× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,073.5 | 377.5 | 5.49× faster |
| flatnonzero | 1,024 elements | 2,710.2 | 493.2 | 5.49× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,467.5 | 1,177.0 | 5.49× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,501.0 | 1,182.0 | 5.50× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 7,015.5 | 1,275.0 | 5.50× faster |
| split | 1,024 elements | 4,888.0 | 887.5 | 5.51× faster |
| squared length | 1,024 elements | 894.1 | 162.3 | 5.51× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 215,546.2 | 39,089.5 | 5.51× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,108.8 | 926.3 | 5.52× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,829.3 | 1,056.5 | 5.52× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,035.5 | 1,637.3 | 5.52× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,549.2 | 1,186.3 | 5.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,788.8 | 1,048.5 | 5.52× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,218.7 | 220.2 | 5.53× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,232.8 | 764.0 | 5.54× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,998.3 | 721.5 | 5.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 314,673.7 | 56,689.8 | 5.55× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,430.0 | 617.8 | 5.55× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,890.0 | 2,140.0 | 5.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,565.0 | 641.0 | 5.56× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 36,219.0 | 6,511.2 | 5.56× faster |
| array split | 1,024 elements | 4,477.5 | 804.3 | 5.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,207.3 | 935.0 | 5.57× faster |
| isneginf | 1,024 elements | 1,151.5 | 206.7 | 5.57× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 420.0 | 5.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,570.0 | 640.0 | 5.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,597.0 | 1,182.5 | 5.58× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 190.0 | 5.58× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,965.0 | 2,140.0 | 5.59× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,676.0 | 299.7 | 5.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,939.5 | 703.2 | 5.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 420.0 | 5.62× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,784.0 | 317.0 | 5.63× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,558.6 | 276.2 | 5.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,065.0 | 1,250.0 | 5.65× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,356.0 | 593.8 | 5.65× faster |
| Output reuse: stack | 512 × 3, float64 | 4,694.5 | 830.2 | 5.65× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,002.3 | 354.0 | 5.66× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,122.9 | 1,781.9 | 5.68× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,320.0 | 760.0 | 5.68× faster |
| 2D vector squared length | pre-existing rows | 413.6 | 72.7 | 5.69× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,596.5 | 984.2 | 5.69× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,065.5 | 890.0 | 5.69× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,817.2 | 1,195.0 | 5.70× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,200.0 | 210.0 | 5.71× faster |
| array split | 3 elements | 3,910.0 | 684.0 | 5.72× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,490.0 | 610.0 | 5.72× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,275.0 | 571.8 | 5.73× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,311.5 | 577.0 | 5.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,570.0 | 970.0 | 5.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,894.0 | 675.5 | 5.76× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,899.0 | 675.5 | 5.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,268.7 | 1,086.0 | 5.77× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,412.5 | 590.5 | 5.78× faster |
| squared length | 3 elements | 418.0 | 72.3 | 5.78× faster |
| diagflat | 32 elements | 2,704.8 | 467.8 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,949.0 | 682.5 | 5.79× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,906.5 | 675.0 | 5.79× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,080.0 | 1,223.0 | 5.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 343.7 | 59.4 | 5.79× faster |
| meshgrid | two 3-element vectors | 7,186.3 | 1,240.0 | 5.80× faster |
| hstack | 3 elements | 932.0 | 160.7 | 5.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 903.9 | 155.9 | 5.80× faster |
| amax | 1,024 elements | 1,049.9 | 180.9 | 5.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,910.3 | 1,188.7 | 5.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,318.0 | 570.7 | 5.81× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,948.5 | 679.0 | 5.82× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 345.3 | 59.4 | 5.82× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,138,000.2 | 367,460.2 | 5.82× faster |
| linspace: dtype=bool | 512 samples | 3,900.0 | 670.0 | 5.82× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,119.5 | 6,027.0 | 5.83× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 346.1 | 59.4 | 5.83× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,290.8 | 1,078.8 | 5.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,404.3 | 583.5 | 5.83× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,728.5 | 981.5 | 5.84× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 7,710.0 | 1,320.0 | 5.84× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,439.8 | 246.5 | 5.84× faster |
| mean: empty rows | 576 elements | 4,673.2 | 799.7 | 5.84× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 292,947.0 | 50,076.0 | 5.85× faster |
| 3D vector squared length | pre-existing rows | 413.9 | 70.7 | 5.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,849.0 | 827.0 | 5.86× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,664.5 | 795.5 | 5.86× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,847.7 | 996.7 | 5.87× faster |
| zeros like | 1,024 elements | 967.9 | 164.9 | 5.87× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,407.0 | 921.1 | 5.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,825.0 | 2,865.0 | 5.87× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,391.3 | 577.2 | 5.87× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,347.0 | 1,250.2 | 5.88× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 211,480.0 | 35,980.0 | 5.88× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,420.5 | 581.5 | 5.88× faster |
| split | 3 elements | 4,394.0 | 745.8 | 5.89× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,326.8 | 564.2 | 5.90× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,336.0 | 564.7 | 5.91× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 293,122.3 | 49,609.0 | 5.91× faster |
| around | 3 elements | 705.2 | 119.3 | 5.91× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,316.5 | 1,236.5 | 5.92× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,385.5 | 571.2 | 5.93× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,766.2 | 5,019.7 | 5.93× faster |
| Array protocol: contains | 1,024 int64 elements | 1,207.2 | 203.0 | 5.95× faster |
| Output reuse: var | 512 × 3, float64 | 14,277.0 | 2,399.8 | 5.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,429.5 | 576.3 | 5.95× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 920.7 | 154.7 | 5.95× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,343,779.2 | 727,659.8 | 5.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 290,452.9 | 48,543.7 | 5.98× faster |
| Output reuse: take | 512 × 3, float64 | 2,117.5 | 353.7 | 5.99× faster |
| take | 3 elements | 719.2 | 120.0 | 5.99× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 209,840.2 | 35,000.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 291,477.6 | 48,525.3 | 6.01× faster |
| random.uniform | 3 elements | 1,243.8 | 206.7 | 6.02× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 295,308.4 | 49,037.0 | 6.02× faster |
| isclose | 1,024 elements | 10,639.5 | 1,765.0 | 6.03× faster |
| Output reuse: std | 512 × 3, float64 | 15,055.5 | 2,496.7 | 6.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,456.7 | 571.3 | 6.05× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,776.5 | 293.5 | 6.05× faster |
| coplanar: integer points | 10,000 elements | 75,449.5 | 12,463.8 | 6.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,692.6 | 939.1 | 6.06× faster |
| amin | 1,024 elements | 1,076.1 | 177.3 | 6.07× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,872.0 | 637.7 | 6.07× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,887.2 | 640.2 | 6.07× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,655.0 | 435.7 | 6.09× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,202.5 | 1,182.0 | 6.09× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,843.8 | 1,122.0 | 6.10× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,871.0 | 11,100.5 | 6.11× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,472.5 | 240.5 | 6.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,481.0 | 566.5 | 6.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,409.0 | 229.3 | 6.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,630.9 | 428.1 | 6.15× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 291,468.3 | 47,414.2 | 6.15× faster |
| linspace: endpoint=False | 512 samples | 2,890.0 | 470.0 | 6.15× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,362.8 | 546.5 | 6.15× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 226,340.0 | 36,780.0 | 6.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,285.0 | 370.0 | 6.18× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 295,474.7 | 47,830.0 | 6.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,176.3 | 674.8 | 6.19× faster |
| linspace: retstep=True | 512 samples | 3,095.0 | 500.0 | 6.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,761.5 | 607.2 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,523.8 | 568.3 | 6.20× faster |
| expand dims | 1,024 elements | 1,187.0 | 191.0 | 6.21× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,513.5 | 564.5 | 6.22× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 292,370.7 | 46,907.5 | 6.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 301,688.4 | 48,334.0 | 6.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,149.7 | 504.0 | 6.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 351.6 | 56.3 | 6.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 295,805.9 | 47,189.3 | 6.27× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,438.5 | 708.0 | 6.27× faster |
| argmin | 1,024 elements | 1,087.7 | 173.5 | 6.27× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,182.0 | 188.5 | 6.27× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 296,396.7 | 47,226.1 | 6.28× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 290,219.3 | 46,126.0 | 6.29× faster |
| Arguments: unique options | 512 elements | 17,995.0 | 2,860.0 | 6.29× faster |
| searchsorted | 3 elements | 657.5 | 104.2 | 6.31× faster |
| ones | 3 elements | 579.0 | 91.8 | 6.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 296,280.5 | 46,767.5 | 6.34× faster |
| expand dims | 3 elements | 1,205.8 | 190.2 | 6.34× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,108.0 | 332.0 | 6.35× faster |
| outer | 3 elements | 1,143.2 | 179.7 | 6.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,100.0 | 6.36× faster |
| Arguments: std correction | 512 × 3, float64 | 15,195.0 | 2,380.0 | 6.38× faster |
| Output reuse: amin | 512 × 3, float64 | 8,534.5 | 1,334.5 | 6.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,672.5 | 728.3 | 6.42× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 292,234.1 | 45,524.0 | 6.42× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 53,010.7 | 8,231.0 | 6.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,766.0 | 583.0 | 6.46× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,587.5 | 3,960.5 | 6.46× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,687.3 | 723.5 | 6.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,116.5 | 635.0 | 6.48× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| argsort | 3 elements, non-monotonic | 927.0 | 142.2 | 6.52× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 420,121.0 | 64,212.2 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,209.7 | 184.5 | 6.56× faster |
| linspace: dtype=int64 | 8 samples | 3,350.0 | 510.0 | 6.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,895.0 | 440.0 | 6.58× faster |
| diagflat | 3 elements | 2,301.0 | 349.5 | 6.58× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,420.0 | 1,125.0 | 6.60× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 295,117.9 | 44,564.8 | 6.62× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| Arguments: var correction | 512 × 3, float64 | 15,445.0 | 2,325.0 | 6.64× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,399.5 | 1,865.8 | 6.65× faster |
| ones like | 3 elements | 825.3 | 123.8 | 6.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,910.0 | 2,380.0 | 6.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,363.5 | 651.8 | 6.70× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,648.5 | 544.5 | 6.70× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,293.5 | 491.0 | 6.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 550.0 | 6.73× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 385,315.2 | 57,147.0 | 6.74× faster |
| linspace | 1,024 elements | 3,453.4 | 511.8 | 6.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,331.3 | 491.8 | 6.77× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 384,909.6 | 56,819.8 | 6.77× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,073.0 | 306.0 | 6.77× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,450.0 | 2,280.0 | 6.78× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,310.0 | 2,400.0 | 6.80× faster |
| isneginf | 3 elements | 796.8 | 117.0 | 6.81× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,010.0 | 2,350.0 | 6.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 430.0 | 6.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,730.0 | 1,130.0 | 6.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 390,821.0 | 57,129.7 | 6.84× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 420,645.8 | 61,454.8 | 6.84× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,655.5 | 241.8 | 6.85× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 389,691.1 | 56,849.3 | 6.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,541.4 | 516.4 | 6.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,702.7 | 539.8 | 6.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,890.0 | 420.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,387.7 | 1,940.0 | 6.90× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,661.5 | 240.8 | 6.90× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,359.0 | 486.3 | 6.91× faster |
| Array method: mean | 3 elements | 1,722.0 | 248.8 | 6.92× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 21,340.0 | 3,080.0 | 6.93× faster |
| linspace: dtype=float64 | 512 samples | 3,335.0 | 480.0 | 6.95× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 516.2 | 74.3 | 6.95× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,155.5 | 597.3 | 6.96× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 60,780.0 | 8,720.0 | 6.97× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,674.0 | 240.0 | 6.97× faster |
| unique: return index | 8 elements | 2,865.0 | 410.0 | 6.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 495.5 | 70.7 | 7.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 572.8 | 81.7 | 7.01× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,330.0 | 760.0 | 7.01× faster |
| sum | 1,024 elements | 1,153.3 | 164.1 | 7.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,959.4 | 1,415.6 | 7.04× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 192,712.6 | 27,344.0 | 7.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,890.0 | 410.0 | 7.05× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,713.5 | 242.5 | 7.07× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,809.1 | 26,963.5 | 7.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,770.0 | 390.0 | 7.10× faster |
| isposinf | 1,024 elements | 1,468.7 | 206.7 | 7.10× faster |
| logical and: int64 / int scalar | 576 elements | 1,181.5 | 165.5 | 7.14× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,033.8 | 565.0 | 7.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,005.2 | 140.5 | 7.15× faster |
| Array method: all | 3 elements | 627.6 | 87.6 | 7.16× faster |
| tile | 1,024 elements | 2,441.0 | 340.5 | 7.17× faster |
| linspace: retstep=True | 8 samples | 2,690.0 | 375.0 | 7.17× faster |
| allclose | 1,024 elements | 11,797.0 | 1,644.0 | 7.18× faster |
| round | 3 elements | 684.6 | 95.0 | 7.21× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,841.0 | 255.0 | 7.22× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 430.0 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 340.0 | 7.24× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 214,528.8 | 29,573.3 | 7.25× faster |
| cumsum | 3 elements | 1,014.0 | 139.5 | 7.27× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,405.0 | 1,155.0 | 7.28× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 213,761.8 | 29,331.5 | 7.29× faster |
| argmax | 3 elements | 799.2 | 109.5 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 269,180.0 | 36,660.0 | 7.34× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,946.0 | 264.5 | 7.36× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 270,039.8 | 36,700.0 | 7.36× faster |
| argmin | 3 elements | 829.0 | 112.3 | 7.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,759.0 | 237.5 | 7.41× faster |
| zeros like | 3 elements | 712.1 | 96.1 | 7.41× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,221.7 | 164.8 | 7.42× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.7 | 167.3 | 7.42× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,800.0 | 510.0 | 7.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,715.0 | 3,580.0 | 7.46× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 836.7 | 112.0 | 7.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,405.9 | 321.5 | 7.48× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 201,718.1 | 26,903.5 | 7.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,250.0 | 700.0 | 7.50× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 361,147.9 | 48,085.0 | 7.51× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,890.0 | 515.7 | 7.54× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,090.0 | 3,590.0 | 7.55× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,813.8 | 505.0 | 7.55× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,943.5 | 257.0 | 7.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,050.0 | 799.9 | 7.56× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 509,981.4 | 67,233.7 | 7.59× faster |
| logical and: int64 / int scalar first | 576 elements | 1,259.5 | 166.0 | 7.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,758.3 | 231.0 | 7.61× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 464.1 | 60.9 | 7.62× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 464.1 | 60.9 | 7.62× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 5,284,658.8 | 691,379.8 | 7.64× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 79,653.0 | 10,397.0 | 7.66× faster |
| Arguments: interp period | 8 elements | 5,909.0 | 767.7 | 7.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,291.0 | 427.3 | 7.70× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 212,368.3 | 27,564.5 | 7.70× faster |
| Output reuse: sum | 8 × 3, float64 | 1,223.8 | 158.8 | 7.71× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,558,359.4 | 331,700.0 | 7.71× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 41,300.5 | 5,336.0 | 7.74× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,252.5 | 5,453.0 | 7.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,640.0 | 3,560.0 | 7.76× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 473.4 | 60.9 | 7.77× faster |
| interp.unordered | 1,024 elements | 42,620.2 | 5,472.5 | 7.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,000.0 | 7.80× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,215.1 | 25,921.8 | 7.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 391,315.0 | 50,111.5 | 7.81× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 359,813.7 | 45,973.2 | 7.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 900.0 | 7.83× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,270.0 | 162.0 | 7.84× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 465.6 | 59.4 | 7.84× faster |
| indices | 2 × 2 | 1,765.8 | 225.0 | 7.85× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 391,030.6 | 49,825.8 | 7.85× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 358,840.2 | 45,676.2 | 7.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 750.0 | 7.87× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,450.0 | 3,360.0 | 7.87× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 1,600.0 | 7.87× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 361,035.1 | 45,775.3 | 7.89× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 213,553.1 | 27,015.5 | 7.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,120.0 | 3,430.0 | 7.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,353.5 | 171.1 | 7.91× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,796.0 | 26,601.8 | 7.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 213,346.1 | 26,827.5 | 7.95× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,235.0 | 3,420.0 | 7.96× faster |
| cumprod | 3 elements | 1,000.5 | 125.6 | 7.96× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,750.0 | 1,600.0 | 7.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,417.2 | 177.3 | 7.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 700.0 | 8.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 489.1 | 60.9 | 8.03× faster |
| Output reuse: amax | 8 × 3, float64 | 1,288.5 | 160.3 | 8.04× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 243,832.8 | 30,150.3 | 8.09× faster |
| Output reuse: prod | 8 × 3, float64 | 1,165.0 | 144.0 | 8.09× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,520.0 | 3,400.0 | 8.09× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,622.7 | 444.0 | 8.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 245,549.8 | 30,025.5 | 8.18× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 485.9 | 59.4 | 8.18× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,946.5 | 237.5 | 8.20× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,715.0 | 3,380.0 | 8.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,170.0 | 1,240.0 | 8.20× faster |
| any | 3 elements | 1,273.8 | 154.5 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,614.8 | 194.5 | 8.30× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,545.0 | 1,270.0 | 8.30× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,045.5 | 246.0 | 8.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,230.0 | 1,230.0 | 8.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 900.0 | 8.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 900.0 | 8.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 850.0 | 8.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,631.3 | 194.5 | 8.39× faster |
| ptp | 3 elements | 1,478.7 | 176.2 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 616.1 | 73.1 | 8.43× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 452.5 | 53.5 | 8.46× faster |
| Output reuse: logical xor | 8 × 3, float64 | 834.0 | 98.5 | 8.47× faster |
| Output reuse: round | 8 × 3, float64 | 669.0 | 79.0 | 8.47× faster |
| interp.periodic | 3 elements | 5,670.5 | 669.5 | 8.47× faster |
| Output reuse: logical and | 8 × 3, float64 | 848.5 | 100.0 | 8.48× faster |
| linspace: dtype=float64 | 8 samples | 2,895.0 | 340.0 | 8.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 750.0 | 8.53× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 390.0 | 8.54× faster |
| 3D vector squared distance | pre-existing rows | 625.7 | 73.0 | 8.57× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 212,691.0 | 24,808.3 | 8.57× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 463.3 | 54.0 | 8.58× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,007.5 | 350.0 | 8.59× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 113,011.8 | 13,095.2 | 8.63× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,521.8 | 24,366.8 | 8.64× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 111,874.4 | 12,924.8 | 8.66× faster |
| isposinf | 3 elements | 1,013.0 | 116.8 | 8.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 111,243.9 | 12,773.8 | 8.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,534.5 | 176.0 | 8.72× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 203,149.7 | 23,263.7 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,315.0 | 1,630.0 | 8.78× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 112,762.7 | 12,802.7 | 8.81× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,911.8 | 23,063.3 | 8.84× faster |
| prod | 3 elements | 999.2 | 112.7 | 8.86× faster |
| cross | 1,024 × 3 | 16,576.0 | 1,869.8 | 8.87× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,117.0 | 238.2 | 8.89× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,804.9 | 23,754.8 | 8.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 214,031.1 | 23,954.0 | 8.94× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,325.0 | 260.0 | 8.94× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,242.5 | 138.8 | 8.95× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 204,227.9 | 22,804.5 | 8.96× faster |
| Output reuse: all | 8 × 3, float64 | 1,187.5 | 132.5 | 8.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,262.3 | 140.5 | 8.98× faster |
| Output reuse: any | 8 × 3, float64 | 1,212.5 | 134.5 | 9.01× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 212,913.1 | 23,589.3 | 9.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 213,699.1 | 23,663.8 | 9.03× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 216,442.1 | 23,956.3 | 9.03× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 212,321.1 | 23,456.8 | 9.05× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,175.8 | 22,411.3 | 9.07× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 211,258.6 | 23,299.5 | 9.07× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,270.0 | 360.0 | 9.08× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,716.7 | 22,508.5 | 9.10× faster |
| std | 1,024 elements | 6,339.7 | 696.8 | 9.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 180.0 | 9.11× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,199.5 | 131.2 | 9.14× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,764.0 | 22,291.8 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 114,091.5 | 12,469.0 | 9.15× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,281.8 | 140.0 | 9.16× faster |
| any | 1,024 elements | 1,456.0 | 159.0 | 9.16× faster |
| squared distance | 3 elements | 700.3 | 76.4 | 9.17× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,480.0 | 270.0 | 9.19× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,318.5 | 143.5 | 9.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 215,458.9 | 23,410.3 | 9.20× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,521.2 | 165.2 | 9.21× faster |
| var | 1,024 elements | 6,023.5 | 653.0 | 9.22× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 113,909.0 | 12,285.0 | 9.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: logical or | 8 × 3, float64 | 855.8 | 91.8 | 9.33× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 166.0 | 9.34× faster |
| squared length | 16,384 values, stepped bool | 5,430.3 | 579.8 | 9.37× faster |
| mean | 1,024 elements | 1,994.0 | 212.8 | 9.37× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,050.0 | 112.0 | 9.37× faster |
| clip | 3 elements | 1,323.4 | 141.1 | 9.38× faster |
| roll | 1,024 elements | 4,827.3 | 513.8 | 9.40× faster |
| Output reuse: amin | 8 × 3, float64 | 1,355.5 | 144.0 | 9.41× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,060.0 | 3,080.0 | 9.44× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 193,533.5 | 20,431.8 | 9.47× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 191,246.5 | 20,163.3 | 9.48× faster |
| linalg.norm | 3 elements | 769.1 | 80.5 | 9.55× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,629.0 | 169.5 | 9.61× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,919.3 | 5,696.0 | 9.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector distance | pre-existing rows | 1,023.7 | 103.5 | 9.89× faster |
| amax | 3 elements | 916.3 | 92.5 | 9.91× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 6,217.0 | 623.2 | 9.98× faster |
| 3D vector length (norm) | pre-existing rows | 804.4 | 80.2 | 10.03× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,996.8 | 199.0 | 10.03× faster |
| amin | 3 elements | 956.0 | 95.2 | 10.04× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,715.0 | 370.0 | 10.04× faster |
| 3D vector distance | pre-existing rows | 1,041.4 | 103.6 | 10.05× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,146.8 | 606.5 | 10.13× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,809.8 | 2,047.0 | 10.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,886.2 | 185.5 | 10.17× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,205.5 | 118.0 | 10.22× faster |
| Arguments: randint dtype | 8 Boolean elements | 3,389.7 | 331.0 | 10.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,165.6 | 210.9 | 10.27× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,897.8 | 22,292.8 | 10.27× faster |
| distance | 3 elements | 1,117.8 | 108.8 | 10.27× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| 2D vector length (norm) | pre-existing rows | 840.9 | 80.7 | 10.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,194.5 | 210.2 | 10.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,638.2 | 156.8 | 10.45× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 227,070.6 | 21,589.8 | 10.52× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,025.0 | 850.0 | 10.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 760.5 | 71.5 | 10.64× faster |
| sum | 3 elements | 991.3 | 93.0 | 10.66× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 257,607.8 | 24,077.0 | 10.70× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,598.5 | 240.5 | 10.80× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,424.5 | 131.5 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 258,127.3 | 23,805.0 | 10.84× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,220.8 | 17,891.8 | 10.86× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,942.6 | 18,505.5 | 10.86× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 33,660.0 | 3,080.0 | 10.93× faster |
| Arguments: size axis | 512 × 3, float64 | 1,760.0 | 160.0 | 11.00× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 204,671.8 | 18,566.5 | 11.02× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,985.0 | 180.0 | 11.03× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,580.0 | 1,230.0 | 11.04× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,744.5 | 157.7 | 11.06× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,033.3 | 17,812.8 | 11.06× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,475.0 | 2,390.0 | 11.08× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,407.0 | 577.5 | 11.09× faster |
| Output reuse: any | 512 × 3, float64 | 4,889.2 | 434.2 | 11.26× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 98,420.0 | 8,740.0 | 11.26× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 199,955.3 | 17,656.3 | 11.32× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,203.0 | 106.0 | 11.35× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 199,789.8 | 17,481.8 | 11.43× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,431.3 | 1,699.8 | 11.43× faster |
| fabs | 1,024 elements | 2,159.5 | 187.5 | 11.52× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 193,970.6 | 16,838.3 | 11.52× faster |
| linalg.det | 3 × 3 | 1,494.1 | 129.6 | 11.53× faster |
| determinant | 3 × 3 | 1,521.7 | 131.3 | 11.59× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 194,045.3 | 16,643.8 | 11.66× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,900.5 | 590.5 | 11.69× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,050.0 | 600.0 | 11.75× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,040.0 | 1,100.0 | 11.85× faster |
| all | 3 elements | 1,164.6 | 98.1 | 11.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,517.5 | 375.0 | 12.05× faster |
| random.randint | 3 elements | 2,955.2 | 245.0 | 12.06× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,438.3 | 117.8 | 12.21× faster |
| linspace | 3 elements | 2,538.5 | 207.4 | 12.24× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 96,565.3 | 7,873.8 | 12.26× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,148.0 | 581.0 | 12.30× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,400.0 | 600.0 | 12.33× faster |
| mean | 3 elements | 1,780.3 | 144.2 | 12.34× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 266,760.0 | 21,600.0 | 12.35× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 240,381.3 | 19,367.8 | 12.41× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,337.5 | 590.5 | 12.43× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 3,107.0 | 248.5 | 12.50× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 270,520.0 | 21,600.0 | 12.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 246,222.0 | 19,470.0 | 12.65× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 240,852.3 | 18,926.3 | 12.73× faster |
| Output reuse: clip | 8 × 3, float64 | 1,314.2 | 103.2 | 12.73× faster |
| Output reuse: all | 512 × 3, float64 | 5,037.5 | 395.5 | 12.74× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 248,654.5 | 19,497.0 | 12.75× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,255.0 | 176.3 | 12.79× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 116,621.5 | 9,100.7 | 12.81× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,977.7 | 153.5 | 12.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,791.2 | 138.3 | 12.96× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 280,260.0 | 21,600.0 | 12.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,107.4 | 161.3 | 13.06× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,875.0 | 2,240.0 | 13.34× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,629.2 | 196.5 | 13.38× faster |
| normalize | 3 elements | 1,247.3 | 92.9 | 13.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 960.7 | 71.5 | 13.44× faster |
| unique: return counts | 8 elements | 5,175.0 | 380.0 | 13.62× faster |
| argwhere | 3 elements | 1,645.0 | 120.0 | 13.71× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,160.0 | 230.0 | 13.74× faster |
| 3D vector normalization | pre-existing rows | 1,226.5 | 89.0 | 13.78× faster |
| 2D vector normalization | pre-existing rows | 1,243.4 | 89.8 | 13.85× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,547.8 | 13,477.0 | 13.92× faster |
| Output reuse: mean | 8 × 3, float64 | 2,219.8 | 159.2 | 13.94× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,980.0 | 570.0 | 14.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,265.0 | 2,090.0 | 14.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,426.7 | 101.8 | 14.02× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,636.8 | 13,505.8 | 14.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,263.7 | 160.2 | 14.13× faster |
| tile | 3 elements | 2,089.7 | 147.5 | 14.17× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 188,134.8 | 13,260.3 | 14.19× faster |
| roll | 3 elements | 4,234.0 | 298.2 | 14.20× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,757.3 | 14,772.3 | 14.20× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,530.1 | 14,733.3 | 14.22× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 189,841.8 | 13,341.5 | 14.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,284.0 | 159.4 | 14.33× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,604.6 | 14,092.5 | 14.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,862.4 | 14,086.3 | 14.40× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 205,006.6 | 14,184.5 | 14.45× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,985.0 | 2,135.0 | 14.51× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 314,260.0 | 21,580.0 | 14.56× faster |
| random.seed | seed value | 1,471.2 | 101.0 | 14.57× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 219,129.6 | 15,043.0 | 14.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,521.1 | 173.0 | 14.57× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,576.6 | 13,790.3 | 14.69× faster |
| Output reuse: var | 8 × 3, float64 | 5,186.8 | 352.7 | 14.70× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 205,639.9 | 13,979.3 | 14.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 207,322.9 | 13,955.0 | 14.86× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 219,042.6 | 14,720.0 | 14.88× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 205,102.6 | 13,750.0 | 14.92× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 204,472.4 | 13,685.8 | 14.94× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,325.0 | 2,095.0 | 14.95× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,155.7 | 15,166.2 | 15.04× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,822.8 | 515.0 | 15.19× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 193,638.1 | 12,741.0 | 15.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,407.5 | 354.0 | 15.28× faster |
| nanmax | 3 elements, finite/NaN | 1,643.5 | 107.3 | 15.32× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 193,105.1 | 12,522.3 | 15.42× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,566.4 | 12,331.5 | 15.45× faster |
| Arguments: size axis | 8 × 3, float64 | 1,878.8 | 121.5 | 15.46× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 227,934.2 | 14,609.7 | 15.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,034.3 | 194.3 | 15.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,240.0 | 590.0 | 15.66× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 192,529.4 | 12,267.5 | 15.69× faster |
| Array protocol: contains | 3 int64 elements | 1,021.7 | 64.8 | 15.78× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 193,563.4 | 12,256.8 | 15.79× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 191,838.1 | 12,029.5 | 15.95× faster |
| Arguments: unique equal nan | 8 elements | 5,001.5 | 311.5 | 16.06× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 192,886.9 | 11,984.0 | 16.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 192,188.9 | 11,917.8 | 16.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,516.0 | 342.0 | 16.13× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 193,114.9 | 11,953.3 | 16.16× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 195,013.9 | 12,048.0 | 16.19× faster |
| sum | 128 values, packed bool | 1,386.0 | 85.3 | 16.26× faster |
| Arguments: unique options | 8 elements | 8,989.5 | 548.0 | 16.40× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,430.0 | 1,670.0 | 16.43× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,470.0 | 1,650.0 | 16.65× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,751.0 | 103.8 | 16.88× faster |
| nanmin | 3 elements, finite/NaN | 1,856.7 | 109.5 | 16.96× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,450.0 | 1,720.0 | 17.12× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,888.0 | 167.2 | 17.27× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 236,166.5 | 13,632.0 | 17.32× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,660.5 | 151.7 | 17.53× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,791.5 | 323.3 | 17.92× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,245.0 | 1,630.0 | 17.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,030.0 | 1,480.0 | 18.26× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,907.3 | 159.0 | 18.28× faster |
| Arguments: var correction | 8 × 3, float64 | 5,568.7 | 304.5 | 18.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,420.0 | 1,440.0 | 18.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,920.0 | 1,400.0 | 18.51× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,928.5 | 207.5 | 18.93× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 17,540.0 | 920.0 | 19.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,615.0 | 1,370.0 | 19.43× faster |
| unique | 1,024 elements | 8,755.5 | 450.6 | 19.43× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,075.7 | 10,332.7 | 20.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,835.5 | 10,572.0 | 20.13× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,980.0 | 740.0 | 20.24× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,892.3 | 630.3 | 20.46× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,331.5 | 795.5 | 20.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,970.3 | 287.5 | 20.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,651.0 | 269.0 | 21.01× faster |
| Arguments: std correction | 8 × 3, float64 | 5,865.0 | 277.3 | 21.15× faster |
| nansum | 3 elements, finite/NaN | 2,435.0 | 115.0 | 21.17× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,009.3 | 184.8 | 21.70× faster |
| Arguments: stack axis | 512 × 3, float64 | 14,945.0 | 670.0 | 22.31× faster |
| unique: return counts | 512 elements | 7,700.0 | 340.0 | 22.65× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,830.3 | 490.5 | 24.12× faster |
| unique | 3 elements | 4,800.0 | 195.2 | 24.60× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,075.5 | 971.7 | 24.78× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,076.0 | 478.2 | 25.25× faster |
| coplanar: integer points | 576 elements | 20,530.7 | 807.0 | 25.44× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,505.5 | 313.5 | 27.13× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,823.0 | 314.5 | 28.05× faster |
| unique: axis=0, return index | 8 × 2 | 16,125.0 | 530.0 | 30.42× faster |
| unique: axis=0, return counts | 512 × 2 | 134,380.0 | 4,280.0 | 31.40× faster |
| sum | 16,384 values, packed bool | 8,370.5 | 258.8 | 32.35× faster |
| std | 3 elements | 5,414.5 | 165.2 | 32.77× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,575.0 | 4,500.0 | 33.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,290.0 | 670.0 | 33.27× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,789.5 | 293.2 | 33.38× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,795.5 | 578.0 | 34.25× faster |
| isclose | 3 elements | 8,513.0 | 245.2 | 34.71× faster |
| unique: axis=0, return counts | 8 × 2 | 18,270.0 | 520.0 | 35.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 200,919.9 | 5,640.0 | 35.62× faster |
| unique: axis=0, return index | 512 × 2 | 139,695.0 | 3,885.0 | 35.96× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 70,977.5 | 1,885.0 | 37.65× faster |
| var | 3 elements | 5,180.8 | 126.5 | 40.95× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,631.7 | 219.2 | 43.93× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,823.7 | 218.0 | 45.06× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 11,036.5 | 180.3 | 61.23× faster |
| allclose | 3 elements | 9,624.5 | 148.0 | 65.03× faster |
| 3D vector cross product | pre-existing rows | 11,094.0 | 93.5 | 118.68× faster |
| cross | 3 elements | 11,172.5 | 94.1 | 118.72× faster |
| Array protocol: repr | 3 int64 elements | 12,932.0 | 107.5 | 120.34× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,486.2 | 176.0 | 127.76× faster |
| coplanar | 4 points | 14,457.2 | 57.0 | 253.64× faster |
| coplanar | 1,024 points | 741,515.8 | 1,043.2 | 710.77× faster |
| get vector math | Python setting | — | 57.3 | — |
| set vector math | Python setting | — | 59.3 | — |
| vector math | Python setting | — | 1,027.2 | — |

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

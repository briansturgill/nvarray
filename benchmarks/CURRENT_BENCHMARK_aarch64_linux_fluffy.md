# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-22 06:23 MST on **fluffy**

Transcendental math: **scalar default**

**8637 benchmark measurements** · **4317 NumPy comparisons**

nvarray faster than NumPy: **4131/4317**
Output reuse at or above 2.0× NumPy: **820/1070**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.00× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 5,166.7 | 66,400.7 | 12.85× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 2,237.5 | 19,675.3 | 8.79× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,018.2 | 9,236.5 | 4.58× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 5,862.5 | 19,712.8 | 3.36× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 15,633.3 | 52,367.7 | 3.35× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 5,887.6 | 19,712.8 | 3.35× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 35,000.7 | 112,435.0 | 3.21× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 35,367.3 | 112,301.3 | 3.18× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 35,100.3 | 111,268.0 | 3.17× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 35,633.7 | 112,335.0 | 3.15× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 34,967.3 | 108,634.7 | 3.11× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,060,881.3 | 3,262,411.0 | 3.08× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 35,633.7 | 108,801.3 | 3.05× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 1,159,482.3 | 3,205,144.0 | 2.76× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 23,100.3 | 63,067.3 | 2.73× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 24,433.7 | 66,467.7 | 2.72× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 24,300.3 | 64,101.0 | 2.64× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,671.5 | 7,023.9 | 2.63× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,433.7 | 48,867.3 | 2.51× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,467.0 | 48,900.7 | 2.51× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,566.7 | 48,900.7 | 2.50× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 19,767.0 | 49,034.0 | 2.48× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,281,817.7 | 3,162,710.0 | 2.47× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 15,600.3 | 37,933.7 | 2.43× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 6,572.8 | 15,745.6 | 2.40× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 6,618.3 | 15,727.5 | 2.38× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 6,663.7 | 15,772.9 | 2.37× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 6,691.0 | 15,754.7 | 2.35× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 6,727.4 | 15,754.7 | 2.34× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 45,500.7 | 106,434.7 | 2.34× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 6,791.0 | 15,709.3 | 2.31× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 1,441,986.3 | 3,305,345.3 | 2.29× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,114.3 | 6,638.2 | 2.13× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,162.0 | 6,604.9 | 2.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 6,685.7 | 13,828.9 | 2.07× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 8,462.6 | 17,350.2 | 2.05× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,228.6 | 6,619.1 | 2.05× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 8,475.1 | 17,337.6 | 2.05× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 4,909.2 | 10,036.5 | 2.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 45,300.7 | 92,034.3 | 2.03× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,323.9 | 6,566.8 | 1.98× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 5,127.4 | 10,100.2 | 1.97× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,657.2 | 5,233.4 | 1.97× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 4,872.8 | 9,527.5 | 1.96× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 6,671.6 | 13,028.7 | 1.95× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,666.7 | 3,121.1 | 1.87× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,534.0 | 104,201.7 | 1.84× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,567.3 | 103,134.7 | 1.82× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,434.0 | 102,868.0 | 1.82× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 56,600.7 | 102,868.0 | 1.82× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 56,667.3 | 102,835.0 | 1.81× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,400.3 | 34,467.0 | 1.78× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,433.3 | 34,433.7 | 1.77× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,567.0 | 34,433.7 | 1.76× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 19,800.0 | 34,434.0 | 1.74× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 507,507.0 | 861,545.0 | 1.70× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,043.0 | 13,528.7 | 1.68× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,057.1 | 13,514.4 | 1.68× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,085.7 | 13,500.1 | 1.67× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,157.1 | 13,528.7 | 1.66× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,143.0 | 13,471.7 | 1.65× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,257.3 | 13,471.6 | 1.63× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,076.2 | 4,809.6 | 1.56× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 57,134.3 | 88,567.7 | 1.55× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 57,800.7 | 88,634.7 | 1.53× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,147.6 | 4,800.0 | 1.52× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,200.7 | 88,734.7 | 1.52× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 23,800.3 | 36,200.7 | 1.52× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 22,966.7 | 34,367.0 | 1.50× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,200.0 | 4,781.0 | 1.49× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 23,233.7 | 34,367.0 | 1.48× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 24,667.0 | 36,067.0 | 1.46× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,028.6 | 11,714.6 | 1.46× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 2,163.2 | 3,150.9 | 1.46× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 67,101.0 | 96,821.2 | 1.44× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,309.6 | 4,762.0 | 1.44× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 2,187.8 | 3,147.4 | 1.44× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 27,800.3 | 39,834.0 | 1.43× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,257.3 | 11,657.3 | 1.41× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 28,200.3 | 39,267.3 | 1.39× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 23,040.2 | 31,940.4 | 1.39× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 77,034.3 | 94,901.3 | 1.23× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 105,834.7 | 127,535.0 | 1.21× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 80,761.0 | 97,181.2 | 1.20× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 686.7 | 823.1 | 1.20× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 79,101.0 | 94,101.3 | 1.19× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,801.3 | 96,934.7 | 1.19× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 95,467.7 | 112,635.0 | 1.18× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 94,801.3 | 111,768.3 | 1.18× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 419.5 | 493.0 | 1.18× slower |
| stack: rank 2, bool, contiguous, axis=2 **NumPy wins** | 4,097 × 3 | 5,850.0 | 6,862.6 | 1.17× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 263,703.7 | 308,804.3 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 26,333.7 | 30,833.7 | 1.17× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 95,001.0 | 111,101.7 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 26,333.7 | 30,767.0 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 26,334.0 | 30,767.0 | 1.17× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,182.5 | 15,396.7 | 1.17× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 2,715.8 | 3,142.2 | 1.16× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 18,460.2 | 21,340.2 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,285.9 | 11,871.6 | 1.15× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 5,172.8 | 5,963.7 | 1.15× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,314.4 | 11,871.6 | 1.15× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,328.7 | 11,871.6 | 1.15× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 27,900.4 | 31,960.4 | 1.15× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 97,968.0 | 111,768.0 | 1.14× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 3,819.1 | 4,314.3 | 1.13× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 3,833.4 | 4,319.1 | 1.13× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 6,025.1 | 6,787.6 | 1.13× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 5,245.5 | 5,900.1 | 1.12× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 2,617.6 | 2,943.9 | 1.12× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 3,838.2 | 4,309.6 | 1.12× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 510,673.7 | 571,108.0 | 1.12× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 732.0 | 809.4 | 1.11× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 511,673.7 | 560,607.7 | 1.10× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 255,670.3 | 279,537.3 | 1.09× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,024.0 | 4,386.1 | 1.09× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 100,501.3 | 109,101.3 | 1.09× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 516,340.3 | 558,074.3 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,240.8 | 12,084.5 | 1.08× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,654.7 | 15,672.9 | 1.07× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,672.9 | 15,691.2 | 1.07× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,718.4 | 15,718.4 | 1.07× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 376,304.8 | 401,865.0 | 1.07× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,736.5 | 15,691.1 | 1.06× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 576 × 3 × 5 | 4,627.4 | 4,909.2 | 1.06× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 511,673.7 | 542,340.7 | 1.06× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 521,840.3 | 551,241.0 | 1.06× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,345.1 | 4,581.1 | 1.05× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,336.8 | 28,690.4 | 1.05× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,963.8 | 15,663.8 | 1.05× slower |
| arccos **NumPy wins** | 1,024 elements | 4,539.8 | 4,747.8 | 1.05× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,020.8 | 1,064.0 | 1.04× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 15,072.9 | 15,663.8 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 77,034.7 | 80,001.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 77,067.7 | 80,034.3 | 1.04× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 4,709.1 | 4,872.8 | 1.03× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 26,267.0 | 27,167.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 26,300.3 | 27,200.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 88,968.0 | 91,934.7 | 1.03× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 2 × 3 × 3 | 793,930.4 | 819,170.6 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 253,103.7 | 260,237.0 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,567.7 | 91,701.3 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,001.0 | 91,068.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 66.8 | 68.3 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,101.3 | 91,101.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,267.0 | 30,900.3 | 1.02× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,314.4 | 10,528.7 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,068.0 | 90,868.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,314.4 | 10,514.4 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,301.0 | 90,901.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,333.7 | 30,867.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,400.3 | 30,933.7 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,334.3 | 90,868.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 89,967.7 | 91,501.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,367.3 | 30,867.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,843.1 | 12,028.7 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 67.5 | 1.02× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 15,500.3 | 15,733.3 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.8 | 67.8 | 1.01× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,409.1 | 9,547.6 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,433.7 | 30,867.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,871.6 | 12,028.7 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,467.0 | 30,867.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,500.7 | 30,900.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 3,823.9 | 3,871.5 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 3,823.9 | 3,871.5 | 1.01× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 508,973.7 | 515,107.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,467.0 | 19,700.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,342.9 | 4,390.6 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,533.7 | 30,867.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 30,534.0 | 30,833.7 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,600.3 | 30,900.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,414.3 | 4,457.2 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,567.0 | 30,833.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,900.1 | 12,000.1 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,914.4 | 12,014.4 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,943.0 | 12,014.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.3 | 53.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.7 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,971.6 | 12,014.4 | 1.00× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,985.9 | 12,028.7 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,381.0 | 4,390.5 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 30,833.7 | 30,867.0 | 1.00× slower |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 217,362.8 | 217,362.8 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 899.9 | 1.00× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 258,670.3 | 258,603.3 | 1.00× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 214,722.6 | 214,402.8 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 19,667.0 | 19,633.7 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,043.1 | 12,014.4 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 19,400.3 | 19,333.7 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 19,400.3 | 19,333.7 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,057.3 | 12,014.4 | 1.00× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 91,601.0 | 91,101.3 | 1.01× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 3,140.1 | 3,120.1 | 1.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 77,034.3 | 76,401.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,409.6 | 4,366.7 | 1.01× faster |
| cos | 1,024 elements | 4,229.0 | 4,187.8 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,085.9 | 11,957.3 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,151.2 | 15,978.2 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,414.3 | 4,362.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,879.9 | 8,772.8 | 1.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 26,267.3 | 25,933.7 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,481.0 | 4,419.1 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.5 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,143.0 | 11,957.3 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 19,600.3 | 19,300.3 | 1.02× faster |
| sinh | 1,024 elements | 6,439.1 | 6,339.1 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,600.0 | 1.02× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 92,501.3 | 91,001.3 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,157.3 | 11,957.3 | 1.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 92,668.0 | 91,134.3 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,033.7 | 19,700.3 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 11,123.7 | 10,933.9 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Array method: tolist | 3 elements | 127.8 | 125.3 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 10,331.2 | 10,119.9 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,538.2 | 4,442.9 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,900.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,462.0 | 4,366.7 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,323.4 | 7,166.4 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,133.7 | 19,700.3 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 19,700.3 | 19,267.0 | 1.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,300.0 | 10,071.6 | 1.02× faster |
| arcsinh | 1,024 elements | 6,868.6 | 6,716.1 | 1.02× faster |
| log10 | 1,024 elements | 5,268.6 | 5,143.3 | 1.02× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 509,240.3 | 496,640.3 | 1.03× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 93,401.3 | 91,034.7 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,700.1 | 7,497.1 | 1.03× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 8,425.1 | 8,200.1 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,770.4 | 6,586.9 | 1.03× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 15,766.7 | 15,333.7 | 1.03× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,490.3 | 1,448.5 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,071.9 | 10,759.2 | 1.03× faster |
| expm1 | 1,024 elements | 3,812.3 | 3,702.3 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,500.1 | 4,366.8 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,700.5 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,226.6 | 6,035.3 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 12,600.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,833.4 | 3,714.3 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,865.6 | 5,675.3 | 1.03× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 13,989.7 | 13,525.2 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,662.9 | 7,404.1 | 1.03× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 8,475.1 | 8,187.6 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,603.9 | 9,273.6 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,150.5 | 9,800.0 | 1.04× faster |
| log1p | 1,024 elements | 4,997.6 | 4,822.8 | 1.04× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,300.3 | 29,233.7 | 1.04× faster |
| arcsin | 1,024 elements | 4,121.1 | 3,975.6 | 1.04× faster |
| arctan | 1,024 elements | 3,438.5 | 3,316.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,041.6 | 81,055.9 | 1.04× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,822.8 | 1,757.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 11,900.0 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,467.0 | 29,300.7 | 1.04× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 30,434.0 | 29,267.0 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,527.6 | 9,158.6 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,235.6 | 5,028.3 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,532.1 | 5,309.6 | 1.04× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,359.9 | 27,141.8 | 1.04× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,823.6 | 7,484.6 | 1.05× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,939.5 | 1,854.3 | 1.05× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,949.8 | 1,864.0 | 1.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,050.0 | 1.05× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,451.1 | 6,148.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,499.5 | 68,993.7 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,400.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,566.7 | 4,333.4 | 1.05× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,162.6 | 5,837.6 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 218.9 | 207.1 | 1.06× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,838.8 | 1,738.3 | 1.06× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,175.1 | 5,837.5 | 1.06× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,883.6 | 5,547.6 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,100.5 | 11,400.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,657.2 | 4,385.8 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 111.5 | 105.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,614.4 | 4,338.1 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,149.6 | 5,773.6 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,410.6 | 6,015.1 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 11,900.0 | 1.07× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,314.1 | 4,041.5 | 1.07× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 23,533.3 | 22,033.7 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,297.0 | 10,570.1 | 1.07× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 40,900.7 | 38,133.7 | 1.07× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,351.1 | 4,053.6 | 1.07× faster |
| sin | 1,024 elements | 3,969.3 | 3,687.7 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,033.7 | 22,300.3 | 1.08× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 11,000.0 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 2,240.1 | 2,070.0 | 1.08× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,667.3 | 37,500.3 | 1.08× faster |
| tan | 1,024 elements | 4,426.8 | 4,080.9 | 1.08× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,987.5 | 1,827.0 | 1.09× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 25,233.7 | 23,166.7 | 1.09× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 838,550.8 | 768,270.0 | 1.09× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 23,300.2 | 21,340.4 | 1.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,653,261.2 | 1,511,979.6 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,711.0 | 65,352.9 | 1.10× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 89,301.3 | 81,334.3 | 1.10× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,857.4 | 10,785.9 | 1.10× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,347.7 | 3,928.6 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 90,001.3 | 81,267.7 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,414.3 | 3,985.8 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 894,971.6 | 807,990.4 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.9 | 87.4 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 30,267.0 | 27,267.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 26,067.0 | 23,467.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,101.3 | 80,167.7 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,167.7 | 80,101.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 30,367.0 | 27,267.0 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 955,732.2 | 857,971.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,871.7 | 10,657.3 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,267.7 | 80,067.7 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 30,367.3 | 27,233.7 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 89,268.0 | 80,001.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 30,467.0 | 27,300.3 | 1.12× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,196.5 | 1,964.8 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 30,500.3 | 27,267.3 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 11,943.0 | 10,671.6 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,914.4 | 10,643.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 30,500.3 | 27,233.7 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,957.3 | 10,657.3 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 30,567.0 | 27,233.7 | 1.12× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,854.0 | 2,540.5 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,622.6 | 52,162.7 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,490.5 | 3,995.3 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 40,934.0 | 36,367.3 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,419.1 | 3,923.9 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 30,734.0 | 27,233.7 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,014.4 | 10,628.7 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 111.5 | 98.5 | 1.13× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,904.0 | 2,564.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 183.8 | 162.3 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,057.3 | 10,628.7 | 1.13× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,700.1 | 4,136.4 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.3 | 201.8 | 1.14× faster |
| power | 1,024 elements | 6,824.7 | 6,001.9 | 1.14× faster |
| pow | 1,024 elements | 6,828.1 | 6,004.5 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 91,467.7 | 80,334.7 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,143.0 | 10,614.4 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,128.9 | 10,585.9 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 89,001.3 | 77,667.7 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,547.7 | 3,962.0 | 1.15× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,772.7 | 4,154.6 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,485.8 | 3,900.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,390.6 | 3,814.3 | 1.15× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,353.5 | 1,174.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 393.8 | 341.0 | 1.15× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,136.0 | 1,849.5 | 1.15× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 300,063.8 | 259,563.2 | 1.16× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 52,467.3 | 45,367.3 | 1.16× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 488,126.2 | 421,665.4 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,034.7 | 81,168.0 | 1.16× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,958.1 | 4,276.1 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 93,634.7 | 80,734.7 | 1.16× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,312.6 | 8,025.1 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,062.0 | 2,638.1 | 1.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 30,300.3 | 26,100.3 | 1.16× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,325.1 | 8,025.1 | 1.16× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 480,346.2 | 412,425.2 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,131.2 | 8,692.9 | 1.17× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 395.8 | 339.5 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,900.1 | 10,200.1 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,057.2 | 2,619.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 89,434.7 | 76,601.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,434.7 | 80,801.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,414.4 | 3,776.2 | 1.17× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,350.1 | 7,987.6 | 1.17× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 950,232.2 | 810,890.4 | 1.17× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 340.0 | 290.0 | 1.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 44,200.7 | 37,634.0 | 1.17× faster |
| Array method: transpose | 3 elements | 188.0 | 159.8 | 1.18× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 11,971.6 | 10,171.6 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 272.1 | 231.1 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,282.8 | 1,089.5 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,652.4 | 3,938.1 | 1.18× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,437.6 | 7,987.5 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,585.8 | 3,881.0 | 1.18× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,600.7 | 32,567.0 | 1.19× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,040.3 | 16,905.3 | 1.19× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 40,700.7 | 34,300.3 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,057.4 | 10,157.3 | 1.19× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 237,623.2 | 200,102.6 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 119.8 | 1.19× faster |
| log2 | 1,024 elements | 3,604.0 | 3,028.3 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,100.7 | 37,033.7 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 52,234.0 | 43,767.3 | 1.19× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 46,634.0 | 39,067.0 | 1.19× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,155.6 | 6,805.1 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,260.8 | 4,361.8 | 1.21× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,967.3 | 43,067.3 | 1.21× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,528.6 | 3,747.7 | 1.21× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,541.6 | 8,723.1 | 1.21× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 42,967.0 | 35,500.3 | 1.21× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 43,267.3 | 35,700.3 | 1.21× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 976,512.6 | 805,690.4 | 1.21× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 11,201.6 | 9,229.6 | 1.21× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 30,029.4 | 24,736.3 | 1.21× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 175.4 | 143.4 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,209.6 | 2,619.1 | 1.23× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 237,603.0 | 193,822.4 | 1.23× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 431.8 | 351.5 | 1.23× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 420.0 | 341.8 | 1.23× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,218.3 | 5,872.8 | 1.23× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,227.4 | 5,872.7 | 1.23× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,694.1 | 3,814.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,185.8 | 2,585.8 | 1.23× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,733.6 | 3,839.5 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 127.0 | 103.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 51,934.0 | 42,034.0 | 1.24× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,352.3 | 1,093.9 | 1.24× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 4,437.5 | 3,587.5 | 1.24× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,209.2 | 5,827.3 | 1.24× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,050.5 | 1.24× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,609.6 | 3,719.1 | 1.24× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 52,067.3 | 41,934.0 | 1.24× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 213.0 | 171.5 | 1.24× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 259,770.0 | 209,036.3 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,218.3 | 5,800.1 | 1.24× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 42,667.3 | 34,267.3 | 1.25× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,261.8 | 4,219.6 | 1.25× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,109.5 | 1,689.0 | 1.25× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 391.3 | 312.8 | 1.25× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 255,970.3 | 204,569.3 | 1.25× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 897,571.4 | 716,809.2 | 1.25× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 369.0 | 293.5 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 51,634.0 | 41,067.3 | 1.26× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 318.0 | 252.8 | 1.26× faster |
| log | 1,024 elements | 3,655.0 | 2,901.5 | 1.26× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,435.4 | 1,138.5 | 1.26× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 428.8 | 340.0 | 1.26× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 4,437.6 | 3,512.6 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 382.0 | 301.3 | 1.27× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 255,937.0 | 201,736.0 | 1.27× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,346.6 | 7,364.6 | 1.27× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,766.0 | 2,176.5 | 1.27× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 50,034.0 | 39,334.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 321.5 | 252.3 | 1.27× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,253.3 | 12,685.2 | 1.28× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,672.8 | 5,981.9 | 1.28× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,949.0 | 2,296.0 | 1.28× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 5,625.0 | 4,375.0 | 1.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,435.4 | 1,115.4 | 1.29× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 58,567.3 | 45,434.0 | 1.29× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 7,700.1 | 5,972.8 | 1.29× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,390.1 | 7,274.6 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,000.7 | 35,600.7 | 1.29× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 428.5 | 331.5 | 1.29× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,338.5 | 1,035.4 | 1.29× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 58,201.0 | 44,867.3 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 5,600.0 | 4,312.5 | 1.30× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,175.1 | 4,750.1 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,738.1 | 2,104.8 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 15,500.0 | 11,900.0 | 1.30× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,187.6 | 4,750.1 | 1.30× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,709.2 | 5,909.2 | 1.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 57,834.0 | 44,234.0 | 1.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 15,533.7 | 11,866.7 | 1.31× faster |
| Array method: ravel | 1,024 elements | 112.7 | 86.1 | 1.31× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 64,801.0 | 49,500.7 | 1.31× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,224.5 | 1,697.5 | 1.31× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,401.0 | 47,534.0 | 1.31× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,401.0 | 47,534.0 | 1.31× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 256,937.0 | 195,469.3 | 1.31× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 325.8 | 247.8 | 1.31× faster |
| Array method: ravel | 3 elements | 113.1 | 86.0 | 1.32× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 417.5 | 317.3 | 1.32× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 32,867.3 | 24,967.0 | 1.32× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 49,700.7 | 37,633.7 | 1.32× faster |
| Array method: reshape | 3 elements | 175.0 | 132.4 | 1.32× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 257,963.4 | 194,702.4 | 1.32× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,212.6 | 4,687.6 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,809.2 | 5,891.0 | 1.33× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 32,967.0 | 24,867.0 | 1.33× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,087.6 | 6,850.1 | 1.33× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,560.0 | 1,175.4 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,000.0 | 1.33× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 203.0 | 152.5 | 1.33× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,262.6 | 4,700.0 | 1.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,728.6 | 2,047.7 | 1.33× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,150.1 | 6,862.6 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 8,963.7 | 6,718.3 | 1.33× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 416.8 | 310.8 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 726.3 | 541.5 | 1.34× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,367.7 | 46,467.4 | 1.34× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,434.3 | 46,500.7 | 1.34× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 5,066.7 | 3,766.7 | 1.35× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 26,437.9 | 19,650.3 | 1.35× faster |
| exp | 1,024 elements | 3,155.3 | 2,344.8 | 1.35× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,137.6 | 6,775.1 | 1.35× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 259,623.4 | 192,482.6 | 1.35× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 304.0 | 225.3 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,163.8 | 861.8 | 1.35× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,200.1 | 6,812.6 | 1.35× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 3,672.8 | 2,718.2 | 1.35× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 12,515.7 | 9,252.4 | 1.35× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 64,800.7 | 47,900.7 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,081.9 | 6,709.2 | 1.35× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,009.3 | 6,645.5 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| Arguments: empty dtype | 8 × 3, int64 | 201.0 | 148.0 | 1.36× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,587.6 | 3,376.1 | 1.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,564.6 | 1,149.2 | 1.36× faster |
| zeros | 1,024 elements | 233.5 | 171.3 | 1.36× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,267.3 | 47,834.0 | 1.36× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,167.6 | 47,734.0 | 1.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,504.6 | 1,100.0 | 1.37× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 350.0 | 255.0 | 1.37× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 27,037.9 | 19,687.8 | 1.37× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,518.3 | 4,745.5 | 1.37× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 39,067.0 | 28,433.7 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,554.6 | 4,763.7 | 1.38× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 27,012.7 | 19,625.3 | 1.38× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,154.6 | 6,645.5 | 1.38× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 962,172.4 | 698,308.8 | 1.38× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 291.0 | 211.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,453.2 | 1,050.2 | 1.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 92,867.7 | 67,100.7 | 1.38× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 292.8 | 210.8 | 1.39× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,491.0 | 4,672.8 | 1.39× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,833.7 | 23,633.7 | 1.39× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,667.3 | 23,500.3 | 1.39× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,718.2 | 3,391.0 | 1.39× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,733.7 | 27,800.3 | 1.39× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,200.3 | 28,133.7 | 1.39× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 9,737.6 | 6,987.6 | 1.39× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,234.3 | 45,367.3 | 1.39× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 976,772.6 | 700,749.0 | 1.39× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,369.1 | 4,566.1 | 1.39× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,802.9 | 4,871.8 | 1.40× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 9,762.6 | 6,987.6 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,900.0 | 2,073.9 | 1.40× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 6,972.8 | 4,981.8 | 1.40× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 7,354.6 | 5,254.5 | 1.40× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,234.0 | 45,167.3 | 1.40× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 38,934.0 | 27,800.3 | 1.40× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,726.9 | 4,797.6 | 1.40× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,467.7 | 46,667.4 | 1.40× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,700.1 | 2,636.4 | 1.40× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,508.1 | 7,483.1 | 1.40× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 87,868.0 | 62,534.0 | 1.41× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 5,200.0 | 3,700.3 | 1.41× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,501.0 | 45,167.3 | 1.41× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,534.3 | 46,600.7 | 1.41× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 87,801.3 | 62,367.3 | 1.41× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 277,763.6 | 197,162.4 | 1.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,930.8 | 2,077.0 | 1.41× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 320.5 | 227.0 | 1.41× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,762.6 | 6,912.5 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,409.2 | 4,536.4 | 1.41× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 88,134.7 | 62,367.3 | 1.41× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,634.3 | 45,000.7 | 1.41× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 277,183.6 | 195,662.6 | 1.42× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,954.6 | 4,909.2 | 1.42× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 64,000.7 | 45,167.3 | 1.42× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,537.6 | 6,025.1 | 1.42× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,468,858.8 | 1,036,333.4 | 1.42× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,645.6 | 6,800.1 | 1.42× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,394.1 | 4,507.1 | 1.42× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,775.1 | 6,887.6 | 1.42× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,009.2 | 4,936.5 | 1.42× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 35,634.0 | 25,067.0 | 1.42× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 35,700.3 | 25,100.3 | 1.42× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,334.0 | 22,733.3 | 1.42× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 88,234.3 | 61,867.4 | 1.43× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 147,602.0 | 103,368.3 | 1.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,904.7 | 2,033.9 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,537.6 | 5,962.5 | 1.43× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 63,867.7 | 44,600.7 | 1.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,981.9 | 4,872.8 | 1.43× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,454.6 | 4,500.1 | 1.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,910.8 | 2,029.3 | 1.43× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,427.4 | 4,472.7 | 1.44× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 9,654.7 | 6,718.3 | 1.44× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,900.7 | 25,667.0 | 1.44× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 147,335.3 | 102,435.0 | 1.44× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,827.4 | 4,745.5 | 1.44× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 147,535.3 | 102,501.3 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,018.3 | 4,872.8 | 1.44× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 287,703.8 | 199,662.6 | 1.44× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 13,018.3 | 9,027.4 | 1.44× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,400.3 | 22,467.0 | 1.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,504.6 | 1,043.1 | 1.44× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,930.8 | 2,027.7 | 1.45× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,045,813.4 | 723,109.2 | 1.45× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 65,467.3 | 45,200.7 | 1.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,960.0 | 2,043.1 | 1.45× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,663.8 | 6,663.7 | 1.45× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,800.7 | 25,367.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 89,667.7 | 61,800.7 | 1.45× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 296,870.7 | 204,469.3 | 1.45× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,512.6 | 5,862.6 | 1.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,595.3 | 5,228.7 | 1.45× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 730,449.4 | 502,526.4 | 1.45× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,667.0 | 24,533.7 | 1.45× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,691.1 | 6,663.7 | 1.45× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 480,065.4 | 330,098.5 | 1.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 2,969.3 | 2,041.6 | 1.45× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 96,834.3 | 66,567.7 | 1.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 476,465.3 | 327,425.5 | 1.46× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 97,201.3 | 66,734.0 | 1.46× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 282,303.6 | 193,562.4 | 1.46× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,017.0 | 10,966.8 | 1.46× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 148,335.3 | 101,534.7 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,538.2 | 5,157.2 | 1.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,992.4 | 2,046.2 | 1.46× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 7,527.4 | 5,145.5 | 1.46× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 296,804.0 | 202,869.3 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,236.5 | 9,036.5 | 1.46× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 288.3 | 196.8 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,147.7 | 2,147.6 | 1.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,488.0 | 1,696.0 | 1.47× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,475.1 | 5,775.1 | 1.47× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,872.8 | 4,681.8 | 1.47× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 13,282.0 | 9,045.5 | 1.47× faster |
| arange: bool | 1 elements | 201.3 | 137.0 | 1.47× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,127.5 | 8,936.5 | 1.47× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,400.3 | 21,367.0 | 1.47× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,487.6 | 5,775.1 | 1.47× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 180,282.2 | 122,661.6 | 1.47× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,525.1 | 5,800.1 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,462.0 | 5,076.3 | 1.47× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,512.6 | 5,787.6 | 1.47× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,333.7 | 21,300.3 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,017.0 | 2,050.8 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,015.4 | 2,049.3 | 1.47× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,300.3 | 21,267.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,481.1 | 5,081.0 | 1.47× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,733.7 | 10,683.5 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,476.3 | 5,076.3 | 1.47× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,053,193.6 | 714,869.2 | 1.47× faster |
| empty | 1,024 elements | 153.2 | 104.0 | 1.47× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,857.5 | 1,937.5 | 1.47× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,367.0 | 21,267.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,657.3 | 5,185.8 | 1.48× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 70,634.3 | 47,800.7 | 1.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,236.5 | 8,954.6 | 1.48× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 476,902.4 | 322,469.1 | 1.48× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 36,334.0 | 24,567.0 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,581.1 | 5,123.9 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,714.4 | 5,209.6 | 1.48× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,700.2 | 7,900.0 | 1.48× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,334.3 | 42,067.0 | 1.48× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,683.5 | 7,883.5 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,595.3 | 5,123.9 | 1.48× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,666.8 | 7,866.8 | 1.48× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,033.7 | 12,833.5 | 1.48× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 296,070.7 | 199,602.7 | 1.48× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 98,568.0 | 66,401.0 | 1.48× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 7,318.3 | 4,927.3 | 1.49× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,467.7 | 42,000.7 | 1.49× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,700.2 | 7,866.7 | 1.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,012.8 | 12,775.1 | 1.49× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,300.2 | 8,936.5 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,633.5 | 5,123.9 | 1.49× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,754.6 | 3,190.9 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 18,787.8 | 12,600.2 | 1.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,634.3 | 64,134.3 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 18,812.8 | 12,612.6 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 18,800.3 | 12,600.1 | 1.49× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,050.3 | 13,433.5 | 1.49× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 296,270.7 | 198,402.7 | 1.49× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 70,467.7 | 47,167.3 | 1.49× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,050.3 | 12,725.2 | 1.50× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,917.0 | 11,300.2 | 1.50× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 490,363.3 | 327,415.2 | 1.50× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,916.8 | 3,950.1 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,137.8 | 12,775.3 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,134.0 | 36,800.3 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,267.3 | 36,867.0 | 1.50× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,434.0 | 41,634.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,125.3 | 12,750.2 | 1.50× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,900.2 | 10,600.2 | 1.50× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,300.7 | 41,534.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty dtype | 512 × 3, int64 | 270.0 | 180.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,262.7 | 12,837.8 | 1.50× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 70,734.3 | 47,134.0 | 1.50× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 41,474.5 | 27,635.4 | 1.50× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,367.0 | 20,900.3 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,137.7 | 12,750.2 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,200.7 | 36,767.3 | 1.50× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,333.7 | 20,867.0 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 55,467.3 | 36,933.7 | 1.50× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 145,035.3 | 96,568.0 | 1.50× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 72,201.0 | 48,067.3 | 1.50× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,300.3 | 20,833.7 | 1.50× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,300.7 | 20,833.3 | 1.50× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,345.9 | 2,891.7 | 1.50× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,718.2 | 3,136.5 | 1.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,534.3 | 36,900.3 | 1.50× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,933.3 | 3,941.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 55,667.7 | 36,967.0 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,200.3 | 12,750.1 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 55,534.3 | 36,867.3 | 1.51× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 7,518.3 | 4,991.0 | 1.51× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,367.3 | 24,133.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,634.0 | 36,900.3 | 1.51× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,138.1 | 2,076.2 | 1.51× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,925.1 | 3,916.7 | 1.51× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,916.7 | 3,908.4 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,867.3 | 36,900.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,767.3 | 36,834.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,767.3 | 36,834.0 | 1.51× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,250.2 | 12,712.6 | 1.51× faster |
| sqrt | 1,024 elements | 609.1 | 401.8 | 1.52× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 323.0 | 213.0 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,967.3 | 36,900.3 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,034.0 | 36,933.7 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,536.5 | 4,963.7 | 1.52× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,666.8 | 7,683.5 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,987.6 | 4,600.1 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,312.7 | 12,712.6 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,833.4 | 5,152.4 | 1.52× faster |
| float64 | scalar 3 | 130.0 | 85.5 | 1.52× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 25,273.8 | 16,621.7 | 1.52× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,300.1 | 6,112.5 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,738.2 | 5,085.8 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,747.8 | 5,090.5 | 1.52× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,634.0 | 24,067.0 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,572.8 | 4,972.8 | 1.52× faster |
| float64 | scalar 1,024 | 129.5 | 85.0 | 1.52× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,683.5 | 7,666.8 | 1.52× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,683.5 | 7,666.7 | 1.52× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,871.5 | 2,538.1 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,950.0 | 4,550.1 | 1.53× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,118,754.4 | 732,229.4 | 1.53× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,842.9 | 2,514.3 | 1.53× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,700.2 | 7,650.0 | 1.53× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 89,434.3 | 58,467.3 | 1.53× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 18,833.7 | 12,300.2 | 1.53× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,067.0 | 20,933.7 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,975.1 | 4,550.0 | 1.53× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,857.2 | 2,514.3 | 1.53× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 19,900.3 | 12,966.8 | 1.53× faster |
| nvarray | 3 elements | 134.3 | 87.4 | 1.54× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,876.2 | 2,523.8 | 1.54× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,495.9 | 2,275.0 | 1.54× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,908.4 | 3,841.8 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,000.1 | 4,550.0 | 1.54× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 7,972.8 | 5,181.9 | 1.54× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,925.1 | 3,850.0 | 1.54× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,925.1 | 3,850.0 | 1.54× faster |
| arange: bool | 2 elements | 211.3 | 137.3 | 1.54× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,375.0 | 2,841.7 | 1.54× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,957.0 | 1,919.5 | 1.54× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 8,138.6 | 5,282.1 | 1.54× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 14,527.5 | 9,427.5 | 1.54× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,933.4 | 3,850.0 | 1.54× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,200.3 | 17,633.7 | 1.54× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,019.6 | 6,493.6 | 1.54× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 600,787.6 | 389,125.0 | 1.54× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,067.0 | 20,767.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,103.1 | 2,009.2 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,646.2 | 1,064.6 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,732.1 | 1,119.9 | 1.55× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 280.7 | 181.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,123.1 | 2,018.5 | 1.55× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 310.0 | 1.55× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,282.6 | 5,347.6 | 1.55× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 26,762.9 | 17,275.1 | 1.55× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 310.0 | 200.0 | 1.55× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 144,635.3 | 93,268.0 | 1.55× faster |
| empty | 3 elements | 124.3 | 80.1 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,900.2 | 12,812.6 | 1.55× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,133.7 | 17,467.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,126.2 | 2,010.8 | 1.55× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 433,905.6 | 278,863.6 | 1.56× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,109.1 | 3,281.9 | 1.56× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,133.7 | 17,400.3 | 1.56× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 294.8 | 189.0 | 1.56× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,267.0 | 17,467.0 | 1.56× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 26,962.9 | 17,262.7 | 1.56× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,545.9 | 2,266.7 | 1.56× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 167,469.7 | 107,020.1 | 1.56× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,650.2 | 10,000.2 | 1.56× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 296.3 | 189.3 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,304.8 | 2,109.6 | 1.57× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,643.6 | 6,793.1 | 1.57× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,516.7 | 2,241.7 | 1.57× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,650.0 | 2,962.5 | 1.57× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,183.1 | 105,776.9 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,545.9 | 2,891.7 | 1.57× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 170,067.7 | 108,125.1 | 1.57× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 130,335.0 | 82,834.3 | 1.57× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 173,002.2 | 109,941.6 | 1.57× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 16,450.3 | 10,450.2 | 1.57× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,838.1 | 2,438.1 | 1.57× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 15,773.0 | 10,009.2 | 1.58× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,337.6 | 5,925.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,075.1 | 4,487.6 | 1.58× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,325.1 | 5,912.6 | 1.58× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,575.0 | 2,266.7 | 1.58× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 88,401.0 | 56,000.7 | 1.58× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,601.0 | 51,667.3 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,727.4 | 1,093.4 | 1.58× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,972.9 | 9,472.9 | 1.58× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,734.0 | 20,067.0 | 1.58× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,052.5 | 2,562.0 | 1.58× faster |
| arange: integer step float dtype | 576 elements | 497.3 | 314.3 | 1.58× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,828.6 | 2,419.0 | 1.58× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,866.7 | 2,442.9 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,087.5 | 4,475.1 | 1.58× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,565.6 | 3,510.5 | 1.59× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,800.3 | 20,033.7 | 1.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,475.0 | 2,187.5 | 1.59× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,375.1 | 5,900.0 | 1.59× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,133.7 | 17,067.0 | 1.59× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,133.7 | 17,066.7 | 1.59× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,500.0 | 2,200.0 | 1.59× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,100.3 | 17,033.7 | 1.59× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 16,733.5 | 10,516.8 | 1.59× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,866.7 | 2,428.6 | 1.59× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,450.1 | 4,050.1 | 1.59× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,133.7 | 17,033.7 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,200.0 | 4,512.6 | 1.60× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,375.1 | 5,875.0 | 1.60× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,028.6 | 2,519.1 | 1.60× faster |
| zeros | 3 elements | 129.1 | 80.7 | 1.60× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,166.8 | 8,850.2 | 1.60× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,508.4 | 2,191.7 | 1.60× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,650.6 | 5,403.6 | 1.60× faster |
| sinh | 3 elements | 258.3 | 161.3 | 1.60× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,094.1 | 4,426.6 | 1.60× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,166.8 | 8,833.5 | 1.60× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,020.1 | 5,618.8 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,367.7 | 51,900.7 | 1.61× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,767.0 | 19,767.0 | 1.61× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 762,969.8 | 474,546.2 | 1.61× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,733.7 | 19,733.7 | 1.61× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,520.9 | 2,187.5 | 1.61× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,145.1 | 4,437.6 | 1.61× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 432,845.6 | 268,823.4 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 7,200.0 | 1.61× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.5 | 206.8 | 1.61× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 83,367.7 | 51,600.7 | 1.62× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,450.1 | 3,991.7 | 1.62× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,025.1 | 6,200.1 | 1.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 16,082.0 | 9,936.5 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,276.2 | 2,023.9 | 1.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 7,100.0 | 1.62× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 130,768.7 | 80,734.3 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,212.6 | 4,450.1 | 1.62× faster |
| nvarray | 1,024 elements | 230.7 | 142.2 | 1.62× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,770.9 | 2,320.9 | 1.62× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,494.2 | 8,304.1 | 1.62× faster |
| iterable | 3 elements | 112.5 | 69.0 | 1.63× faster |
| sin out **Below 2.0×** | 8 elements | 310.0 | 190.0 | 1.63× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 84,334.3 | 51,667.4 | 1.63× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,245.6 | 8,109.2 | 1.63× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,954.4 | 1,807.0 | 1.63× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 284.5 | 174.0 | 1.64× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 16,667.0 | 10,183.5 | 1.64× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,425.1 | 3,925.1 | 1.64× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 130,268.3 | 79,501.0 | 1.64× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,433.4 | 3,925.1 | 1.64× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,485.1 | 4,565.1 | 1.64× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,150.2 | 8,616.7 | 1.64× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,038.1 | 2,457.2 | 1.64× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,023.9 | 2,447.7 | 1.64× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,230.1 | 4,396.6 | 1.64× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,309.3 | 8,091.0 | 1.64× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 134,002.0 | 81,367.7 | 1.65× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,167.0 | 8,600.0 | 1.65× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,920.1 | 3,590.1 | 1.65× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,336.5 | 8,081.9 | 1.65× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,393.1 | 4,476.6 | 1.65× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,100.3 | 12,166.7 | 1.65× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 169,383.4 | 102,512.1 | 1.65× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,759.1 | 4,692.1 | 1.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,641.6 | 992.3 | 1.65× faster |
| arcsinh | 3 elements | 259.0 | 156.5 | 1.65× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,372.9 | 8,072.8 | 1.66× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,629.2 | 2,791.7 | 1.66× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.5 | 187.3 | 1.66× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,282.0 | 8,009.2 | 1.66× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 217,662.8 | 131,221.8 | 1.66× faster |
| log10 | 3 elements | 246.8 | 148.8 | 1.66× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,037.6 | 6,050.0 | 1.66× faster |
| iterable | 1,024 elements | 113.2 | 68.3 | 1.66× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,327.5 | 8,018.3 | 1.66× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 270.8 | 162.8 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 86,834.3 | 52,100.7 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,200.1 | 4,318.3 | 1.67× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,354.7 | 8,000.1 | 1.67× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 290.3 | 173.8 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 297.8 | 178.0 | 1.67× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,953.2 | 5,349.3 | 1.67× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 448,885.6 | 268,043.4 | 1.67× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,588.1 | 2,734.5 | 1.68× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 5,131.6 | 3,052.7 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 320.0 | 190.3 | 1.68× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,472.9 | 8,009.2 | 1.68× faster |
| arcsin | 3 elements | 244.0 | 145.0 | 1.68× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 324,704.2 | 192,902.4 | 1.68× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,937.2 | 5,308.3 | 1.68× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,205.3 | 1,308.8 | 1.68× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,924.6 | 1,733.4 | 1.69× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,245.5 | 4,291.0 | 1.69× faster |
| log1p | 3 elements | 247.0 | 146.3 | 1.69× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,037.6 | 5,937.6 | 1.69× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,025.1 | 5,925.1 | 1.69× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,829.2 | 2,262.5 | 1.69× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 5,210.6 | 3,077.2 | 1.69× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 88,101.0 | 52,000.7 | 1.69× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,741.7 | 2,208.4 | 1.69× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,405.6 | 4,368.1 | 1.70× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,426.8 | 13,224.7 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,802.0 | 1,652.0 | 1.70× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,133.7 | 11,867.0 | 1.70× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 313,704.0 | 184,802.4 | 1.70× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,704.6 | 3,949.1 | 1.70× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 936,392.0 | 551,467.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 35,767.3 | 21,000.3 | 1.70× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,705.0 | 1,000.0 | 1.70× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,263.7 | 4,254.6 | 1.71× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,775.0 | 2,208.4 | 1.71× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,600.3 | 6,200.3 | 1.71× faster |
| expm1 | 3 elements | 246.3 | 144.0 | 1.71× faster |
| arctan | 3 elements | 241.0 | 140.8 | 1.71× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,432,518.2 | 836,070.8 | 1.71× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 313.3 | 182.8 | 1.71× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,983.0 | 1,740.3 | 1.71× faster |
| exp | 3 elements | 238.3 | 138.7 | 1.72× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,191.7 | 1,858.4 | 1.72× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,980.7 | 1,733.4 | 1.72× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,652,294.2 | 1,541,140.0 | 1.72× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,163.2 | 2,996.5 | 1.72× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 248,547.6 | 144,202.5 | 1.72× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,976.3 | 1,146.0 | 1.72× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,287.5 | 1,325.0 | 1.73× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,345.5 | 4,254.5 | 1.73× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,271.5 | 1,314.5 | 1.73× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 72,734.3 | 42,067.3 | 1.73× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,699.7 | 9,078.6 | 1.73× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 765,009.8 | 442,145.6 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,114.3 | 4,111.6 | 1.73× faster |
| Array method: flatten | 3 elements | 185.1 | 106.9 | 1.73× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 317,984.2 | 183,502.4 | 1.73× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,229.2 | 1,862.5 | 1.73× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,578.4 | 109,304.2 | 1.73× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 320.0 | 184.5 | 1.73× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,345,617.2 | 775,670.0 | 1.73× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,902.5 | 5,131.7 | 1.73× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,212.5 | 1,850.0 | 1.74× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 5,324.6 | 3,061.5 | 1.74× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,825.1 | 2,773.0 | 1.74× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,163.3 | 1,817.5 | 1.74× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,584.1 | 2,633.5 | 1.74× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,637.5 | 2,662.5 | 1.74× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 46,063.2 | 26,443.9 | 1.74× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 143,968.7 | 82,634.7 | 1.74× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 252,975.0 | 145,081.9 | 1.74× faster |
| log2 | 3 elements | 240.8 | 138.0 | 1.74× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,411.7 | 108,965.9 | 1.75× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,220.9 | 1,841.7 | 1.75× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 140,468.7 | 80,301.3 | 1.75× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,458.4 | 2,545.9 | 1.75× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,566.7 | 6,033.7 | 1.75× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 143,835.0 | 82,101.0 | 1.75× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,355,997.4 | 773,970.0 | 1.75× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,035.5 | 1,161.5 | 1.75× faster |
| log | 3 elements | 244.5 | 139.5 | 1.75× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 747,609.6 | 426,445.6 | 1.75× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 336.3 | 191.8 | 1.75× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 264,386.8 | 150,669.4 | 1.75× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 38,733.7 | 22,067.0 | 1.76× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 191,780.5 | 109,111.9 | 1.76× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,450.0 | 2,529.2 | 1.76× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,888.5 | 1,073.3 | 1.76× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 328,164.2 | 186,402.4 | 1.76× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 34,900.7 | 19,800.3 | 1.76× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,012.9 | 15,312.8 | 1.76× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,112.8 | 1,197.5 | 1.76× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,660,274.4 | 1,507,379.4 | 1.76× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,900.0 | 1,642.1 | 1.77× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 375.3 | 212.3 | 1.77× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,087.9 | 15,312.6 | 1.77× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,700.3 | 20,167.0 | 1.77× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 27,050.2 | 15,250.3 | 1.77× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 272,443.6 | 153,582.0 | 1.77× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,172.4 | 106,576.6 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,400.0 | 1,350.0 | 1.78× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,908.8 | 1,073.7 | 1.78× faster |
| sqrt out **Below 2.0×** | 8 elements | 285.0 | 160.0 | 1.78× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,100.3 | 19,700.3 | 1.78× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,535.1 | 1,422.8 | 1.78× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 143,435.3 | 80,434.3 | 1.78× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,503.6 | 4,765.6 | 1.78× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 27,225.3 | 15,237.8 | 1.79× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,133.7 | 21,900.3 | 1.79× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 359.0 | 200.8 | 1.79× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 45,865.7 | 25,646.9 | 1.79× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 252.3 | 141.0 | 1.79× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 863,371.0 | 482,506.2 | 1.79× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 853,530.8 | 476,986.2 | 1.79× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,078.8 | 3,951.6 | 1.79× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,203.6 | 1,787.7 | 1.79× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,036.5 | 1,136.4 | 1.79× faster |
| Array method: copy | 1,024 elements | 338.1 | 188.5 | 1.79× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,054.3 | 3,930.6 | 1.79× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 38,700.3 | 21,533.7 | 1.80× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,229.2 | 1,239.6 | 1.80× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,291.7 | 1,829.2 | 1.80× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 350.5 | 194.8 | 1.80× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 373.5 | 207.5 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,021.6 | 3,899.3 | 1.80× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,733.3 | 3,183.5 | 1.80× faster |
| Column-major output: add | 16 × 8, float64, transposed | 355.3 | 197.3 | 1.80× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,140.4 | 2,852.7 | 1.80× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 834,350.6 | 462,545.8 | 1.80× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,442.6 | 3,015.5 | 1.80× faster |
| Column-major output: less | 16 × 8, float64, transposed | 364.8 | 202.0 | 1.81× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 328,664.2 | 182,002.4 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,898.5 | 1,604.6 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,921.6 | 1,617.0 | 1.81× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 73,001.0 | 40,367.3 | 1.81× faster |
| Column-major output: square | 16 × 8, float64, transposed | 348.0 | 192.3 | 1.81× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 350.8 | 193.7 | 1.81× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 2,466.7 | 1,362.5 | 1.81× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 356.8 | 197.0 | 1.81× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,908.0 | 1,604.0 | 1.81× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 345.0 | 190.3 | 1.81× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,493.6 | 3,029.0 | 1.81× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 41,148.5 | 22,647.3 | 1.82× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,892.3 | 2,141.3 | 1.82× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 245,276.8 | 134,915.9 | 1.82× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,088.0 | 1,148.5 | 1.82× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 357.3 | 196.5 | 1.82× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,229.9 | 1,226.3 | 1.82× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,063.0 | 1,134.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.4 | 527.4 | 1.82× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,275.0 | 1,800.0 | 1.82× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,166.3 | 1,738.5 | 1.82× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 365.0 | 200.3 | 1.82× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,275.0 | 1,795.9 | 1.82× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,805,483.2 | 989,432.8 | 1.82× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,500.7 | 21,633.7 | 1.83× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,229.2 | 1,218.8 | 1.83× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,055.6 | 2,213.8 | 1.83× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 43,433.7 | 23,700.3 | 1.83× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,262.5 | 1,779.2 | 1.83× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 188,204.9 | 102,467.6 | 1.84× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 355.0 | 193.3 | 1.84× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,233.4 | 1,214.6 | 1.84× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,302,036.8 | 708,069.2 | 1.84× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,300.0 | 1,250.0 | 1.84× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 357.5 | 194.3 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,910.8 | 1,581.6 | 1.84× faster |
| Column-major output: add | 16 × 8, int64, transposed | 360.0 | 195.0 | 1.85× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,106.6 | 2,766.0 | 1.85× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 258,363.2 | 139,941.8 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 501.8 | 271.8 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,923.1 | 1,583.1 | 1.85× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,296.6 | 2,868.5 | 1.85× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 332.5 | 180.0 | 1.85× faster |
| Arguments: empty like shape | 8 × 3, float64 | 293.8 | 159.0 | 1.85× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,256.3 | 1,220.9 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 448.3 | 242.5 | 1.85× faster |
| Array method: copy | 3 elements | 174.0 | 94.1 | 1.85× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,077.8 | 2,203.8 | 1.85× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 187,440.9 | 101,258.6 | 1.85× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 346.3 | 187.0 | 1.85× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 331.0 | 178.8 | 1.85× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 495.3 | 267.3 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 483.7 | 261.0 | 1.85× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 259,143.4 | 139,801.8 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,972.3 | 1,603.1 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,970.8 | 1,601.6 | 1.85× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,568.5 | 1,922.5 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.8 | 176.5 | 1.86× faster |
| frombuffer.writable | 3 elements | 191.8 | 103.2 | 1.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,173.8 | 2,784.2 | 1.86× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 499.8 | 268.8 | 1.86× faster |
| arctan2 | 3 elements | 257.6 | 138.5 | 1.86× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,161.4 | 1,161.4 | 1.86× faster |
| Array method: flatten | 1,024 elements | 351.6 | 188.8 | 1.86× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,909.3 | 2,098.0 | 1.86× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 336.5 | 180.5 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 681.6 | 365.6 | 1.86× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 348.8 | 186.8 | 1.87× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,743,702.4 | 933,012.0 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 393.0 | 210.3 | 1.87× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,900.6 | 19,733.3 | 1.87× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.3 | 183.0 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.8 | 183.8 | 1.87× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,367.8 | 11,421.1 | 1.87× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,285.3 | 11,374.1 | 1.87× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,877.0 | 3,138.2 | 1.87× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,933.7 | 19,700.3 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.87× faster |
| where(condition): 1d | 8 elements | 300.1 | 160.0 | 1.88× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.3 | 182.5 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,362.2 | 4,989.1 | 1.88× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,166.7 | 1,154.4 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,595.7 | 849.2 | 1.88× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 441,393.9 | 234,777.6 | 1.88× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,924.6 | 1,023.1 | 1.88× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,258.4 | 1,200.0 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 359.5 | 191.0 | 1.88× faster |
| isinf | 1,024 elements | 382.0 | 202.8 | 1.88× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,311,896.8 | 696,109.0 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 360.0 | 190.8 | 1.89× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,822.7 | 1,495.4 | 1.89× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,262.5 | 1,197.9 | 1.89× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,936.9 | 1,024.6 | 1.89× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,294.5 | 16,010.2 | 1.89× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,157.5 | 15,937.7 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 194.0 | 102.5 | 1.89× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 438,265.6 | 231,083.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,597.7 | 841.8 | 1.90× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,150.3 | 1,659.3 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 949.6 | 500.0 | 1.90× faster |
| true divide | 1,024 elements | 506.1 | 266.4 | 1.90× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,188.8 | 1,675.5 | 1.90× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,334.0 | 22,233.7 | 1.90× faster |
| concatenate | 1,024 elements | 760.3 | 398.5 | 1.91× faster |
| integer operator.multiply | 1,024 elements, int64 | 653.0 | 342.1 | 1.91× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,200.0 | 5,866.7 | 1.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 550.0 | 1.91× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,669.7 | 5,064.9 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 349.8 | 183.0 | 1.91× faster |
| integer multiply | 1,024 elements, int64 | 637.8 | 333.1 | 1.91× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 358.8 | 187.2 | 1.92× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,231.3 | 1,164.6 | 1.92× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,072.7 | 1,081.8 | 1.92× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 42,600.3 | 22,233.7 | 1.92× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,216.7 | 1,156.3 | 1.92× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 391.3 | 204.0 | 1.92× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,104.1 | 104,828.1 | 1.92× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,954.7 | 4,145.5 | 1.92× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,337.5 | 2,258.4 | 1.92× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,366.9 | 12,678.7 | 1.92× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,250.1 | 4,812.6 | 1.92× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,239.6 | 1,164.6 | 1.92× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,133.7 | 10,467.0 | 1.92× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,067.0 | 5,233.3 | 1.92× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,033.9 | 1,576.9 | 1.92× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 423,925.4 | 220,303.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,586.7 | 824.2 | 1.93× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,795.0 | 4,568.0 | 1.93× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,222.9 | 1,154.2 | 1.93× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 425.5 | 220.8 | 1.93× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 2,500.0 | 1,295.8 | 1.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,044.6 | 1,576.9 | 1.93× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,797.0 | 5,073.9 | 1.93× faster |
| sin | 3 elements | 218.7 | 113.2 | 1.93× faster |
| subtract | 1,024 elements | 451.2 | 233.5 | 1.93× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,980.1 | 4,646.1 | 1.93× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 2,529.2 | 1,308.3 | 1.93× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,243.8 | 1,160.4 | 1.93× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 393.5 | 203.5 | 1.93× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 412.8 | 213.3 | 1.94× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,239.6 | 1,156.3 | 1.94× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,906.2 | 983.1 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| radians | 3 elements | 224.8 | 115.9 | 1.94× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 330.0 | 170.0 | 1.94× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,572.0 | 2,868.5 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,586.0 | 816.4 | 1.94× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 1,966.7 | 1,012.3 | 1.94× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 438,460.6 | 225,397.9 | 1.95× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,731.4 | 4,487.9 | 1.95× faster |
| cos | 3 elements | 222.5 | 114.3 | 1.95× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,345.9 | 2,233.4 | 1.95× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 392.3 | 201.5 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.5 | 7,550.5 | 1.95× faster |
| divide | 1,024 elements | 493.5 | 253.3 | 1.95× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,069.7 | 3,112.4 | 1.95× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,061.8 | 3,107.5 | 1.95× faster |
| isnan | 1,024 elements | 385.0 | 197.3 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| arccos | 3 elements | 221.3 | 113.2 | 1.96× faster |
| fmin | 1,024 elements | 499.8 | 255.5 | 1.96× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,791.7 | 6,537.1 | 1.96× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,813.2 | 2,968.4 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,691.1 | 4,946.9 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 676.6 | 345.3 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,700.0 | 1.96× faster |
| concatenate | 3 elements | 406.0 | 207.0 | 1.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 1,300.0 | 1.96× faster |
| tan | 3 elements | 219.0 | 111.5 | 1.96× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 253,123.4 | 128,901.6 | 1.96× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 45,100.7 | 22,967.0 | 1.96× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 417.0 | 212.3 | 1.96× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 440,063.1 | 223,601.2 | 1.97× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 699.8 | 355.3 | 1.97× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,166.7 | 5,666.7 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 629.7 | 319.5 | 1.97× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,656.2 | 2,870.2 | 1.97× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 394.5 | 200.0 | 1.97× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,930.8 | 978.5 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 500.2 | 253.5 | 1.97× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 238,758.8 | 120,902.5 | 1.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,600.1 | 3,847.7 | 1.98× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 387.8 | 196.3 | 1.98× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,265.0 | 1,146.2 | 1.98× faster |
| empty like | 3 elements | 207.5 | 105.0 | 1.98× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,108.3 | 1,066.8 | 1.98× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 359.8 | 181.8 | 1.98× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,362.6 | 4,725.0 | 1.98× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,718.5 | 4,399.7 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 244.3 | 123.3 | 1.98× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,993.9 | 12,602.2 | 1.98× faster |
| trunc | 1,024 elements | 410.3 | 206.8 | 1.98× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,519.2 | 3,785.8 | 1.99× faster |
| integer operator.power | 3 elements, int64 | 261.0 | 131.4 | 1.99× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 395.0 | 198.8 | 1.99× faster |
| rad2deg | 3 elements | 226.9 | 114.1 | 1.99× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,009.2 | 7,546.6 | 1.99× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,662.0 | 3,852.4 | 1.99× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 6,100.0 | 3,066.7 | 1.99× faster |
| Arguments: tobytes order | 8 × 3, float64 | 254.0 | 127.5 | 1.99× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,836.3 | 7,949.1 | 1.99× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,999.1 | 4,515.6 | 1.99× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,033.7 | 5,033.3 | 1.99× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,719.4 | 2,868.5 | 1.99× faster |
| deg2rad | 3 elements | 223.7 | 112.2 | 1.99× faster |
| add | 1,024 elements | 451.5 | 226.2 | 2.00× faster |
| operator.xor | 1,024 elements | 510.6 | 255.7 | 2.00× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,802.7 | 4,406.6 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 678.9 | 339.9 | 2.00× faster |
| integer less | 1,024 elements, int64 | 410.7 | 205.4 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 435.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 399.9 | 2.00× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,895.2 | 6,445.6 | 2.00× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 439,755.9 | 219,804.3 | 2.00× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,112.3 | 1,555.4 | 2.00× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,462.0 | 3,728.6 | 2.00× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 233,377.4 | 116,584.4 | 2.00× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,011.6 | 4,501.6 | 2.00× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 236,083.0 | 117,921.4 | 2.00× faster |
| integer greater | 1,024 elements, int64 | 431.9 | 215.6 | 2.00× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 388.8 | 194.0 | 2.00× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,915.4 | 1,453.9 | 2.01× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 424.8 | 211.7 | 2.01× faster |
| arange: fractional step | 576 elements | 549.3 | 273.8 | 2.01× faster |
| integer greater equal | 1,024 elements, int64 | 408.7 | 203.7 | 2.01× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,110.8 | 1,549.2 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 688.7 | 343.0 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,595.3 | 3,781.0 | 2.01× faster |
| multiply | 1,024 elements | 449.6 | 223.8 | 2.01× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 368.3 | 183.3 | 2.01× faster |
| signbit | 3 elements | 237.8 | 118.3 | 2.01× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 9,016.1 | 4,483.6 | 2.01× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 400.3 | 199.0 | 2.01× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,725.4 | 15,275.2 | 2.01× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 344.0 | 171.0 | 2.01× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,500.1 | 4,225.1 | 2.01× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 455,885.8 | 226,522.8 | 2.01× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,133.7 | 10,000.3 | 2.01× faster |
| Array method: astype | 3 elements | 219.9 | 109.2 | 2.01× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,287.8 | 9,575.1 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 678.5 | 336.7 | 2.02× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 231,135.7 | 114,696.5 | 2.02× faster |
| degrees | 3 elements | 218.9 | 108.6 | 2.02× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,233.9 | 3,589.1 | 2.02× faster |
| arange: descending float | 576 elements | 549.3 | 272.5 | 2.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,728.7 | 3,833.4 | 2.02× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 548.0 | 271.8 | 2.02× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,961.3 | 3,448.5 | 2.02× faster |
| greater | 1,024 elements | 437.9 | 216.9 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 411.2 | 203.6 | 2.02× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,332.3 | 3,628.8 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.0 | 186.0 | 2.02× faster |
| Output reuse: isfinite | 512 × 3, float64 | 363.5 | 179.8 | 2.02× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,291.7 | 2,120.8 | 2.02× faster |
| arange: float stop | 576 elements | 518.3 | 256.0 | 2.02× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 343.3 | 169.5 | 2.03× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.5 | 199.3 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 405.0 | 200.0 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 858.0 | 423.5 | 2.03× faster |
| bitwise and | 1,024 elements | 532.3 | 262.7 | 2.03× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 311.0 | 153.5 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 766.4 | 378.1 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 796.1 | 392.6 | 2.03× faster |
| integer maximum | 1,024 elements, int64 | 467.3 | 230.4 | 2.03× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 582.4 | 287.1 | 2.03× faster |
| square | 1,024 elements | 419.0 | 206.5 | 2.03× faster |
| operator.divmod | 3 elements | 571.8 | 281.8 | 2.03× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,525.1 | 4,200.0 | 2.03× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,760.0 | 7,763.3 | 2.03× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,199.6 | 1,082.9 | 2.03× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 237,203.0 | 116,781.6 | 2.03× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,283.4 | 2,108.4 | 2.03× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,663.2 | 1,310.5 | 2.03× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,400.1 | 1,672.7 | 2.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 365.8 | 179.8 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,066.8 | 1,015.6 | 2.04× faster |
| less equal | 1,024 elements | 418.4 | 205.6 | 2.04× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,923.1 | 1,435.4 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,662.0 | 3,762.0 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 418.9 | 205.5 | 2.04× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,172,075.2 | 574,927.4 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 348.3 | 170.7 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 793.8 | 389.1 | 2.04× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,362.6 | 4,587.6 | 2.04× faster |
| fmax | 1,024 elements | 522.5 | 256.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 525.6 | 257.5 | 2.04× faster |
| equal | 1,024 elements | 444.4 | 217.7 | 2.04× faster |
| greater equal | 1,024 elements | 438.7 | 214.9 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 793.8 | 388.7 | 2.04× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,918.0 | 938.8 | 2.04× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,961.6 | 1,449.2 | 2.04× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,375.1 | 4,587.6 | 2.04× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,643.0 | 3,738.1 | 2.04× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,724.6 | 2,798.3 | 2.05× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,520.0 | 1,720.0 | 2.05× faster |
| bitwise or | 1,024 elements | 516.0 | 251.9 | 2.05× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 230,117.8 | 112,327.1 | 2.05× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 541.8 | 264.5 | 2.05× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 366.3 | 178.8 | 2.05× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,500.2 | 2,683.3 | 2.05× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 31,387.9 | 15,312.7 | 2.05× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,577.6 | 2,231.0 | 2.05× faster |
| fmin.different | 1,024 elements | 473.0 | 230.5 | 2.05× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,682.5 | 1,307.0 | 2.05× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 689.9 | 335.9 | 2.05× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,896.1 | 3,845.0 | 2.05× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,500.1 | 4,137.5 | 2.05× faster |
| isnan | 3 elements | 243.5 | 118.5 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 868.3 | 422.5 | 2.06× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,878.5 | 913.9 | 2.06× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,718.3 | 3,754.6 | 2.06× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,979.1 | 3,394.8 | 2.06× faster |
| bitwise xor | 1,024 elements | 514.0 | 250.0 | 2.06× faster |
| Output reuse: divide | 512 × 3, float64 | 660.3 | 321.0 | 2.06× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 349.8 | 170.0 | 2.06× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,932.5 | 939.0 | 2.06× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,621.3 | 787.8 | 2.06× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,823.9 | 3,800.0 | 2.06× faster |
| signbit | 1,024 elements | 355.3 | 172.5 | 2.06× faster |
| isinf | 3 elements | 242.0 | 117.5 | 2.06× faster |
| isfinite | 1,024 elements | 374.8 | 181.8 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,976.6 | 958.2 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,964.5 | 951.2 | 2.07× faster |
| isfinite | 3 elements | 243.8 | 118.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,963.7 | 950.4 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 250.5 | 121.2 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,475.0 | 4,100.0 | 2.07× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,718.3 | 3,727.3 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,350.0 | 2.07× faster |
| minimum | 1,024 elements | 455.7 | 219.7 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 835.0 | 402.3 | 2.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,150.5 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 543.8 | 261.7 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,766.8 | 3,738.1 | 2.08× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 597,297.6 | 287,297.2 | 2.08× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,000.4 | 9,137.6 | 2.08× faster |
| nanmax | 1,024 elements, finite/NaN | 1,895.8 | 911.3 | 2.08× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,930.8 | 927.7 | 2.08× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,141.7 | 1,508.4 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,618.2 | 1,736.5 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,985.6 | 952.4 | 2.08× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 520.3 | 249.5 | 2.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,844.6 | 4,241.1 | 2.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 350.0 | 2.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,562.3 | 749.0 | 2.09× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,914.3 | 917.8 | 2.09× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,087.9 | 9,150.1 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 18,787.8 | 9,000.1 | 2.09× faster |
| maximum | 1,024 elements | 457.7 | 219.2 | 2.09× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,500.0 | 2,633.3 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 18,800.3 | 9,000.1 | 2.09× faster |
| Output reuse: sign | 512 × 3, float64 | 893.3 | 427.5 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 664.9 | 318.0 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 702.7 | 335.9 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.5 | 5,400.0 | 2.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,100.2 | 9,125.1 | 2.09× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 151,735.3 | 72,467.7 | 2.09× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 3,045.9 | 1,454.2 | 2.09× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 291,503.8 | 139,081.8 | 2.10× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,718.3 | 3,681.9 | 2.10× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,636.5 | 3,163.6 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,330.5 | 1,111.0 | 2.10× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,946.2 | 927.7 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 549.2 | 261.7 | 2.10× faster |
| integer add | 1,024 elements, int64 | 477.3 | 227.2 | 2.10× faster |
| integer negative | 1,024 elements, int64 | 397.2 | 189.1 | 2.10× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,913.9 | 910.8 | 2.10× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,030.0 | 490.0 | 2.10× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,187.7 | 9,125.1 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,005.9 | 953.9 | 2.10× faster |
| Arguments: bincount weights | 8 elements | 366.0 | 174.0 | 2.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 677.4 | 321.9 | 2.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 671.1 | 318.8 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,349.2 | 1,114.9 | 2.11× faster |
| Output reuse: fmin | 512 × 3, float64 | 750.8 | 356.3 | 2.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,937.9 | 49,776.6 | 2.11× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 428,745.6 | 203,342.6 | 2.11× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,427,931.2 | 1,151,474.8 | 2.11× faster |
| less | 1,024 elements | 457.6 | 217.0 | 2.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,250.2 | 9,125.1 | 2.11× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 513.3 | 243.3 | 2.11× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,918.5 | 909.2 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 658.6 | 311.7 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 767.6 | 363.3 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,052.9 | 4,281.3 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,346.1 | 1,109.4 | 2.11× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,199.7 | 7,656.4 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 640.6 | 302.7 | 2.12× faster |
| arange: integer step | 576 elements | 566.3 | 267.5 | 2.12× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,273.0 | 7,214.3 | 2.12× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 3,070.8 | 1,450.0 | 2.12× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,268.4 | 7,209.3 | 2.12× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,932.3 | 912.3 | 2.12× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,920.0 | 906.2 | 2.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,167.3 | 26,034.0 | 2.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,134.0 | 26,000.3 | 2.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,307.6 | 4,386.8 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,500.3 | 9,175.1 | 2.13× faster |
| sign | 1,024 elements | 727.2 | 341.7 | 2.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,567.7 | 26,100.3 | 2.13× faster |
| Output reuse: fmax | 512 × 3, float64 | 759.0 | 356.5 | 2.13× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,691.0 | 8,309.0 | 2.13× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,037.0 | 1,426.2 | 2.13× faster |
| isscalar | 3 elements | 561.0 | 263.3 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 718.0 | 336.7 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,916.5 | 898.3 | 2.13× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,940.0 | 909.2 | 2.13× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,654.6 | 3,118.3 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,700.7 | 26,100.3 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 712.9 | 334.0 | 2.13× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,610.5 | 754.4 | 2.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,734.0 | 26,100.3 | 2.14× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,153.3 | 1,008.3 | 2.14× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,437.7 | 9,100.1 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 497.8 | 233.0 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 220.0 | 2.14× faster |
| isscalar | 1,024 elements | 559.8 | 262.0 | 2.14× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,187,355.2 | 555,567.2 | 2.14× faster |
| square | 3 elements | 240.0 | 112.3 | 2.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,900.7 | 26,134.0 | 2.14× faster |
| Arguments: eye dtype | 512 × 3, int64 | 920.0 | 430.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 673.8 | 314.9 | 2.14× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 716.0 | 334.5 | 2.14× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,272.3 | 9,470.6 | 2.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,549.3 | 21,739.3 | 2.14× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,477.5 | 690.0 | 2.14× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,900.7 | 26,100.3 | 2.14× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 244,043.2 | 113,921.4 | 2.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,349.7 | 4,364.5 | 2.14× faster |
| Output reuse: add | 1,024 elements, packed float64 | 432.3 | 201.8 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,021.5 | 943.4 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,502.1 | 4,429.8 | 2.15× faster |
| empty like | 1,024 elements | 239.8 | 111.7 | 2.15× faster |
| Output reuse: greater | 512 × 3, float64 | 546.8 | 254.8 | 2.15× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 502,158.4 | 233,927.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 664.5 | 309.4 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,967.7 | 26,033.7 | 2.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,645.5 | 3,090.9 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 329.5 | 153.3 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 504.3 | 234.5 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.9 | 262.5 | 2.15× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 527.3 | 245.1 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,332.4 | 1,083.6 | 2.15× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,881.4 | 49,183.9 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 664.5 | 308.6 | 2.15× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,067.3 | 26,033.7 | 2.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,067.7 | 26,033.7 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| integer divmod | 3 elements, int64 | 548.2 | 254.5 | 2.15× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,123.9 | 985.7 | 2.15× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,858.4 | 1,325.0 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 429.7 | 199.2 | 2.16× faster |
| integer mod | 3 elements, int64 | 242.3 | 112.2 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,301.0 | 9,400.0 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 430.4 | 199.3 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.8 | 1,084.8 | 2.16× faster |
| fromiter | 3 elements | 458.3 | 212.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 681.3 | 314.9 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,651.6 | 1,223.5 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 706.3 | 325.8 | 2.17× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 395,565.0 | 182,422.4 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 672.7 | 310.2 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 436.2 | 201.0 | 2.17× faster |
| absolute | 1,024 elements | 399.8 | 184.2 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 9,250.5 | 2.17× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,616.8 | 744.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 520.0 | 2.17× faster |
| unravel index | 3 elements | 523.5 | 240.8 | 2.17× faster |
| integer remainder | 3 elements, int64 | 243.8 | 112.0 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 509.3 | 234.0 | 2.18× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,252.3 | 1,953.9 | 2.18× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,467.3 | 674.0 | 2.18× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,691.0 | 3,072.8 | 2.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 519.3 | 238.3 | 2.18× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 426.3 | 195.5 | 2.18× faster |
| pow | 3 elements | 257.0 | 117.8 | 2.18× faster |
| column stack | 1,024 elements | 1,745.8 | 800.3 | 2.18× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,263.1 | 2,411.0 | 2.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 546.5 | 250.3 | 2.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 435.7 | 199.5 | 2.18× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 348.5 | 159.5 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 439.3 | 201.0 | 2.19× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 245,743.2 | 112,421.6 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 472.5 | 216.0 | 2.19× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,668.7 | 1,676.4 | 2.19× faster |
| floor | 1,024 elements | 411.6 | 188.0 | 2.19× faster |
| integer not equal | 1,024 elements, int64 | 448.5 | 204.9 | 2.19× faster |
| rint | 1,024 elements | 418.8 | 191.3 | 2.19× faster |
| Output reuse: less | 512 × 3, float64 | 518.5 | 236.8 | 2.19× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,715.6 | 2,607.5 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 491.8 | 224.3 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 510.0 | 232.5 | 2.19× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,428,891.2 | 1,107,114.2 | 2.19× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 539.3 | 245.8 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,966.4 | 896.1 | 2.19× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,381.0 | 629.0 | 2.20× faster |
| size | 3 elements | 196.5 | 89.5 | 2.20× faster |
| power | 3 elements | 256.6 | 116.8 | 2.20× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 147,102.0 | 66,967.7 | 2.20× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,202.6 | 2,367.0 | 2.20× faster |
| Arguments: astype dtype | 8 × 3, float64 | 219.3 | 99.8 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 473.8 | 215.5 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,058.6 | 936.3 | 2.20× faster |
| Output reuse: equal | 512 × 3, float64 | 520.0 | 236.5 | 2.20× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,892.2 | 6,772.1 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| ndim | 3 elements | 159.5 | 72.5 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.0 | 100.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 716.8 | 325.8 | 2.20× faster |
| rint | 3 elements | 233.3 | 106.0 | 2.20× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 3,957.6 | 1,798.3 | 2.20× faster |
| size | 1,024 elements | 196.5 | 89.3 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 406.8 | 184.7 | 2.20× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,993.4 | 2,720.6 | 2.20× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,983.4 | 900.0 | 2.20× faster |
| logical and | 3 elements | 244.4 | 110.9 | 2.20× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 448,083.2 | 203,035.2 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,973.5 | 893.8 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 675.8 | 305.9 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 466.8 | 211.3 | 2.21× faster |
| ndim | 1,024 elements | 160.3 | 72.5 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 469.3 | 212.0 | 2.21× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 217,382.8 | 98,181.2 | 2.21× faster |
| Arguments: fromiter count | 8 Python integers | 528.3 | 238.5 | 2.21× faster |
| not equal | 1,024 elements | 452.5 | 204.1 | 2.22× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,719.3 | 1,226.3 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 702.0 | 316.4 | 2.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 380.0 | 171.3 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,975.4 | 889.9 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 650.4 | 293.0 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,120.0 | 1,404.6 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 253.1 | 2.22× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,241.7 | 1,908.4 | 2.22× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,735.1 | 2,580.0 | 2.22× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 246.3 | 110.8 | 2.22× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,100.1 | 3,190.9 | 2.23× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,578.4 | 709.3 | 2.23× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 332,298.0 | 149,293.9 | 2.23× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,941.7 | 1,320.9 | 2.23× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 73,867.7 | 33,167.3 | 2.23× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 550.0 | 2.23× faster |
| hypot | 3 elements | 256.5 | 115.1 | 2.23× faster |
| maximum | 3 elements | 257.2 | 115.4 | 2.23× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 220,002.8 | 98,661.2 | 2.23× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 40,446.5 | 18,136.7 | 2.23× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 287,503.6 | 128,901.6 | 2.23× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,690.3 | 2,549.7 | 2.23× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,233.4 | 1,895.9 | 2.23× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,574.9 | 3,838.9 | 2.23× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,023.3 | 905.5 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 694.9 | 310.9 | 2.23× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 550.0 | 2.24× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,362.5 | 1,950.0 | 2.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 381.0 | 170.3 | 2.24× faster |
| Array method: astype | 1,024 elements | 490.3 | 219.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,600.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,092.6 | 934.4 | 2.24× faster |
| Output reuse: clip | 512 × 3, float64 | 1,682.3 | 751.0 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 534.8 | 238.7 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 580.0 | 2.24× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,936.8 | 863.8 | 2.24× faster |
| integer negative | 3 elements, int64 | 212.5 | 94.8 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,459.0 | 1,096.1 | 2.24× faster |
| bitwise not | 3 elements | 215.7 | 96.1 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 571.9 | 254.7 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 9,700.0 | 2.25× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,462.0 | 18,437.2 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 657.8 | 292.2 | 2.25× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,163.7 | 3,181.9 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,998.9 | 887.5 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 220.8 | 98.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 532.8 | 236.5 | 2.25× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 242.3 | 107.5 | 2.25× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 242.3 | 107.5 | 2.25× faster |
| integer absolute | 3 elements, int64 | 220.1 | 97.6 | 2.26× faster |
| ceil | 1,024 elements | 403.4 | 178.8 | 2.26× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,552.5 | 3,347.7 | 2.26× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,714.0 | 1,645.5 | 2.26× faster |
| minimum | 3 elements | 244.2 | 108.1 | 2.26× faster |
| Output reuse: vecdot | 8 × 3, float64 | 460.8 | 204.0 | 2.26× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 4,217.6 | 1,866.8 | 2.26× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,350.0 | 1,925.0 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 679.7 | 300.8 | 2.26× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,239.5 | 1,433.3 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 694.1 | 307.0 | 2.26× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 7,115.1 | 3,145.5 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 696.5 | 307.8 | 2.26× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,977.8 | 874.0 | 2.26× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 3,962.6 | 1,751.0 | 2.26× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,614.4 | 5,573.3 | 2.26× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,601.1 | 707.2 | 2.26× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,277.6 | 3,651.0 | 2.27× faster |
| Output reuse: subtract | 512 × 3, float64 | 587.3 | 259.0 | 2.27× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 4,010.6 | 1,768.8 | 2.27× faster |
| right shift | 1,024 elements | 571.2 | 251.8 | 2.27× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,061.0 | 908.5 | 2.27× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,180.0 | 520.0 | 2.27× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 666.8 | 293.8 | 2.27× faster |
| atleast 1d | 1,024 elements | 205.0 | 90.2 | 2.27× faster |
| fabs | 3 elements | 234.0 | 103.0 | 2.27× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,602.1 | 705.2 | 2.27× faster |
| abs | 1,024 elements | 421.2 | 185.4 | 2.27× faster |
| trunc | 3 elements | 240.5 | 105.8 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 540.2 | 237.5 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 659.4 | 289.8 | 2.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 221.3 | 97.3 | 2.27× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 241.4 | 2.28× faster |
| 2D vector component-wise division | pre-existing rows | 271.2 | 119.2 | 2.28× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,566.5 | 688.5 | 2.28× faster |
| Output reuse: floor divide | 8 × 3, float64 | 448.3 | 197.0 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 768.0 | 337.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 480.3 | 211.0 | 2.28× faster |
| Arguments: unravel index order | 8 coordinates, F order | 708.5 | 311.3 | 2.28× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,408.8 | 6,768.9 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 688.3 | 302.4 | 2.28× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,489.7 | 6,804.1 | 2.28× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 254,903.2 | 111,941.4 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.5 | 235.9 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 245.3 | 2.28× faster |
| bitwise invert | 3 elements | 220.4 | 96.6 | 2.28× faster |
| atleast 1d | 3 elements | 208.3 | 91.2 | 2.28× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,163.7 | 3,136.5 | 2.28× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,446.0 | 3,697.4 | 2.28× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,184.5 | 1,394.0 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,426.6 | 1,061.7 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 591.0 | 258.5 | 2.29× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 782.5 | 342.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 4,800.0 | 2.29× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 6,071.4 | 2,648.5 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,034.8 | 887.5 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 669.1 | 291.8 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 481.0 | 209.8 | 2.29× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,455.8 | 634.8 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 735.2 | 320.3 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 692.2 | 301.6 | 2.30× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 246.8 | 107.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,400.0 | 2.30× faster |
| integer minimum | 3 elements, int64 | 239.2 | 104.2 | 2.30× faster |
| reshape | 1,024 elements | 505.0 | 219.8 | 2.30× faster |
| integer positive | 3 elements, int64 | 212.5 | 92.5 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,177.4 | 947.3 | 2.30× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,662.0 | 3,333.4 | 2.30× faster |
| invert | 3 elements | 223.9 | 97.4 | 2.30× faster |
| copysign | 1,024 elements | 779.0 | 338.3 | 2.30× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 377,292.7 | 163,775.9 | 2.30× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 6,968.3 | 3,024.5 | 2.30× faster |
| Arguments: transpose axes | 8 × 3, float64 | 386.0 | 167.5 | 2.30× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,305.0 | 1,000.0 | 2.31× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,997.0 | 866.0 | 2.31× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,133.3 | 1,358.3 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 239.1 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 545.3 | 236.3 | 2.31× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,854.3 | 9,469.6 | 2.31× faster |
| atleast 2d | 1,024 elements | 378.3 | 163.8 | 2.31× faster |
| Arguments: eye dtype | 8 × 3, int64 | 765.8 | 331.5 | 2.31× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 308,583.8 | 133,501.6 | 2.31× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,856.5 | 2,532.4 | 2.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,191.0 | 3,109.2 | 2.31× faster |
| negative | 3 elements | 218.0 | 94.2 | 2.31× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,540.0 | 1,530.0 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 460.1 | 198.8 | 2.31× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,072.1 | 2,623.0 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 544.9 | 235.2 | 2.32× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,681.0 | 3,314.3 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 659.4 | 284.4 | 2.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 291,074.7 | 125,513.6 | 2.32× faster |
| sign | 3 elements | 219.1 | 94.3 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 744.2 | 320.3 | 2.32× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 544.5 | 234.4 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 573.8 | 246.9 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 667.6 | 287.1 | 2.33× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,000.0 | 430.0 | 2.33× faster |
| left shift | 1,024 elements | 541.5 | 232.9 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 4,300.0 | 2.33× faster |
| integer maximum | 3 elements, int64 | 242.0 | 104.0 | 2.33× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 291,746.0 | 125,352.6 | 2.33× faster |
| Output reuse: add | 512 × 3, float64 | 625.5 | 268.8 | 2.33× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 6,010.2 | 2,579.4 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 351.6 | 150.8 | 2.33× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,310.0 | 990.1 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 565.2 | 242.2 | 2.33× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,714.4 | 1,591.5 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 735.2 | 314.8 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 543.8 | 232.8 | 2.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,500.0 | 2.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 699.2 | 299.2 | 2.34× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,495.2 | 3,635.3 | 2.34× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,929.2 | 1,679.2 | 2.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.9 | 233.6 | 2.34× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,223.0 | 1,376.7 | 2.34× faster |
| logical and | 1,024 elements | 763.0 | 325.6 | 2.34× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,924.6 | 1,247.4 | 2.34× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,663.3 | 3,268.3 | 2.34× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,769.3 | 2,033.8 | 2.35× faster |
| abs | 3 elements | 220.4 | 94.0 | 2.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,296.5 | 1,405.5 | 2.35× faster |
| Array method: max | 1,024 elements | 518.1 | 220.8 | 2.35× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,291.8 | 1,829.2 | 2.35× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,312.6 | 1,837.5 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 533.6 | 227.3 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 533.6 | 227.3 | 2.35× faster |
| Array protocol: unpickle | 3 int64 elements | 2,519.9 | 1,073.6 | 2.35× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,912.5 | 1,666.7 | 2.35× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,116.8 | 8,992.1 | 2.35× faster |
| positive | 3 elements | 216.6 | 92.2 | 2.35× faster |
| Output reuse: signbit | 512 × 3, float64 | 342.0 | 145.5 | 2.35× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 278,403.6 | 118,401.6 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 652.4 | 277.3 | 2.35× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,941.7 | 1,675.0 | 2.35× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,933.4 | 1,670.8 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 577.7 | 245.3 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 454.5 | 193.0 | 2.36× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 75,534.3 | 32,067.0 | 2.36× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,407.2 | 2,717.0 | 2.36× faster |
| operator.floordiv | 3 elements | 267.2 | 113.2 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 748.4 | 317.2 | 2.36× faster |
| operator.right shift | 1,024 elements | 598.3 | 253.5 | 2.36× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,696.0 | 2,835.8 | 2.36× faster |
| atleast 2d | 3 elements | 382.0 | 161.8 | 2.36× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,776.3 | 3,290.5 | 2.36× faster |
| integer operator.add | 1,024 elements, int64 | 504.0 | 213.1 | 2.36× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,904.1 | 2,072.0 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 621.5 | 262.5 | 2.37× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,009.3 | 5,491.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,600.0 | 2.37× faster |
| frombuffer | 1,024 elements | 221.7 | 93.5 | 2.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,495.0 | 630.0 | 2.37× faster |
| column stack | 3 elements | 1,225.3 | 516.3 | 2.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 547.3 | 230.5 | 2.37× faster |
| integer operator.not equal | 1,024 elements, int64 | 472.0 | 198.7 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,175.4 | 915.3 | 2.38× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,590.7 | 669.1 | 2.38× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,836.7 | 3,712.1 | 2.38× faster |
| array | 3 elements | 229.0 | 96.2 | 2.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 291,603.6 | 122,461.6 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,082.0 | 5,491.0 | 2.38× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,490.8 | 1,465.0 | 2.38× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,932.6 | 2,069.5 | 2.38× faster |
| copysign | 3 elements | 273.5 | 114.8 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 533.6 | 223.8 | 2.38× faster |
| negative | 1,024 elements | 428.3 | 179.6 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 548.8 | 230.1 | 2.39× faster |
| sqrt | 3 elements | 211.4 | 88.6 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 760.9 | 318.8 | 2.39× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,301.0 | 33,634.0 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 567.2 | 237.5 | 2.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,295.4 | 3,471.5 | 2.39× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,534.3 | 33,700.3 | 2.39× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,101.0 | 33,500.3 | 2.39× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,619.6 | 677.3 | 2.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 18,987.8 | 7,937.6 | 2.39× faster |
| copy | 1,024 elements | 471.5 | 197.0 | 2.39× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,404.5 | 3,511.1 | 2.39× faster |
| fmax | 3 elements | 282.5 | 118.0 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 724.2 | 302.4 | 2.40× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 515.0 | 215.0 | 2.40× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,615.5 | 674.2 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 724.6 | 302.3 | 2.40× faster |
| integer abs | 3 elements, int64 | 220.7 | 92.1 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,037.8 | 7,937.6 | 2.40× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,491.3 | 2,705.6 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 551.2 | 229.7 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| result type | 3 elements | 170.9 | 71.2 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 628.9 | 261.7 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 642.2 | 267.2 | 2.40× faster |
| bincount | 3 elements | 258.5 | 107.5 | 2.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 18,787.8 | 7,812.6 | 2.40× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,666.7 | 693.0 | 2.41× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,585.6 | 658.8 | 2.41× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,616.5 | 671.1 | 2.41× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,548.9 | 2,718.9 | 2.41× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 996.8 | 413.8 | 2.41× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.1 | 440.0 | 2.41× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 902.3 | 374.5 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,170.3 | 900.8 | 2.41× faster |
| Array method: min | 1,024 elements | 515.9 | 214.0 | 2.41× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,124.3 | 2,540.0 | 2.41× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,748.5 | 3,626.6 | 2.41× faster |
| fmin | 3 elements | 284.3 | 117.8 | 2.41× faster |
| frombuffer | 3 elements | 225.8 | 93.5 | 2.41× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,591.8 | 658.8 | 2.42× faster |
| Output reuse: concatenate | 8 × 3, float64 | 475.0 | 196.5 | 2.42× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,598.0 | 660.8 | 2.42× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,036.5 | 5,391.0 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,137.7 | 7,912.5 | 2.42× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,905.3 | 787.7 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 364.8 | 150.8 | 2.42× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.5 | 253.9 | 2.42× faster |
| round.decimals | 3 elements | 1,579.8 | 652.8 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 220.6 | 91.1 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.0 | 224.2 | 2.42× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 541.4 | 223.4 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 607.8 | 250.8 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 257.8 | 2.42× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,570.0 | 3,534.8 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 667.2 | 275.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 594.1 | 244.5 | 2.43× faster |
| arange: integer step float dtype | 10,000 elements | 3,660.3 | 1,506.3 | 2.43× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,545.8 | 2,692.9 | 2.43× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,127.4 | 5,400.1 | 2.43× faster |
| around.decimals | 3 elements | 1,592.5 | 655.0 | 2.43× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,119.1 | 871.4 | 2.43× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,857.7 | 3,638.0 | 2.43× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,522.8 | 1,445.5 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 559.8 | 229.7 | 2.44× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,454.2 | 2,647.2 | 2.44× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,701.8 | 1,518.1 | 2.44× faster |
| diag | 32 elements | 979.8 | 401.8 | 2.44× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,599.5 | 2,704.9 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 682.4 | 279.7 | 2.44× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 83,134.3 | 34,067.0 | 2.44× faster |
| Output reuse: not equal | 512 × 3, float64 | 578.5 | 237.0 | 2.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| logical or | 1,024 elements | 766.2 | 313.8 | 2.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,262.9 | 7,887.6 | 2.44× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,365.7 | 2,606.2 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 530.9 | 217.2 | 2.44× faster |
| full | 1,024 elements | 713.0 | 291.5 | 2.45× faster |
| unravel index | 1,024 elements | 1,863.3 | 761.8 | 2.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,217.9 | 497.4 | 2.45× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,470.2 | 5,501.3 | 2.45× faster |
| operator.left shift | 1,024 elements | 569.7 | 232.5 | 2.45× faster |
| divmod | 1,024 elements | 5,522.2 | 2,251.7 | 2.45× faster |
| add | 3 elements | 242.0 | 98.6 | 2.45× faster |
| Output reuse: square | 8 × 3, float64 | 212.3 | 86.5 | 2.45× faster |
| absolute | 3 elements | 220.7 | 89.9 | 2.46× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,652.9 | 1,487.8 | 2.46× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 608.2 | 247.7 | 2.46× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,625.8 | 661.9 | 2.46× faster |
| result type | 1,024 elements | 172.6 | 70.3 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 612.5 | 249.2 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 536.7 | 218.4 | 2.46× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,615.0 | 3,502.8 | 2.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,134.0 | 22,400.3 | 2.46× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,871.1 | 2,385.3 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 534.8 | 217.2 | 2.46× faster |
| searchsorted | 1,024 elements | 9,194.9 | 3,732.8 | 2.46× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,644.9 | 4,726.6 | 2.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 55,467.3 | 22,500.3 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,215.7 | 898.4 | 2.47× faster |
| true divide | 3 elements | 236.6 | 95.9 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,439.9 | 989.1 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 368.4 | 149.2 | 2.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,600.7 | 22,500.3 | 2.47× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,600.7 | 22,500.3 | 2.47× faster |
| invert | 1,024 elements | 465.9 | 188.4 | 2.47× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,931.3 | 34,340.5 | 2.47× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,974.3 | 798.0 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 688.3 | 278.1 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 651.6 | 263.3 | 2.47× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,639.2 | 661.9 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 221.1 | 2.48× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 614.1 | 247.7 | 2.48× faster |
| arange | 3 elements | 292.2 | 117.8 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,505.1 | 1,009.8 | 2.48× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,271.5 | 1,318.0 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,311.0 | 930.5 | 2.48× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,285.0 | 920.0 | 2.48× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,067.3 | 22,533.7 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 684.4 | 275.0 | 2.49× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,870.9 | 1,554.2 | 2.49× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,870.9 | 1,554.2 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 706.6 | 283.6 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 683.6 | 274.2 | 2.49× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 332,864.4 | 133,441.6 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 262.4 | 105.1 | 2.50× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,592.0 | 5,846.8 | 2.50× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 9,144.1 | 3,660.9 | 2.50× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,720.7 | 4,692.1 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,501.0 | 3,800.0 | 2.50× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,900.0 | 1,558.3 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 1,973.2 | 788.2 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 600.8 | 239.8 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 535.6 | 213.7 | 2.51× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,015.5 | 803.8 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,419.2 | 964.5 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.0 | 232.0 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 612.5 | 244.1 | 2.51× faster |
| operator.divmod | 1,024 elements | 1,962.6 | 781.2 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 635.9 | 253.1 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.4 | 245.3 | 2.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,890.0 | 1,150.0 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.2 | 232.0 | 2.51× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,875.0 | 1,541.7 | 2.51× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,850.1 | 1,929.5 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 954.7 | 2.51× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.9 | 243.0 | 2.51× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,874.9 | 3,529.2 | 2.51× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,253.0 | 2,086.4 | 2.52× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,724.9 | 3,465.1 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,534.8 | 1,006.7 | 2.52× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,004.2 | 795.8 | 2.52× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,150.5 | 2.52× faster |
| Output reuse: maximum | 512 × 3, float64 | 753.3 | 298.8 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,404.7 | 953.1 | 2.52× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 658.6 | 260.9 | 2.52× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 242.2 | 2.53× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,383.2 | 2,526.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,411.0 | 953.9 | 2.53× faster |
| floor | 3 elements | 224.8 | 88.9 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,350.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,298.9 | 908.6 | 2.53× faster |
| round.decimals | 1,024 elements | 2,185.3 | 863.5 | 2.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 755.8 | 298.5 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,421.1 | 956.3 | 2.53× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,913.3 | 3,518.5 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,740.6 | 686.7 | 2.53× faster |
| nanmin | 1,024 elements, finite/NaN | 1,917.5 | 756.3 | 2.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 420.0 | 2.54× faster |
| operator.floordiv | 1,024 elements | 1,245.9 | 491.1 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,942.0 | 765.0 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 587.1 | 231.3 | 2.54× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,300.3 | 7,600.3 | 2.54× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,656.4 | 2,617.9 | 2.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.9 | 1,351.6 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,850.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| logical xor | 3 elements | 243.8 | 95.8 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,234.4 | 877.4 | 2.55× faster |
| integer absolute | 1,024 elements, int64 | 485.9 | 190.6 | 2.55× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 537.9 | 210.9 | 2.55× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,200.3 | 4,000.0 | 2.55× faster |
| integer greater | 3 elements, int64 | 241.3 | 94.6 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.1 | 242.2 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 681.3 | 266.4 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 427.3 | 167.0 | 2.56× faster |
| around.decimals | 1,024 elements | 2,186.3 | 854.3 | 2.56× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,195.8 | 857.3 | 2.56× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,300.3 | 7,533.3 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 233.5 | 91.1 | 2.56× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,379.9 | 41,902.8 | 2.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,613.0 | 1,019.5 | 2.56× faster |
| logical or | 3 elements | 244.9 | 95.5 | 2.56× faster |
| logical not | 3 elements | 232.9 | 90.8 | 2.56× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 92,601.3 | 36,100.3 | 2.57× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,705.4 | 3,392.4 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 614.1 | 239.1 | 2.57× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,670.1 | 41,126.3 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 632.4 | 246.1 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,370.7 | 921.9 | 2.57× faster |
| 2D vector absolute value | pre-existing rows | 228.8 | 88.9 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,329.3 | 904.7 | 2.57× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,821.1 | 26,726.4 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.4 | 222.7 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,444.6 | 948.5 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 233.0 | 90.4 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 218.7 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 695.3 | 269.5 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 643.0 | 249.2 | 2.58× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,626.3 | 2,565.1 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,850.5 | 4,200.0 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 296,023.8 | 114,561.4 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,100.0 | 2.59× faster |
| divide | 3 elements | 236.5 | 91.4 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.8 | 251.6 | 2.59× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.1 | 210.2 | 2.59× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 392.0 | 151.3 | 2.59× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 130,164.4 | 50,159.6 | 2.60× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 128,618.1 | 49,546.9 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.6 | 211.7 | 2.60× faster |
| bitwise not | 1,024 elements | 486.9 | 187.6 | 2.60× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.0 | 77.8 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,433.9 | 2,858.5 | 2.60× faster |
| bool | scalar 3 | 193.8 | 74.5 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,335.2 | 897.3 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,753.9 | 673.8 | 2.60× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,880.0 | 722.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 693.8 | 266.4 | 2.60× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,298.8 | 1,266.5 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 897.7 | 344.5 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 391.5 | 150.3 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 645.3 | 247.7 | 2.61× faster |
| bitwise invert | 1,024 elements | 468.1 | 179.6 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.1 | 210.2 | 2.61× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,004.3 | 768.5 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 636.3 | 243.8 | 2.61× faster |
| bool | scalar 1,024 | 195.3 | 74.7 | 2.61× faster |
| reshape | 3 elements | 520.0 | 199.0 | 2.61× faster |
| integer pow | 3 elements, int64 | 240.2 | 91.9 | 2.61× faster |
| greater | 3 elements | 248.5 | 95.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,130.1 | 1,580.0 | 2.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.7 | 182.6 | 2.62× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 550.8 | 210.5 | 2.62× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,126.6 | 9,597.9 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 99,459.0 | 37,976.2 | 2.62× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 918.0 | 350.5 | 2.62× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,735.8 | 39,223.0 | 2.62× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,192.5 | 2,363.6 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 662.5 | 252.5 | 2.62× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 8,253.6 | 3,142.5 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 734.0 | 279.3 | 2.63× faster |
| multiply | 3 elements | 242.2 | 92.2 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.4 | 240.6 | 2.63× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,390.6 | 3,572.0 | 2.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 583.6 | 221.9 | 2.63× faster |
| arange: descending float | 10,000 elements | 3,717.0 | 1,412.8 | 2.63× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.8 | 256.6 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,800.5 | 4,100.5 | 2.63× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,878.0 | 713.0 | 2.63× faster |
| less | 3 elements | 247.6 | 94.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 644.9 | 244.5 | 2.64× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 33,971.5 | 12,880.2 | 2.64× faster |
| shape | 1,024 elements | 182.7 | 69.2 | 2.64× faster |
| Output reuse: logical not | 8 × 3, float64 | 212.5 | 80.5 | 2.64× faster |
| subtract | 3 elements | 243.7 | 92.3 | 2.64× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,829.7 | 5,996.1 | 2.64× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 99,049.0 | 37,510.7 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.0 | 210.9 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 3,900.0 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 643.8 | 243.8 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.3 | 247.7 | 2.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,085.2 | 4,950.0 | 2.64× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,714.6 | 2,538.7 | 2.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.2 | 4,940.1 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,850.5 | 4,100.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,371.5 | 896.1 | 2.65× faster |
| integer less | 3 elements, int64 | 243.8 | 92.1 | 2.65× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 519.5 | 196.3 | 2.65× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,505.6 | 1,701.3 | 2.65× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 193,148.0 | 72,912.4 | 2.65× faster |
| diag | 3 elements | 763.0 | 288.0 | 2.65× faster |
| arange: integer step | 10,000 elements | 3,331.3 | 1,256.5 | 2.65× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,166.8 | 2,326.0 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 640.2 | 241.4 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 644.5 | 243.0 | 2.65× faster |
| Output reuse: sign | 8 × 3, float64 | 216.3 | 81.5 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 638.7 | 240.6 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,294.2 | 864.1 | 2.66× faster |
| Array protocol: pickle | 3 int64 elements | 3,863.8 | 1,455.3 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.0 | 219.1 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,318.8 | 872.7 | 2.66× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,646.1 | 1,746.5 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.5 | 3,700.0 | 2.66× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,905.3 | 1,091.2 | 2.66× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,825.5 | 4,065.6 | 2.66× faster |
| integer operator.positive | 3 elements, int64 | 231.9 | 87.1 | 2.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,305.2 | 4,990.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,798.3 | 1,049.1 | 2.67× faster |
| arange: fractional step | 10,000 elements | 3,766.8 | 1,412.0 | 2.67× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 98,744.8 | 36,961.0 | 2.67× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,047.4 | 1,140.4 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 647.7 | 242.2 | 2.67× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,165.0 | 435.0 | 2.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 677.0 | 252.7 | 2.68× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,810.6 | 1,049.1 | 2.68× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 643.8 | 240.2 | 2.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,313.1 | 1,608.3 | 2.68× faster |
| Array method: max | 3 elements | 363.1 | 135.3 | 2.68× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,124.3 | 1,164.0 | 2.68× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,200.3 | 3,800.0 | 2.68× faster |
| Output reuse: invert | 512 × 3, int64 | 488.3 | 181.8 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 232.9 | 86.7 | 2.69× faster |
| integer equal | 3 elements, int64 | 252.9 | 94.1 | 2.69× faster |
| integer power | 3 elements, int64 | 247.1 | 91.9 | 2.69× faster |
| diagonal | 1 × 3 | 506.8 | 188.5 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 426.6 | 158.6 | 2.69× faster |
| greater equal | 3 elements | 260.9 | 97.0 | 2.69× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,008.5 | 69,883.3 | 2.69× faster |
| full like | 1,024 elements | 876.0 | 325.5 | 2.69× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,964.9 | 729.8 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,103,767.2 | 781,330.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,850.5 | 4,400.0 | 2.69× faster |
| integer not equal | 3 elements, int64 | 244.3 | 90.7 | 2.69× faster |
| not equal | 3 elements | 249.9 | 92.8 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 680.5 | 252.4 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,779.3 | 1,030.5 | 2.70× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,247.8 | 462.5 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 999.9 | 2.70× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,118.3 | 1,154.8 | 2.70× faster |
| diagonal | 32 × 32 | 509.8 | 188.8 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 749.2 | 277.3 | 2.70× faster |
| ceil | 3 elements | 227.5 | 84.2 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 428.9 | 158.6 | 2.70× faster |
| integer operator.invert | 1,024 elements, int64 | 475.6 | 175.7 | 2.71× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 471.0 | 174.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,738.1 | 1,750.0 | 2.71× faster |
| transpose | 1 × 3 | 319.5 | 118.0 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 651.6 | 240.6 | 2.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 689.5 | 254.5 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.3 | 241.4 | 2.71× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,150.0 | 1,900.0 | 2.71× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,635.0 | 69,957.0 | 2.71× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,090.1 | 1,877.3 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,366.4 | 872.7 | 2.71× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 9,037.4 | 3,330.9 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.5 | 3,500.0 | 2.71× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,131.9 | 2,995.5 | 2.71× faster |
| integer operator.positive | 1,024 elements, int64 | 486.3 | 179.1 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,443.8 | 899.3 | 2.72× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 100,979.3 | 37,132.7 | 2.72× faster |
| integer greater equal | 3 elements, int64 | 243.7 | 89.6 | 2.72× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,345.8 | 1,597.3 | 2.72× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 322,564.0 | 118,541.4 | 2.72× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,320.0 | 852.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,905.0 | 699.5 | 2.72× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,907.8 | 69,916.0 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.0 | 240.6 | 2.73× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,786.6 | 3,217.8 | 2.73× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,690.3 | 69,459.3 | 2.73× faster |
| equal | 3 elements | 246.3 | 90.2 | 2.73× faster |
| integer subtract | 3 elements, int64 | 243.5 | 89.0 | 2.74× faster |
| integer add | 3 elements, int64 | 249.6 | 91.2 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,501.0 | 4,200.0 | 2.74× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,741.4 | 11,216.1 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,430.5 | 886.0 | 2.74× faster |
| integer operator.absolute | 3 elements, int64 | 242.7 | 88.4 | 2.74× faster |
| Arguments: reshape copy | 8 × 3, float64 | 735.5 | 268.0 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.0 | 249.2 | 2.74× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 975,592.6 | 355,404.4 | 2.75× faster |
| Array method: min | 3 elements | 361.8 | 131.7 | 2.75× faster |
| nonzero | 3 elements | 417.5 | 152.0 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 676.2 | 246.1 | 2.75× faster |
| transpose | 16 × 64 | 322.5 | 117.3 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,370.7 | 861.7 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 679.7 | 246.9 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 4,100.0 | 2.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 209.5 | 76.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 239.3 | 86.8 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 7,120.2 | 2,580.0 | 2.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 695.5 | 252.0 | 2.76× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,762.0 | 6,073.3 | 2.76× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,498.9 | 2,716.3 | 2.76× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 626.6 | 227.0 | 2.76× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,105.6 | 1,487.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 905.5 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| eye | 2 × 2 | 752.0 | 272.3 | 2.76× faster |
| Output reuse: abs | 8 × 3, float64 | 209.3 | 75.8 | 2.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 210.8 | 76.2 | 2.76× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 991,152.6 | 357,964.6 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.3 | 236.7 | 2.77× faster |
| bitwise or | 3 elements | 239.2 | 86.2 | 2.78× faster |
| ones | 1,024 elements | 828.1 | 298.1 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 436.3 | 157.0 | 2.78× faster |
| 2D vector negation | pre-existing rows | 239.9 | 86.3 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,539.5 | 912.5 | 2.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 310,503.8 | 111,541.4 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.0 | 105.3 | 2.78× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,196.8 | 1,148.0 | 2.78× faster |
| bitwise xor | 3 elements | 240.1 | 86.2 | 2.78× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,948.8 | 699.5 | 2.79× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 101,634.7 | 36,467.0 | 2.79× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,842.7 | 68,462.9 | 2.79× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,937,224.8 | 694,889.0 | 2.79× faster |
| Output reuse: floor | 8 × 3, float64 | 209.3 | 75.0 | 2.79× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,462.2 | 5,541.8 | 2.79× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,720.8 | 616.7 | 2.79× faster |
| Output reuse: positive | 8 × 3, float64 | 214.3 | 76.8 | 2.79× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 15,633.7 | 5,600.3 | 2.79× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 705.0 | 252.5 | 2.79× faster |
| Array method: all | 1,024 elements | 808.2 | 289.4 | 2.79× faster |
| Output reuse: rint | 8 × 3, float64 | 202.5 | 72.5 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 604.7 | 216.4 | 2.79× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,026,551.8 | 1,440,098.6 | 2.80× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,993.4 | 11,081.6 | 2.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 211.3 | 75.5 | 2.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.0 | 73.3 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: negative | 8 × 3, float64 | 210.3 | 75.0 | 2.80× faster |
| eye | 32 × 32 | 1,049.3 | 374.3 | 2.80× faster |
| 3D vector unary plus | pre-existing rows | 244.0 | 86.9 | 2.81× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,108.8 | 1,463.3 | 2.81× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 15,633.7 | 5,566.7 | 2.81× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 215,082.8 | 76,581.0 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,527.8 | 900.0 | 2.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 420.0 | 2.81× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,500.0 | 1,245.5 | 2.81× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,401.5 | 854.5 | 2.81× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.9 | 214.9 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.6 | 217.2 | 2.81× faster |
| Array method: prod | 3 elements | 436.5 | 155.3 | 2.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 690.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,528.6 | 899.2 | 2.81× faster |
| floor divide | 3 elements | 261.7 | 93.0 | 2.81× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,983.9 | 1,771.6 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.4 | 900.8 | 2.81× faster |
| remainder | 3 elements | 248.9 | 88.4 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.1 | 899.2 | 2.82× faster |
| Arguments: interp period | 512 elements | 9,550.1 | 3,390.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 387.5 | 137.5 | 2.82× faster |
| integer multiply | 3 elements, int64 | 241.3 | 85.4 | 2.83× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 262,942.4 | 93,023.7 | 2.83× faster |
| right shift | 3 elements | 240.0 | 84.8 | 2.83× faster |
| integer less equal | 3 elements, int64 | 252.8 | 89.3 | 2.83× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,956.0 | 690.8 | 2.83× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,301.1 | 1,518.3 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.5 | 1,200.0 | 2.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 5,750.0 | 2.83× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,325.0 | 1,525.0 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,586.8 | 911.7 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| Arguments: bincount weights | 512 elements | 965.0 | 340.0 | 2.84× faster |
| count nonzero | 3 elements | 223.0 | 78.5 | 2.84× faster |
| outer | 1,024 elements | 6,457.3 | 2,272.8 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| arange | 1,024 elements | 624.4 | 219.4 | 2.85× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,416.3 | 1,551.5 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 391.4 | 137.5 | 2.85× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,758.9 | 3,777.1 | 2.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 208.0 | 73.0 | 2.85× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,143.5 | 752.0 | 2.85× faster |
| floor divide | 1,024 elements | 4,909.2 | 1,722.1 | 2.85× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 260,831.3 | 91,420.4 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,566.7 | 1,950.0 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,500.0 | 2.86× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,200.0 | 420.0 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,500.0 | 2.86× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 225,163.0 | 78,801.0 | 2.86× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,561.3 | 895.8 | 2.86× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,158.4 | 1,454.2 | 2.86× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,578.2 | 900.8 | 2.86× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 325,384.0 | 113,621.4 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,581.3 | 900.8 | 2.87× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 681.0 | 237.5 | 2.87× faster |
| fmin.different | 3 elements | 262.5 | 91.5 | 2.87× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,368.8 | 477.1 | 2.87× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,612.4 | 25,645.8 | 2.87× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,154.2 | 1,445.8 | 2.87× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,557.8 | 1,236.0 | 2.88× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,438,937.2 | 1,540,859.8 | 2.88× faster |
| mod | 3 elements | 251.5 | 87.3 | 2.88× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,312.1 | 1,842.5 | 2.88× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 543.0 | 188.3 | 2.88× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,966,365.2 | 681,748.8 | 2.88× faster |
| vstack | 1,024 elements | 1,725.5 | 598.0 | 2.89× faster |
| arange: float dtype | 576 elements | 497.8 | 172.5 | 2.89× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,347.6 | 1,851.5 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 738.7 | 255.5 | 2.89× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,941.0 | 671.0 | 2.89× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,152.5 | 743.8 | 2.89× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,033.3 | 3,466.7 | 2.89× faster |
| Output reuse: copysign | 512 × 3, float64 | 965.3 | 333.5 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 660.9 | 228.1 | 2.90× faster |
| Output reuse: sum | 512 × 3, float64 | 4,997.6 | 1,724.5 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,250.0 | 2,500.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,601.0 | 4,000.0 | 2.90× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,819.3 | 971.9 | 2.90× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 187,702.2 | 64,703.7 | 2.90× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 17,113.2 | 5,899.1 | 2.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 269.8 | 93.0 | 2.90× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 410.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.5 | 4,100.0 | 2.90× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,767.0 | 12,667.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,550.0 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.5 | 207.8 | 2.90× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,133.7 | 3,833.3 | 2.90× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,800.7 | 12,666.7 | 2.91× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 776,730.0 | 267,343.4 | 2.91× faster |
| less equal | 3 elements | 261.1 | 89.8 | 2.91× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,067.0 | 6,900.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,129.3 | 730.8 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.5 | 2.92× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,915.8 | 1,000.0 | 2.92× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,337.6 | 1,487.5 | 2.92× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,831.6 | 970.2 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 4,350.0 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 380.0 | 2.92× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,912.3 | 996.9 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 927.7 | 317.6 | 2.92× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,704.2 | 583.3 | 2.92× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,312.8 | 1,476.0 | 2.92× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,067.0 | 6,866.7 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,571.3 | 1,563.3 | 2.92× faster |
| logical and: int64 / float scalar first | 576 elements | 1,114.3 | 380.8 | 2.93× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,381.2 | 5,595.6 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,200.5 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,301.0 | 4,200.0 | 2.93× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,585.6 | 1,565.5 | 2.93× faster |
| Output reuse: invert | 8 × 3, int64 | 206.5 | 70.5 | 2.93× faster |
| bitwise and | 3 elements | 253.0 | 86.3 | 2.93× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,288.8 | 1,121.5 | 2.93× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,578.1 | 1,902.0 | 2.93× faster |
| copy | 3 elements | 309.0 | 105.3 | 2.94× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,945.0 | 662.0 | 2.94× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,918.3 | 1,333.5 | 2.94× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,167.0 | 3,800.3 | 2.94× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,999.0 | 680.3 | 2.94× faster |
| logical and: int64 / float scalar | 576 elements | 1,138.0 | 387.3 | 2.94× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,772.3 | 601.8 | 2.95× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,185.1 | 1,759.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,171.9 | 736.7 | 2.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 221.3 | 75.0 | 2.95× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,033.3 | 3,400.3 | 2.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,450.8 | 830.3 | 2.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,387.6 | 2,502.5 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.5 | 4,400.0 | 2.95× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 190,715.3 | 64,513.2 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,550.5 | 1,200.0 | 2.96× faster |
| squeeze | 1 × 3 | 240.5 | 81.3 | 2.96× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 206,562.8 | 69,740.8 | 2.96× faster |
| int64 | scalar 3 | 220.8 | 74.5 | 2.96× faster |
| flip | 1,024 elements | 349.0 | 117.8 | 2.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 735.1 | 2.97× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 676.6 | 228.1 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 684.4 | 230.5 | 2.97× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,226.2 | 412.3 | 2.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.1 | 93.1 | 2.98× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,607,320.6 | 539,266.8 | 2.98× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,188.0 | 1,069.5 | 2.98× faster |
| 2D vector addition | pre-existing rows | 272.1 | 91.2 | 2.98× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,618.3 | 63,233.7 | 2.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,542.8 | 517.0 | 2.98× faster |
| Arguments: take clip | 512 × 3, float64 | 1,910.0 | 640.0 | 2.98× faster |
| interp.periodic | 1,024 elements | 24,865.1 | 8,312.6 | 2.99× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 211,982.8 | 70,801.0 | 2.99× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,095.8 | 1,032.8 | 3.00× faster |
| left shift | 3 elements | 254.8 | 84.9 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| intp | scalar 1,024 | 223.5 | 74.5 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.5 | 800.0 | 3.00× faster |
| Array method: any | 3 elements | 734.8 | 244.8 | 3.00× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,149.1 | 715.8 | 3.00× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,174.9 | 37,671.8 | 3.00× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 112,490.1 | 37,437.0 | 3.00× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,166.7 | 721.1 | 3.00× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,812.0 | 63,448.7 | 3.01× faster |
| 2D vector subtraction | pre-existing rows | 268.4 | 89.2 | 3.01× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,866.8 | 1,950.0 | 3.01× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 413.3 | 137.3 | 3.01× faster |
| normalize | 1,024 elements | 2,018.0 | 669.6 | 3.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 407.1 | 135.0 | 3.02× faster |
| intp | scalar 3 | 221.8 | 73.5 | 3.02× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,301.6 | 1,094.3 | 3.02× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,064.9 | 1,015.8 | 3.02× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,520.9 | 35,286.0 | 3.02× faster |
| frombuffer.offset | 1,024 elements | 415.3 | 137.5 | 3.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,793.8 | 593.8 | 3.02× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,545.6 | 842.1 | 3.02× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,596.2 | 4,827.8 | 3.02× faster |
| 3D vector addition | pre-existing rows | 278.3 | 92.0 | 3.02× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,300.1 | 1,090.9 | 3.03× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,921.5 | 6,250.6 | 3.03× faster |
| int64 | scalar 1,024 | 222.5 | 73.5 | 3.03× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,000.0 | 1,320.9 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| flip | 3 elements | 358.3 | 118.3 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,112.1 | 696.9 | 3.03× faster |
| sort | 3 elements, non-monotonic | 605.3 | 199.5 | 3.03× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,565.1 | 2,493.0 | 3.03× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 217,682.8 | 71,721.0 | 3.04× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,675.5 | 880.7 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,482.8 | 816.4 | 3.04× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,257,749.0 | 742,389.6 | 3.04× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 381.5 | 125.3 | 3.05× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,572.8 | 1,172.7 | 3.05× faster |
| frombuffer.offset | 3 elements | 419.8 | 137.8 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,845.7 | 605.5 | 3.05× faster |
| Output reuse: hypot | 8 × 3, float64 | 406.8 | 133.3 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 950.0 | 3.05× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,489.5 | 487.5 | 3.06× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.4 | 185.9 | 3.06× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,996.7 | 3,923.0 | 3.06× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,177.0 | 1,037.5 | 3.06× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,995.0 | 650.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,450.0 | 3.07× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,058.4 | 1,320.8 | 3.07× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,144.8 | 697.8 | 3.07× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,075.3 | 349.5 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 3,900.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 3,900.0 | 3.08× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 541.8 | 175.8 | 3.08× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,030.8 | 983.1 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,094.3 | 1,003.5 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.5 | 600.0 | 3.08× faster |
| fliplr | 3 elements | 285.5 | 92.5 | 3.09× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,192.2 | 6,217.3 | 3.09× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,270.4 | 34,403.9 | 3.09× faster |
| Output reuse: fmax | 8 × 3, float64 | 345.3 | 111.7 | 3.09× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 397.0 | 128.5 | 3.09× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,200.9 | 2,653.0 | 3.09× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 404.3 | 130.8 | 3.09× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,466.7 | 1,766.8 | 3.09× faster |
| 3D vector subtraction | pre-existing rows | 278.4 | 89.9 | 3.10× faster |
| fliplr | 1,024 elements | 285.0 | 92.0 | 3.10× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 400.0 | 3.10× faster |
| logical xor | 1,024 elements | 866.6 | 279.5 | 3.10× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,153.3 | 371.8 | 3.10× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,939.3 | 625.0 | 3.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,182.0 | 1,025.3 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,150.5 | 2,300.0 | 3.11× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,829.2 | 5,088.1 | 3.11× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,500.0 | 1,766.7 | 3.11× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 209,002.8 | 67,100.8 | 3.11× faster |
| integer operator.not equal | 3 elements, int64 | 268.6 | 86.2 | 3.12× faster |
| Output reuse: fabs | 8 × 3, float64 | 227.5 | 73.0 | 3.12× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,281.1 | 1,372.8 | 3.12× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,810.4 | 9,235.1 | 3.12× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 211,882.8 | 67,881.0 | 3.12× faster |
| integer operator.less | 3 elements, int64 | 276.4 | 88.5 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| integer operator.equal | 3 elements, int64 | 267.1 | 85.4 | 3.13× faster |
| integer operator.less equal | 3 elements, int64 | 266.5 | 85.1 | 3.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,900.3 | 606.8 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,326.5 | 423.5 | 3.13× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,140.5 | 1,002.5 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 656.3 | 209.4 | 3.13× faster |
| array equiv | 1,024 elements | 1,315.3 | 418.5 | 3.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 7,257.6 | 2,308.0 | 3.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,259.0 | 717.6 | 3.15× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,114.3 | 671.4 | 3.15× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.1 | 2,210.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 25,862.9 | 8,187.6 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,315.3 | 416.0 | 3.16× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.2 | 83.9 | 3.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.9 | 424.6 | 3.16× faster |
| Array protocol: iter | 3 int64 elements | 448.0 | 141.5 | 3.17× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 25,725.4 | 8,125.1 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 599.9 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 599.9 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 599.9 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| trace | 32 × 32 | 763.8 | 241.0 | 3.17× faster |
| 3D vector component-wise division | pre-existing rows | 266.0 | 83.9 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,229.7 | 703.1 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 345.8 | 109.0 | 3.17× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,765.4 | 15,363.7 | 3.17× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 426.6 | 134.4 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 116,651.5 | 36,718.7 | 3.18× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,443.1 | 2,341.0 | 3.18× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,749.1 | 12,500.7 | 3.18× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,104.8 | 661.9 | 3.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,941.0 | 609.5 | 3.18× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 544.9 | 171.1 | 3.18× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 210,422.8 | 65,920.8 | 3.19× faster |
| array equal | 1,024 elements | 1,182.8 | 370.3 | 3.19× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,109.5 | 346.8 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| integer operator.greater | 3 elements, int64 | 272.5 | 85.1 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,840.3 | 574.2 | 3.20× faster |
| count nonzero | 1,024 elements | 511.3 | 159.5 | 3.21× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 138,996.5 | 43,358.3 | 3.21× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,984.3 | 618.5 | 3.21× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 118,341.3 | 36,887.5 | 3.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 680.5 | 211.7 | 3.21× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,939.1 | 2,159.0 | 3.21× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 134,401.6 | 41,800.6 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,953.9 | 607.4 | 3.22× faster |
| integer remainder | 1,024 elements, int64 | 1,652.1 | 513.5 | 3.22× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.5 | 177.0 | 3.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 716.8 | 222.7 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,000.0 | 3.22× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,203.0 | 373.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,187.9 | 678.9 | 3.22× faster |
| integer pow | 1,024 elements, int64 | 1,509.7 | 468.3 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,936.7 | 600.4 | 3.23× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 2,520.0 | 780.0 | 3.23× faster |
| fromiter | 1,024 elements | 14,193.7 | 4,393.1 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 556.3 | 171.9 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 141,108.8 | 43,573.3 | 3.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,200.4 | 679.3 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 1,250.0 | 3.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,700.4 | 833.2 | 3.24× faster |
| random.rand | 3 elements | 470.3 | 145.0 | 3.24× faster |
| integer operator.greater equal | 3 elements, int64 | 278.5 | 85.8 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,787.5 | 550.8 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,825.0 | 869.5 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,937.9 | 903.9 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.5 | 1,200.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.5 | 800.0 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.8 | 953.9 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.5 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,255.3 | 1,001.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,807.9 | 863.3 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,932.1 | 901.2 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,845.4 | 874.2 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,959.8 | 909.4 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,928.2 | 899.2 | 3.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,901.6 | 583.6 | 3.26× faster |
| integer power | 1,024 elements, int64 | 1,519.9 | 466.2 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 690.0 | 3.26× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,162.8 | 1,582.5 | 3.26× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,500.1 | 1,072.8 | 3.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,833.6 | 868.0 | 3.26× faster |
| operator.right shift | 3 elements | 268.7 | 82.3 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,656.7 | 5,403.8 | 3.27× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 45,620.6 | 13,960.2 | 3.27× faster |
| integer operator.add | 3 elements, int64 | 263.5 | 80.6 | 3.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.2 | 83.2 | 3.27× faster |
| broadcast arrays | 1,024 elements | 931.3 | 284.8 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,946.1 | 900.8 | 3.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,256.7 | 689.9 | 3.27× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,149,827.6 | 657,128.4 | 3.27× faster |
| random.randint | 1,024 elements | 8,866.1 | 2,709.8 | 3.27× faster |
| random.rand | 1,024 elements | 3,958.8 | 1,209.8 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,186.0 | 667.8 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,938.7 | 897.7 | 3.27× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 258,413.6 | 78,844.3 | 3.28× faster |
| integer operator.multiply | 3 elements, int64 | 264.5 | 80.7 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 899.9 | 3.28× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,928.5 | 587.8 | 3.28× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,615.5 | 796.3 | 3.28× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,923.7 | 4,536.1 | 3.29× faster |
| mean: empty rows | 10,000 elements | 7,749.6 | 2,355.3 | 3.29× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,930.3 | 586.5 | 3.29× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,853.4 | 3,601.5 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,014.3 | 1,521.8 | 3.30× faster |
| trace | 1 × 3 | 757.5 | 229.8 | 3.30× faster |
| vstack | 3 elements | 1,271.5 | 385.5 | 3.30× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,487.8 | 1,360.3 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.6 | 171.9 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.5 | 4,600.0 | 3.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,976.2 | 900.4 | 3.31× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,145.6 | 1,555.8 | 3.31× faster |
| integer operator.subtract | 3 elements, int64 | 266.5 | 80.5 | 3.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,696.5 | 814.9 | 3.31× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,787.9 | 7,787.6 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,625.4 | 7,712.5 | 3.32× faster |
| logical not | 1,024 elements | 704.5 | 211.9 | 3.32× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,812.9 | 7,762.5 | 3.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.0 | 163.3 | 3.33× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,057.5 | 1,520.8 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,932.1 | 881.3 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 857.0 | 257.5 | 3.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 333.8 | 100.3 | 3.33× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 260,725.8 | 78,273.6 | 3.33× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 25,900.4 | 7,775.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.5 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.5 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.5 | 600.0 | 3.33× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,645.0 | 493.0 | 3.34× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 531.5 | 159.3 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 650.0 | 3.34× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 259,835.1 | 77,829.2 | 3.34× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,837.8 | 7,737.6 | 3.34× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,837.9 | 7,737.6 | 3.34× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,630.0 | 488.0 | 3.34× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,662.9 | 7,675.0 | 3.34× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 36,117.0 | 10,788.1 | 3.35× faster |
| broadcast arrays | 3 elements | 946.0 | 282.5 | 3.35× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,615.1 | 780.0 | 3.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 4,800.5 | 3.35× faster |
| matmul | 3 elements | 447.5 | 133.3 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,026.2 | 901.6 | 3.36× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,159.8 | 643.3 | 3.36× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,163.2 | 643.9 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,882.1 | 560.2 | 3.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,550.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,400.0 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 550.0 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,400.0 | 3.36× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,775.4 | 7,662.6 | 3.36× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 386,705.0 | 114,821.4 | 3.37× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,505.3 | 743.9 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,174.8 | 645.5 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 540.0 | 3.37× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,695.1 | 2,282.5 | 3.37× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 869.3 | 257.8 | 3.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,363.7 | 700.8 | 3.37× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 123,945,332.0 | 36,745,530.2 | 3.37× faster |
| flatnonzero | 3 elements | 757.5 | 224.5 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| operator.xor | 3 elements | 275.0 | 81.5 | 3.38× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,911.0 | 1,157.5 | 3.38× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,526.5 | 35,949.0 | 3.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,040.9 | 2,080.8 | 3.38× faster |
| diff | 1,024 elements | 1,646.5 | 486.5 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,197.3 | 944.5 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,578.6 | 3,117.8 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 572.7 | 168.7 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,150.0 | 3.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.1 | 158.6 | 3.40× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,405.9 | 20,122.3 | 3.40× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 269,704.2 | 79,335.3 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: full dtype | 8 × 3, int64 | 651.0 | 191.3 | 3.40× faster |
| operator.left shift | 3 elements | 284.2 | 83.5 | 3.40× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,472.4 | 3,363.3 | 3.41× faster |
| vecdot | 3 elements | 442.8 | 129.8 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.5 | 600.0 | 3.42× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,365.5 | 35,800.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,649.2 | 773.7 | 3.42× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,760.0 | 514.0 | 3.42× faster |
| integer mod | 1,024 elements, int64 | 1,649.5 | 480.8 | 3.43× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,431.9 | 3,330.5 | 3.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 277,735.8 | 80,904.4 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,900.0 | 2,300.0 | 3.43× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 819.3 | 238.5 | 3.44× faster |
| positive | 1,024 elements | 664.7 | 193.4 | 3.44× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 257,908.1 | 74,931.3 | 3.44× faster |
| array equiv | 3 elements | 1,048.3 | 304.3 | 3.45× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,816.6 | 1,978.0 | 3.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 278,177.8 | 80,644.6 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,673.9 | 775.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,087.8 | 604.0 | 3.46× faster |
| Array method: sum | 1,024 elements | 534.6 | 154.6 | 3.46× faster |
| random.uniform | 1,024 elements | 4,753.3 | 1,374.0 | 3.46× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,833.4 | 529.2 | 3.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,300.0 | 3.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,901.0 | 4,300.0 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,683.0 | 485.5 | 3.47× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,263.2 | 652.6 | 3.47× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 281,088.1 | 81,032.6 | 3.47× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,337.5 | 1,250.1 | 3.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 157.8 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 950.5 | 3.47× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,677.6 | 74,359.5 | 3.48× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,302,015.2 | 1,235,855.8 | 3.48× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,370.8 | 393.8 | 3.48× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,676.8 | 481.5 | 3.48× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,956.0 | 561.0 | 3.49× faster |
| cumprod | 1,024 elements | 4,603.1 | 1,317.8 | 3.49× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,968.0 | 563.0 | 3.50× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,820.9 | 520.8 | 3.50× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.5 | 556.3 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 770.8 | 220.0 | 3.50× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,096.0 | 598.3 | 3.50× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,337.5 | 1,237.6 | 3.50× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,977.0 | 564.0 | 3.51× faster |
| Output reuse: divide | 8 × 3, float64 | 351.5 | 100.3 | 3.51× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,482.5 | 3,274.3 | 3.51× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,298.3 | 1,510.5 | 3.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 576.2 | 164.1 | 3.51× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 7,277.1 | 2,071.5 | 3.51× faster |
| diff | 3 elements | 1,389.8 | 395.5 | 3.51× faster |
| Output reuse: positive | 512 × 3, float64 | 739.0 | 210.3 | 3.51× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,643.6 | 1,320.5 | 3.52× faster |
| Output reuse: logical not | 512 × 3, float64 | 861.0 | 244.8 | 3.52× faster |
| identity | 32 × 32 | 1,425.0 | 404.8 | 3.52× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,010.6 | 1,422.8 | 3.52× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,906.0 | 541.0 | 3.52× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 261,161.3 | 74,103.3 | 3.52× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 810,010.4 | 229,742.8 | 3.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 359.8 | 102.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,385.6 | 675.8 | 3.53× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,345.6 | 4,063.7 | 3.53× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,345.6 | 4,063.7 | 3.53× faster |
| allclose | 128 × 128, strided float64, broadcast column | 50,642.9 | 14,325.2 | 3.54× faster |
| Arguments: take clip | 8 × 3, float64 | 747.8 | 211.5 | 3.54× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,134.3 | 886.5 | 3.54× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,991.0 | 563.0 | 3.54× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,312.4 | 1,501.8 | 3.54× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,079.0 | 587.3 | 3.54× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,962.5 | 554.2 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,200.0 | 3.55× faster |
| isclose | 128 × 128, strided float64, broadcast column | 48,136.4 | 13,574.2 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,901.0 | 1,100.0 | 3.55× faster |
| take | 1,024 elements | 1,418.0 | 399.3 | 3.55× faster |
| ones like | 1,024 elements | 1,042.0 | 293.3 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,690.1 | 1,600.1 | 3.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,239.8 | 348.5 | 3.56× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,258,456.0 | 353,564.6 | 3.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 360.5 | 101.3 | 3.56× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,432.3 | 682.8 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,625.0 | 456.0 | 3.56× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,414.5 | 677.4 | 3.56× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,791.1 | 1,344.0 | 3.56× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,769.0 | 496.0 | 3.57× faster |
| Output reuse: mean | 512 × 3, float64 | 6,142.6 | 1,722.3 | 3.57× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,777.0 | 498.0 | 3.57× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,825.6 | 1,072.0 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.3 | 144.1 | 3.57× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 680.0 | 190.5 | 3.57× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,125.0 | 875.0 | 3.57× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 239,183.0 | 66,940.8 | 3.57× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 226,983.0 | 63,520.8 | 3.57× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,400.1 | 1,510.6 | 3.57× faster |
| arange: float stop | 10,000 elements | 3,664.3 | 1,025.0 | 3.57× faster |
| remainder | 1,024 elements | 5,153.2 | 1,439.6 | 3.58× faster |
| ix | 1,024 elements | 1,651.5 | 460.5 | 3.59× faster |
| mod | 1,024 elements | 4,900.6 | 1,365.8 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| ravel multi index | 3 elements | 634.3 | 176.8 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.5 | 1,700.0 | 3.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 689.3 | 191.8 | 3.59× faster |
| argmax | 1,024 elements | 1,108.5 | 308.3 | 3.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 620.0 | 3.60× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,886.4 | 3,025.5 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 300.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,268,376.4 | 352,324.6 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.5 | 500.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 735.2 | 203.9 | 3.61× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 470.8 | 130.5 | 3.61× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,869.0 | 518.0 | 3.61× faster |
| Output reuse: add | 8 × 3, float64 | 404.5 | 112.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.5 | 900.0 | 3.61× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 37,242,459.3 | 10,301,814.8 | 3.62× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 841.3 | 232.5 | 3.62× faster |
| Array method: any | 1,024 elements | 901.5 | 248.5 | 3.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,682.5 | 463.8 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,878.0 | 517.0 | 3.63× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 220.0 | 3.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,887.0 | 517.0 | 3.65× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,010.3 | 276.8 | 3.65× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 124,635.3 | 34,101.8 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.5 | 1,900.0 | 3.66× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 7,235.6 | 1,977.5 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.0 | 145.4 | 3.66× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,141.7 | 858.3 | 3.66× faster |
| Output reuse: left shift | 512 × 3, int64 | 701.0 | 191.5 | 3.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,625,193.6 | 716,889.2 | 3.66× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,223.1 | 333.9 | 3.66× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,726.8 | 471.3 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.8 | 204.7 | 3.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,352,490.2 | 641,368.4 | 3.67× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,941.8 | 1,619.3 | 3.67× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,439.1 | 2,026.0 | 3.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 341.5 | 93.0 | 3.67× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,090.3 | 569.2 | 3.67× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,825.2 | 3,487.6 | 3.68× faster |
| squared length | 128 values, packed bool | 204.3 | 55.5 | 3.68× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 42,379.5 | 11,512.6 | 3.68× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,686.0 | 458.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.1 | 137.5 | 3.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,422.8 | 657.0 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,973.1 | 2,431.5 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 501.0 | 135.7 | 3.69× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 121,736.8 | 32,945.0 | 3.70× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 42,485.5 | 11,496.1 | 3.70× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 105,216.3 | 28,458.4 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 502.5 | 135.9 | 3.70× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,300.1 | 1,433.4 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,655.5 | 718.0 | 3.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,125.3 | 4,630.1 | 3.70× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,857.6 | 1,313.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,471.5 | 668.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,958.4 | 529.2 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.5 | 500.0 | 3.70× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,835,222.0 | 1,305,956.6 | 3.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,191.4 | 591.8 | 3.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,699.2 | 458.6 | 3.71× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,927.0 | 520.0 | 3.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 345.3 | 93.0 | 3.71× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 126,597.4 | 34,088.7 | 3.71× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,644.6 | 1,249.5 | 3.72× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,491.8 | 401.3 | 3.72× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,646,033.8 | 711,289.2 | 3.72× faster |
| Arguments: take wrap | 8 × 3, float64 | 755.0 | 202.8 | 3.72× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 9,310.2 | 2,500.0 | 3.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,950.4 | 792.2 | 3.72× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,393.1 | 1,447.4 | 3.73× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,688.0 | 453.0 | 3.73× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,749.3 | 1,274.5 | 3.73× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 107,557.1 | 28,847.6 | 3.73× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,860.1 | 1,300.1 | 3.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,133.6 | 570.7 | 3.74× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,079.4 | 288.7 | 3.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.6 | 112.5 | 3.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,972.7 | 527.4 | 3.74× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,670.6 | 1,248.5 | 3.74× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,655.0 | 442.0 | 3.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,835.0 | 490.0 | 3.74× faster |
| ix | 3 elements | 1,638.4 | 437.3 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,941.8 | 1,317.8 | 3.75× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,694.3 | 1,250.3 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,915.1 | 510.0 | 3.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,115.7 | 563.3 | 3.76× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,735.1 | 728.1 | 3.76× faster |
| count nonzero | 16,384 values, packed bool | 854.8 | 227.5 | 3.76× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,108.8 | 1,359.7 | 3.76× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,272.3 | 32,780.2 | 3.76× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,777.5 | 6,056.6 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.1 | 136.1 | 3.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 181,064.2 | 48,136.7 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,143.8 | 835.6 | 3.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,262.3 | 334.8 | 3.77× faster |
| identity | 2 × 2 | 1,119.3 | 296.8 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.4 | 134.8 | 3.77× faster |
| Arguments: full like dtype | 8 × 3, int64 | 816.8 | 216.5 | 3.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,999.2 | 529.7 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 925.8 | 245.3 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,398.5 | 899.5 | 3.78× faster |
| array equal | 3 elements | 886.8 | 234.5 | 3.78× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,081.3 | 5,837.6 | 3.78× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,665.0 | 440.0 | 3.78× faster |
| squared length | 16,384 values, packed bool | 846.8 | 223.8 | 3.78× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 23,144.3 | 6,110.6 | 3.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,401.6 | 1,161.7 | 3.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.8 | 134.5 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 527.7 | 139.3 | 3.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,585.1 | 1,209.5 | 3.79× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,050.2 | 47,207.4 | 3.79× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 253,903.2 | 66,880.8 | 3.80× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,255.1 | 1,120.8 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 14,890.2 | 3,917.5 | 3.80× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,295.1 | 1,129.8 | 3.80× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,856.2 | 750.9 | 3.80× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,193.1 | 1,364.9 | 3.80× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,601.4 | 6,985.3 | 3.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.0 | 113.2 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.5 | 800.0 | 3.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,041.8 | 535.2 | 3.82× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,249.8 | 589.5 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 523.0 | 137.0 | 3.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,117.0 | 20,446.8 | 3.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,436.0 | 1,161.0 | 3.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 243,383.0 | 63,520.8 | 3.83× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 849.8 | 221.8 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 599.9 | 3.83× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,056.5 | 10,444.6 | 3.84× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,903.0 | 496.0 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,110.1 | 1,330.0 | 3.84× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,625.2 | 3,545.9 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 524.2 | 136.4 | 3.84× faster |
| rollaxis | 1 × 3 | 512.8 | 133.3 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 434.9 | 113.0 | 3.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,125.1 | 1,850.0 | 3.85× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 24,042.6 | 6,238.6 | 3.85× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,207.1 | 572.7 | 3.85× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,071.5 | 278.0 | 3.85× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,762.3 | 457.0 | 3.86× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,657.2 | 1,985.7 | 3.86× faster |
| interp.unordered | 3 elements | 569.8 | 147.8 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| divmod | 3 elements | 560.6 | 145.2 | 3.86× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,572.7 | 3,509.3 | 3.87× faster |
| rollaxis | 16 × 64 | 513.5 | 132.8 | 3.87× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,868.1 | 1,258.0 | 3.87× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,325.3 | 1,116.8 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector addition | existing row, tuple as left operand | 427.6 | 110.3 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.8 | 136.6 | 3.88× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,118.3 | 27,108.4 | 3.88× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 213,142.8 | 54,940.8 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,645.0 | 681.6 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 527.7 | 136.0 | 3.88× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,290.0 | 590.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| integer operator.matmul | 3 elements, int64 | 463.6 | 119.2 | 3.89× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,890.3 | 5,884.1 | 3.89× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,652.5 | 1,966.7 | 3.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,105.1 | 1,310.1 | 3.90× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 463.0 | 118.8 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 999.9 | 3.90× faster |
| Arguments: full like shape | 8 × 3, float64 | 811.3 | 208.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,958.6 | 757.8 | 3.90× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,926.0 | 493.0 | 3.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,709.0 | 437.1 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 804.0 | 205.5 | 3.91× faster |
| where | 1,024 elements | 1,083.2 | 276.6 | 3.92× faster |
| squared distance | 1,024 elements | 1,385.7 | 353.3 | 3.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,192.2 | 558.6 | 3.92× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 891.3 | 227.0 | 3.93× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,913.6 | 27,188.9 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.3 | 110.2 | 3.93× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 893.5 | 226.5 | 3.94× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,434.0 | 868.8 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 642.6 | 162.5 | 3.95× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,456.2 | 1,379.0 | 3.96× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 643.8 | 162.5 | 3.96× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,919.6 | 1,241.3 | 3.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 644.5 | 162.5 | 3.97× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,979.3 | 498.5 | 3.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 535.5 | 134.6 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 640.6 | 160.9 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 646.9 | 162.5 | 3.98× faster |
| Arguments: ones like shape | 8 × 3, float64 | 816.5 | 205.0 | 3.98× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,622.3 | 657.8 | 3.99× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,608.5 | 403.3 | 3.99× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,032.1 | 509.4 | 3.99× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 6,072.3 | 1,520.3 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 550.5 | 4.00× faster |
| stack | 1,024 elements | 1,912.7 | 478.6 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.5 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 454.0 | 113.5 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,815.7 | 27,198.6 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,342.6 | 835.2 | 4.00× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,397.6 | 27,076.4 | 4.00× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,033.0 | 507.5 | 4.01× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,352.8 | 26,295.4 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as left operand | 432.5 | 107.9 | 4.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 748.4 | 186.7 | 4.01× faster |
| count nonzero | 128 values, packed bool | 206.5 | 51.5 | 4.01× faster |
| integer divide | 3 elements, int64 | 518.1 | 129.1 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 550.4 | 136.9 | 4.02× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,528.0 | 380.0 | 4.02× faster |
| linalg.norm | 1,024 elements | 1,257.4 | 312.4 | 4.02× faster |
| Arguments: ones dtype | 8 × 3, int64 | 634.0 | 157.5 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 752.0 | 186.7 | 4.03× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,377.1 | 341.7 | 4.03× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 211,182.6 | 52,380.6 | 4.03× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,325.3 | 1,072.5 | 4.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 756.3 | 187.5 | 4.03× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 636.7 | 157.8 | 4.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,711.0 | 423.8 | 4.04× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,531.0 | 379.0 | 4.04× faster |
| matmul | 1,024 elements | 887.3 | 219.5 | 4.04× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 950.0 | 4.05× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,368.8 | 337.5 | 4.06× faster |
| where | 3 elements | 499.9 | 123.1 | 4.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 743.0 | 182.8 | 4.06× faster |
| integer true divide | 3 elements, int64 | 523.0 | 128.6 | 4.07× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 750.0 | 4.07× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 638.7 | 157.0 | 4.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,824.6 | 448.4 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 788.7 | 193.8 | 4.07× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 661.7 | 162.5 | 4.07× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 748.1 | 183.6 | 4.07× faster |
| hstack | 1,024 elements | 1,400.9 | 343.8 | 4.08× faster |
| broadcast shapes | 1,024 elements | 904.0 | 221.8 | 4.08× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,992.1 | 26,216.1 | 4.08× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,097.6 | 2,229.0 | 4.08× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,174.0 | 287.5 | 4.08× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,035.6 | 498.4 | 4.08× faster |
| 3D vector addition | indexed row, tuple as right operand | 564.6 | 138.2 | 4.08× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,323.3 | 813.0 | 4.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 727.8 | 178.0 | 4.09× faster |
| full like | 3 elements | 614.5 | 150.3 | 4.09× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,847.0 | 451.0 | 4.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,850.0 | 451.0 | 4.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 644.5 | 157.0 | 4.10× faster |
| operator.matmul | 3 elements | 448.5 | 109.3 | 4.11× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,491.6 | 849.5 | 4.11× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,477.3 | 1,089.3 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,466.3 | 14,688.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 774.2 | 187.9 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.9 | 108.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.5 | 4.12× faster |
| Array method: sum | 3 elements | 378.4 | 91.8 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 714.1 | 172.7 | 4.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,326.6 | 562.5 | 4.14× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,882.0 | 455.0 | 4.14× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,648.3 | 1,123.8 | 4.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,219.2 | 536.3 | 4.14× faster |
| repeat | 1,024 elements | 1,903.3 | 459.8 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| arange: float dtype | 10,000 elements | 3,692.8 | 891.3 | 4.14× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,984.3 | 1,443.9 | 4.14× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,444.8 | 348.3 | 4.15× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 870.1 | 4.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 782.0 | 188.3 | 4.15× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,133.3 | 512.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,661.1 | 1,117.8 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 428.4 | 102.6 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 724.6 | 173.4 | 4.18× faster |
| squared length | 128 values, stepped bool | 234.0 | 56.0 | 4.18× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,889.5 | 4,280.1 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 732.0 | 175.0 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 732.0 | 175.0 | 4.18× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,276.4 | 2,934.0 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 761.7 | 182.0 | 4.18× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,487.8 | 594.3 | 4.19× faster |
| full | 3 elements | 493.3 | 117.8 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 727.4 | 173.4 | 4.19× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,197.7 | 523.8 | 4.20× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,384.4 | 568.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 196.9 | 46.9 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.7 | 106.6 | 4.21× faster |
| 2D vector addition | existing row, tuple as right operand | 444.8 | 105.6 | 4.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,661.8 | 1,106.0 | 4.21× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 410,005.2 | 97,221.2 | 4.22× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,139.5 | 742.8 | 4.23× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,018.5 | 3,314.8 | 4.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,678.6 | 1,105.8 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 198.5 | 46.9 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 448.5 | 105.7 | 4.24× faster |
| deg2rad | 1,024 elements | 1,210.0 | 285.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 776.6 | 182.8 | 4.25× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,721.0 | 405.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.5 | 1,200.0 | 4.25× faster |
| interp | 3 elements | 572.8 | 134.8 | 4.25× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,622.8 | 1,086.8 | 4.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,709.3 | 1,106.3 | 4.26× faster |
| rad2deg | 1,024 elements | 1,198.0 | 281.3 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 778.5 | 182.8 | 4.26× faster |
| broadcast shapes | 3 elements | 903.5 | 211.8 | 4.27× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,451.3 | 574.3 | 4.27× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 105,045.7 | 24,608.3 | 4.27× faster |
| radians | 1,024 elements | 1,204.5 | 282.0 | 4.27× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,607.1 | 1,078.3 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.5 | 1,100.0 | 4.27× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,223.1 | 286.2 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,412.8 | 1,032.0 | 4.28× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,453.1 | 1,041.0 | 4.28× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,346.1 | 1,483.5 | 4.28× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,526.7 | 2,690.3 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| indices | 32 × 32 | 2,497.8 | 581.5 | 4.30× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,425.1 | 1,030.0 | 4.30× faster |
| Output reuse: round | 512 × 3, float64 | 888.5 | 206.5 | 4.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,335.2 | 542.2 | 4.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,072.3 | 713.3 | 4.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,674.3 | 620.7 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 195.3 | 45.3 | 4.31× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,343.1 | 1,007.5 | 4.31× faster |
| around | 1,024 elements | 908.8 | 210.8 | 4.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,405.9 | 557.8 | 4.31× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,467.6 | 1,035.5 | 4.31× faster |
| meshgrid | two 32-element vectors | 8,396.1 | 1,945.0 | 4.32× faster |
| Output reuse: less equal | 8 × 3, float64 | 348.0 | 80.5 | 4.32× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,295.1 | 761.0 | 4.33× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,755.0 | 405.0 | 4.33× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,914.1 | 671.9 | 4.34× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,499.1 | 1,037.0 | 4.34× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,070.1 | 246.4 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.1 | 108.5 | 4.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,206.3 | 507.8 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 196.9 | 45.3 | 4.34× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 400.0 | 4.35× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 286,103.8 | 65,760.8 | 4.35× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,763.2 | 635.1 | 4.35× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,404.6 | 1,011.8 | 4.35× faster |
| Arguments: searchsorted right | 8 elements | 723.3 | 166.0 | 4.36× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,803.8 | 24,023.3 | 4.36× faster |
| array | 1,024 elements | 19,336.2 | 4,430.5 | 4.36× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,914.0 | 438.0 | 4.37× faster |
| 3D vector addition | existing row, tuple as left operand | 466.7 | 106.8 | 4.37× faster |
| cumsum | 1,024 elements | 4,474.1 | 1,023.3 | 4.37× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,777.1 | 1,092.0 | 4.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 367.5 | 84.0 | 4.37× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,358.8 | 996.3 | 4.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.5 | 800.0 | 4.38× faster |
| integer true divide | 1,024 elements, int64 | 1,359.6 | 310.5 | 4.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 420.0 | 4.38× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,779.0 | 406.0 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.8 | 101.7 | 4.38× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 215,536.7 | 49,156.2 | 4.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,025.3 | 4,337.6 | 4.39× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,566.6 | 1,041.0 | 4.39× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 490.1 | 4.39× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 307.3 | 70.0 | 4.39× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,164.3 | 5,049.3 | 4.39× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 192.2 | 43.8 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,359.6 | 990.3 | 4.40× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,916.0 | 435.0 | 4.40× faster |
| Output reuse: less | 8 × 3, float64 | 349.5 | 79.3 | 4.41× faster |
| zeros like: dtype=bool | 8 elements | 795.0 | 180.0 | 4.42× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,065.0 | 467.5 | 4.42× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,613.1 | 1,043.0 | 4.42× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 25,487.9 | 5,762.6 | 4.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,137.7 | 4,325.1 | 4.42× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,232.3 | 278.5 | 4.43× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,586.8 | 810.3 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 25,525.2 | 5,762.6 | 4.43× faster |
| Output reuse: amax | 512 × 3, float64 | 8,554.1 | 1,930.5 | 4.43× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,795.0 | 405.0 | 4.43× faster |
| Output reuse: not equal | 8 × 3, float64 | 348.0 | 78.5 | 4.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,058.6 | 689.9 | 4.43× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,418.8 | 1,221.0 | 4.44× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,265.1 | 5,916.3 | 4.44× faster |
| Output reuse: equal | 8 × 3, float64 | 348.5 | 78.5 | 4.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,630.3 | 1,041.8 | 4.44× faster |
| vecdot | 1,024 elements | 901.3 | 202.8 | 4.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,380.3 | 5,915.1 | 4.46× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,405.3 | 763.5 | 4.46× faster |
| degrees | 1,024 elements | 1,269.9 | 284.6 | 4.46× faster |
| repeat | 3 elements | 639.5 | 143.2 | 4.46× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,301.8 | 739.5 | 4.46× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,302.4 | 515.6 | 4.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,247.0 | 725.5 | 4.48× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,825.1 | 630.0 | 4.48× faster |
| argwhere | 1,024 elements | 3,490.1 | 778.2 | 4.48× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 106,328.8 | 23,692.1 | 4.49× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,939.7 | 28,942.9 | 4.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,655.8 | 1,036.8 | 4.49× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,092.8 | 243.3 | 4.49× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 381.0 | 84.7 | 4.50× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 866,871.2 | 192,802.6 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| integer divide | 1,024 elements, int64 | 1,313.4 | 291.3 | 4.51× faster |
| 3D vector addition | existing row, tuple as right operand | 480.2 | 106.1 | 4.53× faster |
| Output reuse: greater | 8 × 3, float64 | 363.5 | 80.3 | 4.53× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,978.0 | 436.0 | 4.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 550.0 | 4.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.1 | 1,025.0 | 4.55× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 879,991.4 | 193,522.4 | 4.55× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,770.0 | 389.0 | 4.55× faster |
| all | 1,024 elements | 1,342.1 | 294.8 | 4.55× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,778.0 | 390.0 | 4.56× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,536.1 | 994.5 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,785.4 | 5,860.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,532.5 | 770.8 | 4.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,200.0 | 4.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,255.5 | 709.8 | 4.59× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,011.0 | 438.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,404.8 | 2,483.2 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,785.2 | 823.8 | 4.59× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,412.4 | 28,106.9 | 4.60× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 31,298.4 | 6,793.6 | 4.61× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,806.0 | 392.0 | 4.61× faster |
| 3D vector dot product | pre-existing rows | 362.5 | 78.7 | 4.61× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,070.2 | 1,100.0 | 4.61× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 180.0 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,711.8 | 804.8 | 4.61× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,438.5 | 744.8 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,500.9 | 2,490.3 | 4.62× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,381.1 | 732.0 | 4.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,800.0 | 389.0 | 4.63× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,795.4 | 6,220.1 | 4.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,336.8 | 720.3 | 4.63× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,996.1 | 1,941.0 | 4.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.5 | 1,100.0 | 4.64× faster |
| Array protocol: iter | 1,024 int64 elements | 23,125.3 | 4,986.8 | 4.64× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,027.0 | 437.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,892.2 | 623.4 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,900.8 | 625.0 | 4.64× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 382.0 | 82.3 | 4.64× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| 2D vector dot product | pre-existing rows | 359.7 | 77.3 | 4.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 861.3 | 185.2 | 4.65× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,077.2 | 1,091.2 | 4.65× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 380.0 | 4.66× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,660.6 | 23,112.6 | 4.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,846.1 | 825.0 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,675.2 | 2,502.8 | 4.66× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,264.8 | 699.5 | 4.67× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,811,183.2 | 387,045.0 | 4.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,710.6 | 790.2 | 4.70× faster |
| distance | 1,024 elements | 1,790.3 | 381.1 | 4.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 871.9 | 185.6 | 4.70× faster |
| integer operator.true divide | 3 elements, int64 | 564.5 | 120.1 | 4.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,296.0 | 699.5 | 4.71× faster |
| hypot | 1,024 elements | 4,369.9 | 926.7 | 4.72× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,357.8 | 711.5 | 4.72× faster |
| operator.matmul | 1,024 elements | 869.8 | 184.3 | 4.72× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,985.5 | 420.5 | 4.72× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,307.8 | 912.3 | 4.72× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,933.0 | 409.0 | 4.73× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,126.8 | 1,084.5 | 4.73× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 54,145.8 | 11,449.7 | 4.73× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,561.0 | 330.0 | 4.73× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,569.0 | 331.0 | 4.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 55,467.3 | 11,700.0 | 4.74× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,372.6 | 5,562.8 | 4.74× faster |
| 2D vector cross product | pre-existing rows | 347.9 | 73.3 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,804.1 | 2,487.1 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 207.8 | 43.7 | 4.75× faster |
| ptp | 1,024 elements | 1,620.3 | 341.0 | 4.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 55,634.3 | 11,700.3 | 4.75× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,741.0 | 366.0 | 4.76× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,865.7 | 27,280.3 | 4.76× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 718.0 | 150.8 | 4.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,295.4 | 6,140.1 | 4.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,562.5 | 21,885.1 | 4.78× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,744.0 | 365.0 | 4.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,836.0 | 802.4 | 4.78× faster |
| unique: return index | 512 elements | 8,750.1 | 1,830.0 | 4.78× faster |
| clip | 1,024 elements | 1,689.3 | 353.0 | 4.79× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,964.8 | 828.0 | 4.79× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,165.0 | 21,945.6 | 4.79× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,162.0 | 659.5 | 4.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,476.2 | 516.4 | 4.79× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,304.8 | 689.0 | 4.80× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,341.3 | 905.0 | 4.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,110.0 | 647.8 | 4.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,398.9 | 499.2 | 4.81× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,074.8 | 431.8 | 4.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.1 | 801.2 | 4.81× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,845.2 | 26,798.8 | 4.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,398.5 | 706.5 | 4.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,339.5 | 486.3 | 4.81× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 303,534.8 | 63,091.8 | 4.81× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 333.5 | 69.2 | 4.82× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 723.8 | 150.3 | 4.82× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,924.0 | 399.0 | 4.82× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 730.9 | 151.6 | 4.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,354.1 | 280.6 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.5 | 2,300.0 | 4.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,603.5 | 332.0 | 4.83× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,784.9 | 6,370.1 | 4.83× faster |
| Output reuse: radians | 512 × 3, float64 | 1,614.3 | 333.5 | 4.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,041.9 | 1,041.4 | 4.84× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,282.6 | 677.8 | 4.84× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,237.5 | 667.2 | 4.85× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,870,063.8 | 384,844.8 | 4.86× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,403.5 | 21,683.1 | 4.86× faster |
| stack | 3 elements | 1,330.4 | 273.5 | 4.86× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 300,692.1 | 61,756.1 | 4.87× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,300.0 | 4.87× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 195.0 | 4.87× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.8 | 301.5 | 4.88× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,700.2 | 3,421.5 | 4.88× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,516.0 | 718.0 | 4.90× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,434.5 | 700.5 | 4.90× faster |
| Output reuse: prod | 512 × 3, float64 | 4,545.8 | 926.3 | 4.91× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 17,305.7 | 3,525.5 | 4.91× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 9,300.2 | 1,890.0 | 4.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 1,400.0 | 4.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 407.3 | 82.5 | 4.94× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,210.7 | 2,676.0 | 4.94× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,231.3 | 654.5 | 4.94× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,256.8 | 5,113.9 | 4.94× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,644.5 | 10,029.9 | 4.95× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,174.6 | 640.0 | 4.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,260.6 | 657.0 | 4.96× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,161.1 | 1,240.0 | 4.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,332.6 | 670.3 | 4.97× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,683.5 | 338.0 | 4.98× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 8,627.6 | 1,731.5 | 4.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,697.3 | 340.5 | 4.98× faster |
| moveaxis | 16 × 64 | 2,031.0 | 407.3 | 4.99× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,783.8 | 357.0 | 5.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 399.8 | 80.0 | 5.00× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,384.8 | 677.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,613.6 | 722.8 | 5.00× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,812.9 | 5,162.5 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,529.0 | 6,896.1 | 5.01× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 165,800.6 | 33,111.7 | 5.01× faster |
| broadcast to | 1,024 elements | 1,625.3 | 324.3 | 5.01× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 302,766.9 | 60,276.0 | 5.02× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 251,314.7 | 50,022.4 | 5.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 404.8 | 80.5 | 5.03× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,698.3 | 337.8 | 5.03× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,889.5 | 574.5 | 5.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,271.9 | 450.4 | 5.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 450.0 | 5.04× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,195.5 | 633.0 | 5.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,924.3 | 578.9 | 5.05× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,354.3 | 663.5 | 5.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,651.3 | 721.8 | 5.06× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.1 | 340.0 | 5.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,068.8 | 606.3 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 750.0 | 5.07× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 113,772.7 | 22,446.3 | 5.07× faster |
| Output reuse: argmax | 8 × 3, float64 | 736.3 | 145.3 | 5.07× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 775.8 | 153.0 | 5.07× faster |
| broadcast to | 3 elements | 1,636.5 | 322.8 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 26,062.9 | 5,137.6 | 5.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,064.1 | 998.1 | 5.07× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 26,012.9 | 5,125.1 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,199.3 | 630.3 | 5.08× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,925.4 | 5,087.6 | 5.10× faster |
| dot | 3 elements | 396.0 | 77.6 | 5.10× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,560.2 | 2,460.1 | 5.11× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,592.4 | 22,052.1 | 5.11× faster |
| bincount | 1,024 elements | 1,261.8 | 247.0 | 5.11× faster |
| inner | 3 elements | 471.3 | 92.2 | 5.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,867.1 | 1,147.3 | 5.11× faster |
| Arguments: index range | 8 × 3, float64 | 1,480.8 | 289.5 | 5.11× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 117,183.0 | 22,889.5 | 5.12× faster |
| moveaxis | 1 × 3 | 2,048.3 | 400.0 | 5.12× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,069.6 | 21,866.8 | 5.13× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,974.8 | 775.3 | 5.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 797.7 | 155.5 | 5.13× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,875.0 | 365.0 | 5.14× faster |
| Output reuse: argmin | 8 × 3, float64 | 743.8 | 144.8 | 5.14× faster |
| interp | 1,024 elements | 3,365.0 | 654.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,480.6 | 21,869.1 | 5.14× faster |
| Arguments: allclose atol | 512 × 3, float64 | 12,665.2 | 2,460.1 | 5.15× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,451.5 | 670.0 | 5.15× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 330.5 | 64.1 | 5.16× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,888.0 | 366.0 | 5.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,976.6 | 770.3 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,149.3 | 997.3 | 5.16× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,126.2 | 22,285.3 | 5.17× faster |
| round | 1,024 elements | 924.3 | 178.9 | 5.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,243.3 | 1,207.3 | 5.17× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,109.3 | 600.3 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,595.9 | 57,960.0 | 5.19× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,317.2 | 253.9 | 5.19× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,992.0 | 19,458.5 | 5.19× faster |
| inner | 1,024 elements | 921.0 | 177.2 | 5.20× faster |
| Array method: mean | 1,024 elements | 1,580.5 | 304.0 | 5.20× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,159.6 | 1,183.0 | 5.21× faster |
| prod | 1,024 elements | 2,229.8 | 427.8 | 5.21× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 713.3 | 136.7 | 5.22× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 334.4 | 64.1 | 5.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,935.6 | 561.7 | 5.23× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,511.6 | 1,245.5 | 5.23× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,213.1 | 805.0 | 5.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,677.8 | 36,414.7 | 5.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,599.3 | 496.1 | 5.24× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,615.6 | 879.5 | 5.25× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,171.0 | 604.0 | 5.25× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,613.9 | 2,402.3 | 5.25× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 99,794.7 | 19,003.5 | 5.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,625.1 | 690.0 | 5.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,995.0 | 570.0 | 5.25× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,403.3 | 36,997.2 | 5.25× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,246.0 | 617.5 | 5.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.1 | 390.0 | 5.26× faster |
| dot | 1,024 elements | 832.2 | 158.1 | 5.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 727.0 | 137.5 | 5.29× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,160.2 | 2,110.1 | 5.29× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,220.2 | 2,120.1 | 5.29× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,705.1 | 888.8 | 5.29× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,192.6 | 602.0 | 5.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,281.6 | 805.8 | 5.31× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,396.5 | 638.8 | 5.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,476.2 | 464.1 | 5.34× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,058.0 | 947.4 | 5.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,070.0 | 200.0 | 5.35× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 209,709.9 | 39,193.8 | 5.35× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 117,887.7 | 22,016.0 | 5.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,628.2 | 490.6 | 5.36× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,898.1 | 726.0 | 5.37× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,155.1 | 1,146.3 | 5.37× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,957.8 | 1,109.5 | 5.37× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,725.6 | 1,252.3 | 5.37× faster |
| Output reuse: left shift | 8 × 3, int64 | 401.5 | 74.8 | 5.37× faster |
| nonzero | 1,024 elements | 2,296.8 | 427.0 | 5.38× faster |
| linspace: dtype=int64 | 512 samples | 3,955.1 | 735.0 | 5.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 340.0 | 5.38× faster |
| determinant | 32 × 32 | 6,394.6 | 1,187.3 | 5.39× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,417.6 | 1,191.3 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,164.5 | 587.1 | 5.39× faster |
| Output reuse: right shift | 8 × 3, int64 | 402.0 | 74.5 | 5.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,660.8 | 863.0 | 5.40× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,609.6 | 51,532.2 | 5.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.5 | 1,100.0 | 5.41× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,212.8 | 593.8 | 5.41× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,910.6 | 54,856.2 | 5.41× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,112.8 | 575.0 | 5.41× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,301.2 | 240.2 | 5.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 700.5 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,787.9 | 1,249.3 | 5.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.1 | 390.0 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 384.5 | 70.7 | 5.44× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,485.5 | 54,507.4 | 5.44× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,420.0 | 628.3 | 5.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 293,655.6 | 53,923.7 | 5.45× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,015.1 | 370.0 | 5.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,450.1 | 1,183.0 | 5.45× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,754.4 | 1,238.8 | 5.45× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,972.0 | 361.3 | 5.46× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,767.6 | 1,237.5 | 5.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,932.3 | 900.0 | 5.48× faster |
| squared length | 1,024 elements | 855.2 | 156.0 | 5.48× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,432.1 | 50,944.2 | 5.49× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,661.6 | 1,214.0 | 5.49× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,277.3 | 961.4 | 5.49× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 17,900.4 | 3,260.0 | 5.49× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,447.4 | 1,719.8 | 5.49× faster |
| linalg.det | 32 × 32 | 6,524.4 | 1,187.6 | 5.49× faster |
| flatnonzero | 1,024 elements | 2,695.8 | 489.0 | 5.51× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,964.1 | 1,804.4 | 5.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,515.7 | 455.5 | 5.52× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 294,175.4 | 53,241.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 850.5 | 5.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 297,307.5 | 53,775.2 | 5.53× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 297,869.0 | 53,854.7 | 5.53× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,298.4 | 53,546.8 | 5.53× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,435.6 | 259.4 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,247.4 | 1,670.3 | 5.54× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,929.8 | 347.8 | 5.55× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,298.8 | 234.0 | 5.55× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,080.8 | 553.3 | 5.57× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,534.1 | 993.8 | 5.57× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 291,724.2 | 52,367.4 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,355.7 | 6,344.6 | 5.57× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,015.1 | 720.0 | 5.58× faster |
| array split | 1,024 elements | 4,467.3 | 799.5 | 5.59× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,445.3 | 258.6 | 5.59× faster |
| split | 1,024 elements | 4,919.6 | 879.5 | 5.59× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,586.8 | 283.5 | 5.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,804.3 | 500.4 | 5.60× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,410.0 | 430.0 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,421.1 | 253.5 | 5.61× faster |
| diagflat | 32 elements | 2,615.3 | 466.3 | 5.61× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,356.3 | 1,131.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Arguments: unique options | 512 elements | 16,855.2 | 2,995.1 | 5.63× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 853.9 | 151.6 | 5.63× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 291,346.1 | 51,657.2 | 5.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 320.0 | 5.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 850.0 | 150.0 | 5.67× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,732.0 | 658.0 | 5.67× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,856.7 | 52,855.7 | 5.67× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,554.9 | 1,331.3 | 5.67× faster |
| mean: empty rows | 576 elements | 4,814.6 | 847.8 | 5.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 303,906.4 | 53,511.7 | 5.68× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,032.6 | 886.0 | 5.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 297,028.9 | 52,287.7 | 5.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.1 | 360.0 | 5.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,164.3 | 555.8 | 5.69× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,671.6 | 1,171.0 | 5.70× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 356.3 | 62.5 | 5.70× faster |
| isneginf | 1,024 elements | 1,187.5 | 208.3 | 5.70× faster |
| linspace: dtype=bool | 512 samples | 3,565.1 | 625.1 | 5.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 857.8 | 150.4 | 5.70× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,202.5 | 560.5 | 5.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,032.8 | 705.0 | 5.72× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,762.3 | 308.0 | 5.72× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 400.0 | 5.73× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,079.0 | 886.0 | 5.73× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 7,470.1 | 1,300.0 | 5.75× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,950.8 | 339.0 | 5.75× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.8 | 541.8 | 5.75× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,334.3 | 579.3 | 5.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 872.7 | 151.6 | 5.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,126.6 | 542.8 | 5.76× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,390.6 | 241.4 | 5.76× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,137.8 | 544.0 | 5.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,943.1 | 1,028.8 | 5.78× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,437.6 | 940.0 | 5.78× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 362.5 | 62.5 | 5.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,320.0 | 400.0 | 5.80× faster |
| Output reuse: stack | 512 × 3, float64 | 4,831.6 | 832.5 | 5.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,517.6 | 433.6 | 5.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,970.1 | 1,200.0 | 5.81× faster |
| 2D vector squared length | pre-existing rows | 407.4 | 70.0 | 5.82× faster |
| Output reuse: var | 512 × 3, float64 | 14,257.5 | 2,448.5 | 5.82× faster |
| Array method: mean | 3 elements | 1,416.8 | 243.0 | 5.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 310.0 | 5.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,297.6 | 564.8 | 5.84× faster |
| ravel multi index | 1,024 elements | 3,793.6 | 649.3 | 5.84× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,634.8 | 279.5 | 5.85× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 365.6 | 62.5 | 5.85× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,758.5 | 300.5 | 5.85× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,953.6 | 675.5 | 5.85× faster |
| array split | 3 elements | 3,863.1 | 658.8 | 5.86× faster |
| take | 3 elements | 679.8 | 115.8 | 5.87× faster |
| coplanar: integer points | 10,000 elements | 73,109.6 | 12,444.9 | 5.87× faster |
| meshgrid | two 3-element vectors | 7,715.6 | 1,312.8 | 5.88× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,870.3 | 2,525.0 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,827.8 | 310.0 | 5.90× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,786.9 | 5,047.3 | 5.90× faster |
| split | 3 elements | 4,415.1 | 748.0 | 5.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,993.3 | 676.5 | 5.90× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,176.8 | 538.0 | 5.90× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.4 | 225.8 | 5.91× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,409.5 | 576.3 | 5.92× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,546.8 | 936.5 | 5.92× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,385.3 | 2,595.0 | 5.93× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,213.0 | 204.3 | 5.94× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,149,233.2 | 698,129.0 | 5.94× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 210,442.6 | 35,360.4 | 5.95× faster |
| Output reuse: std | 512 × 3, float64 | 14,819.0 | 2,485.5 | 5.96× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,241.1 | 1,213.0 | 5.97× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,103.6 | 1,189.0 | 5.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,197.3 | 534.3 | 5.98× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,379.0 | 564.3 | 5.99× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,167.3 | 528.5 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| isclose | 1,024 elements | 10,583.9 | 1,763.3 | 6.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,577.8 | 596.0 | 6.00× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,192.8 | 1,031.5 | 6.00× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,350.9 | 891.2 | 6.00× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,048,046.2 | 340,764.4 | 6.01× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 209,922.6 | 34,880.6 | 6.02× faster |
| Output reuse: take | 512 × 3, float64 | 2,127.8 | 353.5 | 6.02× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,302.8 | 216.4 | 6.02× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,283.3 | 46,017.3 | 6.03× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,032.9 | 11,116.6 | 6.03× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,249.0 | 6,337.6 | 6.04× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,515.6 | 46,138.3 | 6.04× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 540.0 | 6.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 350.0 | 6.04× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,415.3 | 565.0 | 6.04× faster |
| zeros like | 1,024 elements | 958.1 | 158.3 | 6.05× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,926.4 | 46,087.3 | 6.05× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,650.6 | 767.0 | 6.06× faster |
| squared length | 3 elements | 429.1 | 70.6 | 6.08× faster |
| argmin | 1,024 elements | 1,102.8 | 181.3 | 6.08× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,153.5 | 8,405.9 | 6.09× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,658.6 | 765.5 | 6.09× faster |
| expand dims | 1,024 elements | 1,187.8 | 195.0 | 6.09× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,462.5 | 240.0 | 6.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,616.5 | 591.8 | 6.11× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,781.9 | 46,613.6 | 6.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,188.8 | 193.8 | 6.14× faster |
| expand dims | 3 elements | 1,195.5 | 194.3 | 6.15× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,573.3 | 418.0 | 6.16× faster |
| around | 3 elements | 740.8 | 120.2 | 6.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,476.8 | 564.0 | 6.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 843.4 | 136.7 | 6.17× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 215,182.8 | 34,880.4 | 6.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,697.8 | 599.3 | 6.17× faster |
| amin | 1,024 elements | 1,067.3 | 172.7 | 6.18× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,010.2 | 2,750.0 | 6.19× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,656.0 | 590.8 | 6.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,441.8 | 393.8 | 6.20× faster |
| Array protocol: contains | 1,024 int64 elements | 1,261.1 | 203.3 | 6.20× faster |
| outer | 3 elements | 1,080.3 | 173.8 | 6.22× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 280,069.8 | 45,019.1 | 6.22× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,340.0 | 535.0 | 6.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,711.6 | 594.0 | 6.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,648.5 | 903.1 | 6.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,948.9 | 45,211.3 | 6.26× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,390.1 | 1,180.0 | 6.26× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,998.3 | 638.0 | 6.27× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,238.9 | 4,027.1 | 6.27× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,191.3 | 668.8 | 6.27× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 372.7 | 59.4 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 700.0 | 6.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 276,642.8 | 44,004.6 | 6.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,056.8 | 486.0 | 6.29× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,227.8 | 44,384.6 | 6.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,337.1 | 689.0 | 6.29× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,676.3 | 1,853.5 | 6.30× faster |
| amax | 1,024 elements | 1,088.5 | 172.6 | 6.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,491.3 | 553.3 | 6.31× faster |
| searchsorted | 3 elements | 666.0 | 105.5 | 6.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,900.3 | 44,237.6 | 6.33× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,399.1 | 1,169.3 | 6.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,642.8 | 733.5 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 866.0 | 136.7 | 6.33× faster |
| Arguments: var correction | 512 × 3, float64 | 14,660.2 | 2,310.1 | 6.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| random.uniform | 3 elements | 1,187.8 | 187.0 | 6.35× faster |
| ones | 3 elements | 584.5 | 92.0 | 6.35× faster |
| Output reuse: amin | 512 × 3, float64 | 8,493.4 | 1,336.5 | 6.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,796.1 | 439.9 | 6.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,220.2 | 2,385.0 | 6.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,815.1 | 440.0 | 6.40× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,324.1 | 675.0 | 6.41× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,605.9 | 43,618.3 | 6.41× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 278,517.3 | 43,342.4 | 6.43× faster |
| Arguments: std correction | 512 × 3, float64 | 15,170.2 | 2,360.0 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,040.4 | 42,576.6 | 6.46× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,898.6 | 603.0 | 6.47× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,655.2 | 2,265.0 | 6.47× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,140.5 | 330.5 | 6.48× faster |
| linspace: endpoint=False | 512 samples | 2,855.0 | 440.1 | 6.49× faster |
| linspace: retstep=True | 512 samples | 3,050.1 | 470.0 | 6.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,691.3 | 260.0 | 6.50× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 479.8 | 73.7 | 6.51× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,031.2 | 42,422.8 | 6.51× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,415.1 | 830.0 | 6.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,362.2 | 515.2 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| ones like | 3 elements | 776.5 | 118.5 | 6.55× faster |
| hstack | 3 elements | 929.9 | 141.8 | 6.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,340.8 | 1,412.1 | 6.61× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,031.4 | 41,720.8 | 6.62× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,350.1 | 1,110.0 | 6.62× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 371,919.3 | 55,971.2 | 6.64× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,771.3 | 566.0 | 6.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,158.0 | 473.5 | 6.67× faster |
| diagflat | 3 elements | 2,340.8 | 349.8 | 6.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,453.9 | 515.6 | 6.70× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,143.8 | 618.5 | 6.70× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 369,573.0 | 55,018.7 | 6.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,725.3 | 2,340.1 | 6.72× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 394,213.5 | 58,559.1 | 6.73× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 364,534.9 | 54,119.7 | 6.74× faster |
| argsort | 3 elements, non-monotonic | 910.8 | 135.0 | 6.75× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,216.1 | 40,790.0 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.5 | 1,000.0 | 6.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,277.3 | 1,077.8 | 6.75× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,045.3 | 302.8 | 6.76× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 401,050.4 | 59,209.3 | 6.77× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,641.3 | 242.0 | 6.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,123.8 | 460.3 | 6.79× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,681.5 | 247.7 | 6.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,500.0 | 509.0 | 6.88× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,612.3 | 524.5 | 6.89× faster |
| sum | 1,024 elements | 1,148.5 | 166.6 | 6.89× faster |
| linspace | 1,024 elements | 3,251.2 | 470.7 | 6.91× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,673.5 | 242.0 | 6.92× faster |
| Array method: all | 3 elements | 620.2 | 89.7 | 6.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 377,521.6 | 54,549.4 | 6.92× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 22,580.2 | 3,260.0 | 6.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 493.8 | 71.0 | 6.95× faster |
| logical and: int64 / int scalar | 576 elements | 1,156.8 | 165.3 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.5 | 1,000.0 | 7.00× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,966.6 | 565.8 | 7.01× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,635.1 | 25,755.8 | 7.01× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,481.2 | 26,124.3 | 7.02× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.1 | 400.0 | 7.03× faster |
| isneginf | 3 elements | 840.8 | 119.3 | 7.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 950.0 | 7.05× faster |
| allclose | 1,024 elements | 12,288.4 | 1,734.5 | 7.08× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,047.6 | 711.5 | 7.09× faster |
| tile | 1,024 elements | 2,313.5 | 326.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,062.4 | 28,693.6 | 7.11× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,285.1 | 740.0 | 7.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.5 | 1,050.0 | 7.14× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,860.0 | 400.1 | 7.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,150.0 | 1,000.0 | 7.15× faster |
| round | 3 elements | 679.3 | 95.0 | 7.15× faster |
| argmax | 3 elements | 809.3 | 113.0 | 7.16× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,713.0 | 239.0 | 7.17× faster |
| isposinf | 1,024 elements | 1,507.3 | 210.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| logical and: int64 / int scalar first | 576 elements | 1,213.5 | 168.5 | 7.20× faster |
| argmin | 3 elements | 830.5 | 115.3 | 7.21× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 63,160.8 | 8,760.2 | 7.21× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,876.1 | 531.8 | 7.29× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.5 | 1,700.0 | 7.29× faster |
| cumsum | 3 elements | 1,022.8 | 140.0 | 7.31× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 450.0 | 7.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.8 | 334.4 | 7.33× faster |
| linspace: dtype=int64 | 8 samples | 3,300.1 | 450.0 | 7.33× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,847.5 | 251.5 | 7.35× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,395.3 | 27,274.4 | 7.35× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,965.6 | 675.5 | 7.35× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 257,283.4 | 34,980.4 | 7.36× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,660.1 | 360.0 | 7.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.5 | 167.8 | 7.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,505.8 | 473.5 | 7.40× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 257,963.2 | 34,720.6 | 7.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,710.0 | 360.0 | 7.53× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 342,915.4 | 45,543.3 | 7.53× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,650.3 | 3,390.0 | 7.57× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,851.0 | 244.0 | 7.59× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,217.0 | 160.3 | 7.59× faster |
| indices | 2 × 2 | 1,741.5 | 229.3 | 7.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,675.3 | 3,370.0 | 7.62× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,252.5 | 164.3 | 7.63× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 363,392.4 | 47,506.1 | 7.65× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,973.0 | 5,340.6 | 7.67× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,251.5 | 162.8 | 7.69× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,831.8 | 24,931.1 | 7.69× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 346,546.5 | 45,037.1 | 7.69× faster |
| linspace: dtype=bool | 8 samples | 3,085.0 | 400.0 | 7.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 356,201.1 | 46,167.3 | 7.72× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,375.6 | 64,200.8 | 7.72× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,390.7 | 47,854.9 | 7.72× faster |
| unique: return index | 8 elements | 2,860.0 | 370.0 | 7.73× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,945.1 | 508.0 | 7.77× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,470,091.6 | 317,664.2 | 7.78× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,797.8 | 230.8 | 7.79× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,899.0 | 243.5 | 7.80× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,066.7 | 26,548.4 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 813.5 | 104.3 | 7.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 500.0 | 64.1 | 7.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,073.9 | 393.4 | 7.81× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 513.3 | 65.6 | 7.82× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 343,305.7 | 43,888.1 | 7.82× faster |
| linspace: retstep=True | 8 samples | 2,660.1 | 340.0 | 7.82× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 81,702.0 | 10,421.1 | 7.84× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 515.6 | 65.6 | 7.86× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,288.7 | 25,471.1 | 7.86× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 5,001,544.2 | 634,168.2 | 7.89× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 506.2 | 64.1 | 7.90× faster |
| Output reuse: sum | 8 × 3, float64 | 1,297.5 | 164.0 | 7.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,128.6 | 24,527.1 | 7.91× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,450.3 | 3,340.1 | 7.92× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.5 | 1,500.0 | 7.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,980.3 | 3,400.1 | 7.94× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 310.0 | 7.97× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,344.7 | 25,127.3 | 7.97× faster |
| zeros like | 3 elements | 714.5 | 89.6 | 7.98× faster |
| 2D vector squared distance | pre-existing rows | 612.2 | 76.5 | 8.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,140.4 | 3,390.0 | 8.01× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 420.8 | 52.5 | 8.01× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 229,924.5 | 28,686.9 | 8.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,793.0 | 25,312.3 | 8.05× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,080.4 | 3,600.0 | 8.08× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,467.0 | 428.8 | 8.09× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 230,958.5 | 28,548.1 | 8.09× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 418.8 | 51.8 | 8.09× faster |
| any | 3 elements | 1,214.0 | 149.5 | 8.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,040.3 | 3,575.1 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,605.4 | 3,360.0 | 8.22× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 507.8 | 61.7 | 8.23× faster |
| Arguments: interp period | 8 elements | 5,787.6 | 701.5 | 8.25× faster |
| Output reuse: amax | 8 × 3, float64 | 1,285.3 | 155.5 | 8.27× faster |
| Output reuse: prod | 8 × 3, float64 | 1,225.0 | 148.0 | 8.28× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 518.0 | 62.5 | 8.29× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,750.0 | 331.0 | 8.31× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,083.8 | 129.0 | 8.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 886.5 | 105.0 | 8.44× faster |
| Output reuse: logical xor | 8 × 3, float64 | 870.3 | 103.0 | 8.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,275.0 | 150.8 | 8.46× faster |
| squared distance | 3 elements | 642.3 | 75.8 | 8.47× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,110.1 | 1,190.1 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 647.2 | 76.2 | 8.50× faster |
| cumprod | 3 elements | 955.2 | 112.4 | 8.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,120.1 | 1,185.0 | 8.54× faster |
| var | 1,024 elements | 5,587.1 | 653.5 | 8.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.5 | 800.0 | 8.56× faster |
| ptp | 3 elements | 1,412.0 | 164.8 | 8.57× faster |
| Output reuse: round | 8 × 3, float64 | 662.5 | 77.3 | 8.58× faster |
| interp.periodic | 3 elements | 5,648.8 | 657.8 | 8.59× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 40,451.3 | 4,708.8 | 8.59× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,084.0 | 242.5 | 8.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,345.7 | 156.3 | 8.61× faster |
| interp.unordered | 1,024 elements | 42,987.6 | 4,986.6 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,179.3 | 23,323.3 | 8.63× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,043.8 | 12,019.9 | 8.66× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,727.1 | 23,408.8 | 8.70× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 108,456.3 | 12,460.9 | 8.70× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 197,241.7 | 22,637.6 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,029.6 | 12,084.7 | 8.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 882.3 | 100.5 | 8.78× faster |
| std | 1,024 elements | 5,990.1 | 682.3 | 8.78× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,163.0 | 22,852.9 | 8.80× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 196,429.5 | 22,283.3 | 8.82× faster |
| isposinf | 3 elements | 1,058.5 | 119.5 | 8.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.1 | 370.0 | 8.87× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,833.7 | 21,737.3 | 8.87× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 104,827.5 | 11,811.7 | 8.87× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,407.0 | 11,873.4 | 8.88× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,818.6 | 22,733.0 | 8.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,850.2 | 1,220.1 | 8.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,269.0 | 142.5 | 8.91× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,452.9 | 23,049.3 | 8.91× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,847.4 | 23,540.1 | 8.91× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 190,257.9 | 21,338.3 | 8.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,196.5 | 133.8 | 8.95× faster |
| Output reuse: amin | 8 × 3, float64 | 1,294.0 | 144.5 | 8.96× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 189,910.1 | 21,202.3 | 8.96× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,745.9 | 21,633.8 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,540.6 | 171.1 | 9.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,101.5 | 22,164.1 | 9.03× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,555.2 | 23,415.3 | 9.03× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,335.0 | 147.5 | 9.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,549.6 | 171.1 | 9.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,311.8 | 22,084.1 | 9.07× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| Output reuse: any | 8 × 3, float64 | 1,212.0 | 133.0 | 9.11× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,802.1 | 22,133.9 | 9.12× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,509.5 | 165.3 | 9.13× faster |
| any | 1,024 elements | 1,389.8 | 152.0 | 9.14× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 108,250.1 | 11,821.7 | 9.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| 2D vector length (norm) | pre-existing rows | 762.2 | 83.0 | 9.18× faster |
| mean | 1,024 elements | 1,880.8 | 204.8 | 9.19× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,549.0 | 168.0 | 9.22× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,166.4 | 19,522.5 | 9.23× faster |
| 3D vector length (norm) | pre-existing rows | 763.4 | 82.6 | 9.24× faster |
| cross | 1,024 × 3 | 17,270.7 | 1,863.3 | 9.27× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 250.0 | 9.28× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,370.2 | 1,440.0 | 9.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 650.0 | 9.31× faster |
| prod | 3 elements | 986.8 | 106.0 | 9.31× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,144.8 | 122.8 | 9.33× faster |
| linspace: dtype=float64 | 8 samples | 2,895.1 | 310.0 | 9.34× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,215.3 | 130.0 | 9.35× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 30,700.4 | 3,280.0 | 9.36× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,110.5 | 223.5 | 9.44× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,729.0 | 183.0 | 9.45× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,631.5 | 172.5 | 9.46× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,776.0 | 19,511.0 | 9.47× faster |
| squared length | 16,384 values, stepped bool | 5,402.1 | 568.8 | 9.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,820.8 | 191.5 | 9.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,701.0 | 700.0 | 9.57× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,027.3 | 105.8 | 9.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 236,103.0 | 24,300.4 | 9.72× faster |
| roll | 1,024 elements | 4,603.6 | 470.0 | 9.79× faster |
| amax | 3 elements | 917.9 | 92.8 | 9.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.5 | 600.0 | 9.92× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,326.5 | 133.5 | 9.94× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,661.8 | 166.3 | 10.00× faster |
| linalg.norm | 3 elements | 778.9 | 77.9 | 10.00× faster |
| amin | 3 elements | 909.7 | 90.6 | 10.04× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,868.1 | 580.5 | 10.11× faster |
| sum | 3 elements | 948.9 | 93.7 | 10.12× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 221,262.8 | 21,640.4 | 10.22× faster |
| Arguments: randint dtype | 8 Boolean elements | 3,139.0 | 306.5 | 10.24× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,850.6 | 566.5 | 10.33× faster |
| clip | 3 elements | 1,410.7 | 136.5 | 10.34× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,119.1 | 591.5 | 10.34× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 213,429.8 | 20,580.8 | 10.37× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,446.3 | 232.8 | 10.51× faster |
| 3D vector distance | pre-existing rows | 1,092.1 | 103.2 | 10.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,834.3 | 1,872.0 | 10.60× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,835.2 | 1,210.0 | 10.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,061.3 | 100.0 | 10.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,725.5 | 162.0 | 10.65× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D vector distance | pre-existing rows | 1,097.2 | 102.6 | 10.69× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,752.7 | 17,975.5 | 10.72× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,185.0 | 18,113.5 | 10.78× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,598.8 | 20,446.3 | 10.79× faster |
| Output reuse: isneginf | 8 × 3, float64 | 791.8 | 73.2 | 10.81× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 244,091.1 | 22,454.8 | 10.87× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 182,296.3 | 16,732.0 | 10.90× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,420.4 | 3,240.0 | 10.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,038.7 | 185.9 | 10.96× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 185,598.3 | 16,876.2 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 190.0 | 11.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,037.1 | 185.2 | 11.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,883.6 | 443.5 | 11.01× faster |
| distance | 3 elements | 1,125.1 | 102.0 | 11.03× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 183,374.8 | 16,574.2 | 11.06× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,448.6 | 582.0 | 11.08× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 255,864.0 | 22,862.3 | 11.19× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,981.2 | 9,200.0 | 11.19× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 185,584.6 | 16,539.7 | 11.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.5 | 600.0 | 11.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,916.5 | 1,680.5 | 11.26× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,791.3 | 158.3 | 11.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,395.1 | 740.0 | 11.34× faster |
| fabs | 1,024 elements | 2,139.5 | 188.5 | 11.35× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,465.8 | 129.0 | 11.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,716.1 | 590.0 | 11.38× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,703.5 | 149.3 | 11.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,186.8 | 103.8 | 11.44× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 184,603.6 | 16,074.7 | 11.48× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 262,483.2 | 22,700.2 | 11.56× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 182,346.1 | 15,709.0 | 11.61× faster |
| mean | 3 elements | 1,666.5 | 140.3 | 11.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 258,263.2 | 21,660.4 | 11.92× faster |
| random.randint | 3 elements | 2,759.0 | 230.8 | 11.96× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,375.8 | 114.0 | 12.07× faster |
| all | 3 elements | 1,147.6 | 94.4 | 12.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,487.5 | 19,211.0 | 12.21× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,473.7 | 19,010.3 | 12.33× faster |
| linalg.det | 3 × 3 | 1,551.7 | 125.7 | 12.35× faster |
| nansum | 1,024 elements, finite/NaN | 4,432.8 | 355.8 | 12.46× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,940.5 | 234.5 | 12.54× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,933.4 | 154.2 | 12.54× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,163.9 | 17,708.0 | 12.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,061.4 | 162.5 | 12.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 226,773.7 | 17,812.5 | 12.73× faster |
| determinant | 3 × 3 | 1,544.3 | 119.7 | 12.90× faster |
| Output reuse: clip | 8 × 3, float64 | 1,318.0 | 102.0 | 12.92× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,131.0 | 164.8 | 12.93× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 113,583.1 | 8,704.4 | 13.05× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,865.0 | 141.3 | 13.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,175.1 | 915.0 | 13.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 984.3 | 73.3 | 13.44× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,440.4 | 13,219.7 | 13.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,320.4 | 2,090.0 | 13.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,479.3 | 181.3 | 13.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 180,158.1 | 13,155.9 | 13.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,253.9 | 164.1 | 13.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,255.5 | 164.1 | 13.75× faster |
| normalize | 3 elements | 1,189.6 | 85.8 | 13.86× faster |
| linspace | 3 elements | 2,495.1 | 179.6 | 13.90× faster |
| tile | 3 elements | 1,981.8 | 142.5 | 13.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,650.4 | 2,060.1 | 13.91× faster |
| 2D vector normalization | pre-existing rows | 1,228.9 | 88.3 | 13.92× faster |
| argwhere | 3 elements | 1,538.0 | 108.4 | 14.19× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 177,213.3 | 12,483.4 | 14.20× faster |
| 3D vector normalization | pre-existing rows | 1,215.3 | 85.5 | 14.21× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 206,681.7 | 14,494.7 | 14.26× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,076.4 | 12,482.2 | 14.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,572.1 | 13,968.4 | 14.36× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 208,802.7 | 14,541.2 | 14.36× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 198,556.1 | 13,821.7 | 14.37× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,210.4 | 2,100.0 | 14.39× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,561.6 | 13,940.4 | 14.39× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,736.5 | 13,725.7 | 14.41× faster |
| Output reuse: mean | 8 × 3, float64 | 2,346.5 | 162.5 | 14.44× faster |
| roll | 3 elements | 4,234.3 | 292.0 | 14.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,397.7 | 13,210.2 | 14.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,973.6 | 13,087.2 | 14.59× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 205,452.1 | 14,069.7 | 14.60× faster |
| Output reuse: var | 8 × 3, float64 | 5,176.8 | 350.8 | 14.76× faster |
| random.seed | seed value | 1,403.5 | 95.0 | 14.77× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,003.5 | 3,924.8 | 14.78× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 190,839.4 | 12,911.7 | 14.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,725.7 | 12,981.4 | 14.85× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,920.2 | 12,977.2 | 14.87× faster |
| unique: return counts | 8 elements | 5,060.1 | 340.0 | 14.88× faster |
| Output reuse: all | 512 × 3, float64 | 5,872.1 | 394.5 | 14.88× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,855.4 | 2,060.0 | 14.98× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 118,568.4 | 7,837.1 | 15.13× faster |
| sum | 128 values, packed bool | 1,399.8 | 92.5 | 15.13× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,175.8 | 12,040.7 | 15.21× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,533.9 | 493.0 | 15.28× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 219,447.3 | 14,358.7 | 15.28× faster |
| Array protocol: contains | 3 int64 elements | 1,038.5 | 67.8 | 15.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,810.1 | 510.0 | 15.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,016.8 | 196.5 | 15.35× faster |
| Output reuse: std | 8 × 3, float64 | 5,388.3 | 350.5 | 15.37× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,692.1 | 11,669.4 | 15.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 218,716.3 | 14,168.4 | 15.44× faster |
| nanmax | 3 elements, finite/NaN | 1,788.0 | 114.8 | 15.58× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,438.4 | 12,062.4 | 15.70× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,484.1 | 11,542.9 | 15.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 184,003.0 | 11,633.2 | 15.82× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 190,656.7 | 12,039.9 | 15.84× faster |
| nanmin | 3 elements, finite/NaN | 1,786.0 | 112.7 | 15.84× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,934.5 | 11,402.9 | 15.96× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 181,340.2 | 11,315.4 | 16.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,953.6 | 11,362.1 | 16.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,945.3 | 11,374.2 | 16.35× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,828.0 | 111.8 | 16.36× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,354.1 | 325.5 | 16.45× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 229,597.2 | 13,860.4 | 16.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,780.1 | 530.0 | 16.57× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,360.4 | 1,640.0 | 16.68× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,375.4 | 1,640.1 | 16.69× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,988.0 | 174.5 | 17.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,875.4 | 1,610.0 | 17.31× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,835.4 | 1,600.1 | 17.40× faster |
| Arguments: unique equal nan | 8 elements | 5,002.6 | 285.8 | 17.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,739.5 | 153.0 | 17.91× faster |
| Arguments: var correction | 8 × 3, float64 | 5,545.6 | 306.3 | 18.11× faster |
| Arguments: unique options | 8 elements | 8,869.6 | 485.8 | 18.26× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 16,615.3 | 905.1 | 18.36× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,770.4 | 1,390.0 | 18.54× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,605.4 | 1,380.0 | 18.55× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,230.3 | 273.3 | 19.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,507.3 | 286.5 | 19.22× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,583.3 | 10,427.1 | 19.33× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,135.2 | 730.0 | 19.36× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,385.3 | 1,350.0 | 19.54× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,901.8 | 301.8 | 19.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,520.3 | 1,350.0 | 19.64× faster |
| unique | 1,024 elements | 8,303.6 | 411.8 | 20.16× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 199,600.5 | 9,836.9 | 20.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,172.8 | 833.3 | 20.61× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,637.7 | 602.8 | 20.97× faster |
| Arguments: std correction | 8 × 3, float64 | 5,876.1 | 276.8 | 21.23× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,981.3 | 187.3 | 21.26× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,779.8 | 175.3 | 21.57× faster |
| nansum | 3 elements, finite/NaN | 2,379.5 | 109.8 | 21.68× faster |
| unique: return counts | 512 elements | 7,280.1 | 325.0 | 22.40× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,577.3 | 952.5 | 23.70× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,315.4 | 470.3 | 24.06× faster |
| coplanar: integer points | 576 elements | 20,625.8 | 808.5 | 25.51× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,768.9 | 454.5 | 25.89× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,396.1 | 295.0 | 28.46× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,758.1 | 307.0 | 28.53× faster |
| unique | 3 elements | 4,901.0 | 168.2 | 29.14× faster |
| unique: axis=0, return counts | 512 × 2 | 133,276.8 | 4,250.1 | 31.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,116.9 | 4,660.1 | 31.78× faster |
| sum | 16,384 values, packed bool | 8,046.4 | 251.0 | 32.06× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,757.9 | 5,575.1 | 33.50× faster |
| std | 3 elements | 5,107.6 | 151.8 | 33.66× faster |
| unique: axis=0, return index | 8 × 2 | 16,025.2 | 470.0 | 34.10× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,355.4 | 272.3 | 34.36× faster |
| isclose | 3 elements | 8,392.4 | 242.3 | 34.64× faster |
| unique: axis=0, return index | 512 × 2 | 138,701.7 | 3,850.0 | 36.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,985.2 | 610.0 | 36.04× faster |
| unique: axis=0, return counts | 8 × 2 | 18,080.3 | 480.0 | 37.67× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 69,989.0 | 1,832.5 | 38.19× faster |
| var | 3 elements | 4,794.6 | 121.5 | 39.46× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,440.6 | 516.5 | 39.57× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,558.1 | 206.0 | 46.40× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,618.1 | 206.8 | 46.52× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,499.1 | 167.5 | 62.68× faster |
| allclose | 3 elements | 9,608.9 | 146.5 | 65.59× faster |
| cross | 3 elements | 11,075.1 | 93.0 | 119.05× faster |
| 3D vector cross product | pre-existing rows | 11,465.2 | 89.2 | 128.54× faster |
| Array protocol: repr | 3 int64 elements | 13,733.2 | 105.1 | 130.67× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,842.5 | 162.5 | 134.42× faster |
| coplanar | 4 points | 13,871.7 | 52.5 | 264.21× faster |
| coplanar | 1,024 points | 716,114.3 | 984.0 | 727.75× faster |
| get vector math | Python setting | — | 54.7 | — |
| set vector math | Python setting | — | 60.7 | — |
| vector math | Python setting | — | 1,019.8 | — |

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

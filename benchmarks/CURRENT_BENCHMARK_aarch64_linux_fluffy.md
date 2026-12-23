# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-22 15:34 MST on **fluffy**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4391/4501**
Output reuse at or above 2.0× NumPy: **885/1118**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **3.99× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 320.0 | 675.0 | 2.11× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 360.0 | 680.0 | 1.89× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 28,395.1 | 51,470.1 | 1.81× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 28,390.0 | 50,460.1 | 1.78× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,581,170.0 | 2,522,605.3 | 1.60× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 1,548,536.3 | 2,394,705.3 | 1.55× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,860.0 | 5,850.0 | 1.52× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 21,767.0 | 32,600.3 | 1.50× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 21,700.0 | 32,500.0 | 1.50× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 24,400.0 | 36,300.0 | 1.49× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 26,333.3 | 37,067.0 | 1.41× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 26,367.0 | 37,066.7 | 1.41× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 1,535,970.0 | 2,158,771.3 | 1.41× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 71,460.2 | 100,380.2 | 1.40× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 25,900.0 | 35,966.7 | 1.39× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 24,340.0 | 33,640.2 | 1.38× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 64.0 | 86.9 | 1.36× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 63.9 | 86.8 | 1.36× slower |
| interp **NumPy wins** | 16 × 16, strided float64 queries, 128 samples | 3,509.8 | 4,700.8 | 1.34× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 522,401.0 | 670,301.3 | 1.28× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 691.8 | 875.0 | 1.26× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,833.3 | 6,033.3 | 1.25× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 1,532,569.7 | 1,901,870.7 | 1.24× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 77,233.7 | 94,067.0 | 1.22× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 693.0 | 843.0 | 1.22× slower |
| stack: rank 2, bool, contiguous, axis=2 **NumPy wins** | 4,097 × 3 | 5,700.0 | 6,850.0 | 1.20× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 567.0 | 673.5 | 1.19× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 524,501.3 | 621,901.0 | 1.19× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 267,300.7 | 316,667.3 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,233.3 | 95,800.3 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 77,067.0 | 90,800.3 | 1.18× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 26,266.7 | 30,800.0 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 26,267.0 | 30,800.0 | 1.17× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 26,333.3 | 30,833.3 | 1.17× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,224.5 | 15,282.3 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 11,885.7 | 1.16× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 11,871.6 | 1.15× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 5,862.6 | 6,762.5 | 1.15× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,314.3 | 11,885.7 | 1.15× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 34,833.3 | 40,133.7 | 1.15× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 83,400.0 | 95,940.2 | 1.15× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 34,733.3 | 39,933.3 | 1.15× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 19,600.2 | 22,480.0 | 1.15× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 5,200.0 | 5,963.6 | 1.15× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 27,960.0 | 31,980.2 | 1.14× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 413.8 | 471.5 | 1.14× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 5,481.9 | 6,209.1 | 1.13× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 34,833.3 | 39,300.0 | 1.13× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 3,838.1 | 4,323.8 | 1.13× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 3,838.1 | 4,323.8 | 1.13× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 522,467.7 | 587,968.0 | 1.13× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 3,842.9 | 4,323.8 | 1.13× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 35,000.0 | 39,233.3 | 1.12× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 610.0 | 675.0 | 1.11× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 34,966.7 | 38,667.0 | 1.11× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,045.5 | 4,438.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 76,933.7 | 83,667.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 77,200.0 | 83,667.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 26,300.0 | 28,400.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 26,333.3 | 28,400.0 | 1.08× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 576 × 3 × 5 | 4,563.7 | 4,900.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,271.4 | 10,985.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,285.7 | 10,985.9 | 1.07× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 529,967.7 | 565,967.7 | 1.07× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 2 × 3 × 3 | 741,541.8 | 791,822.0 | 1.07× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,168.0 | 11,912.5 | 1.07× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,533.3 | 21,900.0 | 1.07× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 35,600.0 | 37,933.3 | 1.07× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 4,151.5 | 4,418.0 | 1.06× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 4,581.8 | 4,863.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,733.7 | 94,467.0 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 3,838.1 | 4,028.6 | 1.05× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 264,167.0 | 277,234.0 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 3,852.4 | 4,038.1 | 1.05× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,533.3 | 20,400.0 | 1.04× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,090.3 | 1,137.0 | 1.04× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 365,000.8 | 380,120.8 | 1.04× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 19,433.3 | 20,200.3 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 76,967.0 | 80,000.0 | 1.04× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 14,700.0 | 15,267.0 | 1.04× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 19,500.0 | 20,166.7 | 1.03× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 14,900.0 | 15,400.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 69.5 | 71.7 | 1.03× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 19,566.7 | 20,200.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 19,700.0 | 20,333.3 | 1.03× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 26,333.3 | 27,166.7 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.0 | 71.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 19,666.7 | 20,166.7 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,300.0 | 10,542.9 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.7 | 71.2 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 69.8 | 71.2 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,333.3 | 30,900.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,300.0 | 90,966.7 | 1.02× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 545,634.7 | 555,601.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,300.0 | 30,833.7 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,400.3 | 90,833.7 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,066.7 | 20,366.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,871.4 | 12,028.6 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,466.7 | 30,867.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 89,967.0 | 90,900.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 30,533.3 | 30,833.3 | 1.01× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 527,767.7 | 532,901.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 3,842.9 | 3,876.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.8 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,362.0 | 4,390.5 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,914.3 | 11,985.7 | 1.01× slower |
| Arguments: ravel multi index order **NumPy wins** | 512 coordinates, F order | 3,175.0 | 3,190.0 | 1.00× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,985.9 | 12,000.0 | 1.00× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 214,720.4 | 214,820.4 | 1.00× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 213,760.4 | 213,840.6 | 1.00× slower |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,569.0 | 6,557.5 | 1.00× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,420.5 | 9,366.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,700.0 | 1.01× faster |
| log10 | 1,024 elements | 5,395.8 | 5,336.3 | 1.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,100.0 | 11,957.1 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,492.5 | 27,112.5 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,423.9 | 4,361.9 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,433.1 | 8,309.9 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,850.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,780.5 | 9,617.3 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,338.8 | 7,208.0 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,598.0 | 7,438.8 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,450.5 | 1.02× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 973,622.4 | 951,702.4 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 28,544.5 | 27,872.5 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 12,300.0 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,859.5 | 5,709.0 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,841.0 | 5,689.8 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,490.5 | 4,361.9 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,429.8 | 6,245.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,899.3 | 6,691.5 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,219.3 | 6,028.8 | 1.03× faster |
| arcsin | 1,024 elements | 4,106.0 | 3,977.0 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,724.3 | 10,365.8 | 1.03× faster |
| sin out **Below 2.0×** | 512 elements | 2,250.0 | 2,170.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,502.3 | 5,300.0 | 1.04× faster |
| Array method: tolist | 3 elements | 136.3 | 131.3 | 1.04× faster |
| sinh | 1,024 elements | 6,498.8 | 6,257.3 | 1.04× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 293,334.0 | 282,400.7 | 1.04× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,482.5 | 6,240.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,700.0 | 14,150.0 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 9,643.5 | 9,282.3 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,600.0 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,156.5 | 10,727.5 | 1.04× faster |
| log1p | 1,024 elements | 5,286.3 | 5,081.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,523.0 | 1,460.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,433.5 | 9,044.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,107.0 | 71,011.3 | 1.04× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,801.5 | 7,470.0 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,987.8 | 4,774.0 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,777.5 | 7,431.0 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 40,967.0 | 39,133.3 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,450.0 | 1.05× faster |
| cos | 1,024 elements | 4,234.9 | 4,032.4 | 1.05× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,839.0 | 1,750.0 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,814.8 | 5,533.3 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 53.4 | 1.05× faster |
| expm1 | 1,024 elements | 4,103.3 | 3,892.5 | 1.05× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,854.5 | 1,752.2 | 1.06× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,838.0 | 1,734.8 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,600.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,595.2 | 4,333.4 | 1.06× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,846.3 | 1,740.8 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,316.6 | 80,394.6 | 1.06× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,849.5 | 1,741.0 | 1.06× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 41,333.3 | 38,900.0 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,800.0 | 23,333.3 | 1.06× faster |
| arctan | 1,024 elements | 3,488.0 | 3,278.5 | 1.06× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 13,364.5 | 12,558.5 | 1.06× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,368.0 | 4,101.5 | 1.06× faster |
| sin | 1,024 elements | 3,969.8 | 3,708.0 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,330.5 | 10,557.4 | 1.07× faster |
| tan | 1,024 elements | 4,411.5 | 4,110.2 | 1.07× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 476,161.2 | 443,261.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 11,900.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 17,233.0 | 15,982.0 | 1.08× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,371.0 | 4,046.0 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 232.5 | 215.2 | 1.08× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,567.0 | 37,433.3 | 1.08× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 556,534.7 | 510,834.7 | 1.09× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,700.0 | 38,266.7 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,066.7 | 22,033.3 | 1.09× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,887.8 | 1,726.3 | 1.09× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 23,420.0 | 21,340.0 | 1.10× faster |
| arccos | 1,024 elements | 4,685.5 | 4,264.3 | 1.10× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,066.7 | 21,900.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 213.5 | 194.0 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 493,761.2 | 448,641.0 | 1.10× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 88,900.3 | 80,533.3 | 1.10× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,566.7 | 22,233.3 | 1.10× faster |
| Array method: tobytes | 3 elements | 95.9 | 86.6 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,796.8 | 64,741.8 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 95,333.3 | 85,933.7 | 1.11× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,845.0 | 2,564.0 | 1.11× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,299.0 | 1,170.5 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 3,000.0 | 2,700.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,366.7 | 27,300.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 30,333.4 | 27,267.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 89,100.3 | 80,000.3 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 11,885.7 | 10,657.1 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.5 | 99.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,376.2 | 3,919.0 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 98.5 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 30,400.0 | 27,200.0 | 1.12× faster |
| Array method: reshape | 1,024 elements | 166.2 | 148.3 | 1.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,928.6 | 10,642.9 | 1.12× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 844,322.2 | 753,142.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 278.2 | 248.1 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 30,600.0 | 27,266.7 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 994,742.4 | 885,622.2 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.0 | 203.8 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| zeros | 1,024 elements | 229.5 | 203.9 | 1.13× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,696,584.2 | 1,506,403.8 | 1.13× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,745.5 | 4,209.1 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,028.6 | 10,657.1 | 1.13× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,857.5 | 2,526.5 | 1.13× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,718.2 | 4,163.6 | 1.13× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,442.9 | 3,914.3 | 1.14× faster |
| power | 1,024 elements | 6,854.4 | 6,029.8 | 1.14× faster |
| pow | 1,024 elements | 6,857.8 | 6,024.7 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,071.4 | 10,600.1 | 1.14× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,021,302.6 | 895,062.2 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,893.8 | 51,561.5 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,485.7 | 3,900.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 187.3 | 162.5 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,667.0 | 80,200.0 | 1.16× faster |
| Array method: transpose | 3 elements | 187.0 | 161.3 | 1.16× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,312.5 | 8,025.0 | 1.16× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 394.0 | 338.2 | 1.16× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 395.8 | 339.5 | 1.17× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 292,960.8 | 251,280.6 | 1.17× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,362.5 | 8,025.0 | 1.17× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,720.0 | 4,043.5 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 96,166.7 | 82,300.0 | 1.17× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,176.0 | 1,858.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 120.8 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,633.7 | 32,900.0 | 1.17× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,375.0 | 7,950.0 | 1.18× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,425.0 | 7,975.0 | 1.18× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 38,500.0 | 32,566.7 | 1.18× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 38,500.3 | 32,566.7 | 1.18× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 355.0 | 300.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,590.5 | 3,871.5 | 1.19× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,566.7 | 32,500.0 | 1.19× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 559,801.0 | 470,634.3 | 1.19× faster |
| Arguments: ravel multi index modes | 8 elements | 715.8 | 599.7 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,300.0 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 44,500.0 | 37,266.7 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,304.7 | 1,092.3 | 1.19× faster |
| Arguments: identity dtype | 512 × 512, int64 | 21,080.0 | 17,635.0 | 1.20× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 44,400.3 | 37,133.3 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 44,667.0 | 37,133.3 | 1.20× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,833.1 | 24,733.1 | 1.21× faster |
| log2 | 1,024 elements | 3,825.8 | 3,166.5 | 1.21× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,487.0 | 8,676.0 | 1.21× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,724.0 | 3,906.5 | 1.21× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 425.8 | 351.8 | 1.21× faster |
| Arguments: ravel multi index modes | 512 elements | 2,445.0 | 2,020.0 | 1.21× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,296.5 | 4,368.0 | 1.21× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,549.0 | 8,698.3 | 1.21× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,525.0 | 8,675.5 | 1.21× faster |
| Array method: ravel | 3 elements | 111.8 | 92.1 | 1.21× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 234,640.4 | 192,840.2 | 1.22× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 234,680.6 | 192,840.4 | 1.22× faster |
| Array method: ravel | 1,024 elements | 111.5 | 91.4 | 1.22× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,181.8 | 5,881.8 | 1.22× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 5,725.0 | 4,687.5 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 5,737.5 | 4,687.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 126.0 | 102.8 | 1.23× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,350.8 | 1,100.0 | 1.23× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 4,375.1 | 3,562.5 | 1.23× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 51,966.7 | 42,300.3 | 1.23× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,020.0 | 7,337.5 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,748.0 | 6,283.0 | 1.23× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 421.8 | 342.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 271,733.7 | 220,200.7 | 1.23× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,291.0 | 5,890.9 | 1.24× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,703.5 | 3,800.0 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,218.2 | 5,827.3 | 1.24× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,200.0 | 5,809.1 | 1.24× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 52,033.3 | 41,933.3 | 1.24× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 52,400.3 | 42,133.3 | 1.24× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 356.8 | 286.5 | 1.25× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,200.0 | 4,975.0 | 1.25× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 52,433.7 | 42,066.7 | 1.25× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 264,300.7 | 212,000.7 | 1.25× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,104.5 | 1,687.0 | 1.25× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 258,300.3 | 206,933.7 | 1.25× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 387.5 | 310.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,441.5 | 1,152.3 | 1.25× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 426.0 | 340.0 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 43,500.3 | 34,700.0 | 1.25× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 4,412.5 | 3,512.5 | 1.26× faster |
| Arguments: empty dtype | 8 × 3, int64 | 201.0 | 160.0 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 58,400.0 | 46,433.3 | 1.26× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,380.8 | 5,069.3 | 1.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,644.5 | 12,419.0 | 1.26× faster |
| log | 1,024 elements | 3,667.3 | 2,910.0 | 1.26× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,409.0 | 5,085.3 | 1.26× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 5,587.5 | 4,425.0 | 1.26× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,057,622.8 | 837,462.0 | 1.26× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 470,857.5 | 371,618.9 | 1.27× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 397.0 | 312.8 | 1.27× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,373.0 | 4,219.3 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,283.5 | 7,280.5 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 5,587.5 | 4,375.0 | 1.28× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,763.0 | 2,161.0 | 1.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,533.3 | 34,800.0 | 1.28× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 322.3 | 251.8 | 1.28× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 323.5 | 252.5 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,360.0 | 1,060.0 | 1.28× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 254,967.3 | 198,667.0 | 1.28× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 426.8 | 332.5 | 1.28× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,200.0 | 4,825.0 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 899.9 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,775.0 | 2,156.5 | 1.29× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 7,709.2 | 5,981.8 | 1.29× faster |
| Array method: reshape | 3 elements | 173.8 | 134.8 | 1.29× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,747.6 | 2,128.6 | 1.29× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 330.5 | 255.2 | 1.29× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 258,700.7 | 199,533.7 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,212.5 | 4,775.0 | 1.30× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,250.0 | 4,800.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 15,466.7 | 11,866.7 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 15,533.3 | 11,900.0 | 1.31× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,190.9 | 6,272.7 | 1.31× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,757.1 | 2,104.8 | 1.31× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,745.5 | 5,909.1 | 1.31× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 307.7 | 234.8 | 1.31× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,228.5 | 1,698.5 | 1.31× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,600.0 | 33,966.7 | 1.31× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 413.3 | 314.5 | 1.31× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,187.5 | 6,975.0 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,209.1 | 6,227.3 | 1.32× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,212.5 | 4,712.6 | 1.32× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 3,754.5 | 2,845.5 | 1.32× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 216.5 | 164.0 | 1.32× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 269,140.6 | 203,680.6 | 1.32× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 62,500.0 | 47,200.0 | 1.32× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 409.7 | 309.3 | 1.32× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 6,100.0 | 4,600.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,410.3 | 1,063.2 | 1.33× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,087.5 | 6,850.0 | 1.33× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 256,820.6 | 193,340.4 | 1.33× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,125.0 | 6,862.5 | 1.33× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,833.3 | 3,633.3 | 1.33× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,618.3 | 8,723.8 | 1.33× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,800.0 | 3,600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 58,067.0 | 43,533.3 | 1.33× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 34,866.7 | 26,100.3 | 1.34× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 33,133.3 | 24,800.0 | 1.34× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 66,066.7 | 49,333.7 | 1.34× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 311.8 | 232.5 | 1.34× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,027.3 | 6,727.3 | 1.34× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 62,366.7 | 46,466.7 | 1.34× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 8,412.5 | 6,262.5 | 1.34× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,250.1 | 4,650.0 | 1.34× faster |
| exp | 1,024 elements | 3,410.5 | 2,535.8 | 1.34× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 350.0 | 260.0 | 1.35× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,033.3 | 37,167.0 | 1.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,518.5 | 1,127.7 | 1.35× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 58,767.0 | 43,600.0 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,081.8 | 6,736.4 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 58,267.0 | 43,166.7 | 1.35× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 4,000.0 | 1.35× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 65,933.3 | 48,833.3 | 1.35× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,150.0 | 6,775.1 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 493,971.7 | 365,223.8 | 1.35× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,227.3 | 10,509.2 | 1.35× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,536.4 | 4,827.3 | 1.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,440.0 | 1,061.5 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,036.4 | 6,654.5 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 736.7 | 542.5 | 1.36× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 8,475.0 | 6,237.5 | 1.36× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 260,800.4 | 191,940.4 | 1.36× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 47,267.0 | 34,767.0 | 1.36× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,020,202.4 | 749,922.0 | 1.36× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 8,525.0 | 6,262.5 | 1.36× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,011,402.6 | 742,341.8 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,154.6 | 6,709.1 | 1.36× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 303.5 | 222.2 | 1.37× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,527.3 | 4,772.7 | 1.37× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,037,222.4 | 757,742.0 | 1.37× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 6,536.4 | 4,772.7 | 1.37× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 175,420.4 | 128,060.2 | 1.37× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 799.9 | 1.38× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 65,733.7 | 47,800.3 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,900.5 | 1.38× faster |
| nvarray | 3 elements | 129.2 | 93.8 | 1.38× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,154.5 | 837.8 | 1.38× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,433.3 | 23,533.3 | 1.38× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 8,562.5 | 6,200.0 | 1.38× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 65,233.7 | 47,233.3 | 1.38× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,818.2 | 2,763.6 | 1.38× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 69,166.7 | 50,033.7 | 1.38× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 6,518.2 | 4,709.1 | 1.38× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 6,972.7 | 5,027.3 | 1.39× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,700.3 | 23,566.7 | 1.39× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 81,500.3 | 58,700.0 | 1.39× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,800.0 | 1.39× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 183,400.4 | 131,940.4 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 6,990.9 | 5,027.3 | 1.39× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,567.0 | 58,633.7 | 1.39× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,639.8 | 3,332.0 | 1.39× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 32,733.3 | 23,500.0 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,563.1 | 1,121.5 | 1.39× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,933.3 | 27,900.0 | 1.40× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,997.5 | 7,162.0 | 1.40× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,266.7 | 45,300.3 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 487,519.1 | 348,712.9 | 1.40× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 65,133.3 | 46,566.7 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 39,000.0 | 27,866.7 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,033.3 | 27,866.7 | 1.40× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,393.3 | 4,560.5 | 1.40× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 68,767.0 | 49,033.7 | 1.40× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 63,400.0 | 45,200.0 | 1.40× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,333.3 | 45,100.3 | 1.40× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 9,825.0 | 6,987.6 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,081.0 | 2,190.5 | 1.41× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 9,812.5 | 6,962.5 | 1.41× faster |
| nvarray | 1,024 elements | 216.3 | 153.2 | 1.41× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 274.5 | 194.5 | 1.41× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 148,900.3 | 105,167.0 | 1.42× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 382.0 | 269.5 | 1.42× faster |
| Arguments: full array fill | 8 × 3, float64 | 477.0 | 336.5 | 1.42× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,525.0 | 6,012.5 | 1.42× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 6,963.6 | 4,909.1 | 1.42× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 63,233.3 | 44,567.0 | 1.42× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 6,900.0 | 1.42× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,000.1 | 4,927.3 | 1.42× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 64,266.7 | 45,233.3 | 1.42× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,900.0 | 1.42× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,900.0 | 1.42× faster |
| Arguments: empty dtype | 512 × 3, int64 | 270.0 | 190.0 | 1.42× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 9,600.0 | 6,754.5 | 1.42× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,464.8 | 4,544.3 | 1.42× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,837.5 | 6,912.5 | 1.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,907.7 | 2,043.1 | 1.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,907.7 | 2,038.5 | 1.43× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 37,900.3 | 26,566.7 | 1.43× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,618.2 | 6,736.4 | 1.43× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 1,400.0 | 1.43× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,454.5 | 4,518.2 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 84,166.7 | 58,900.3 | 1.43× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 84,133.7 | 58,833.3 | 1.43× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 40,633.3 | 28,400.0 | 1.43× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 32,433.3 | 22,667.0 | 1.43× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 84,200.0 | 58,800.3 | 1.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,918.5 | 2,036.9 | 1.43× faster |
| empty | 1,024 elements | 162.5 | 113.4 | 1.43× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 701,741.6 | 489,521.2 | 1.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 84,166.7 | 58,700.3 | 1.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,963.6 | 4,854.5 | 1.43× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,925.0 | 6,912.5 | 1.44× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 6,463.6 | 4,500.0 | 1.44× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 35,733.3 | 24,866.7 | 1.44× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,463.6 | 4,490.9 | 1.44× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 323.5 | 224.5 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,438.1 | 3,076.2 | 1.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,513.8 | 1,049.2 | 1.44× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,800.0 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,027.3 | 4,863.6 | 1.44× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,080,542.6 | 747,481.8 | 1.45× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 8,512.5 | 5,887.5 | 1.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,983.1 | 2,060.0 | 1.45× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,663.6 | 6,672.7 | 1.45× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 66,267.0 | 45,733.3 | 1.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 498,285.8 | 343,763.7 | 1.45× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,866.7 | 25,433.3 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,428.6 | 3,052.4 | 1.45× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 6,463.6 | 4,454.6 | 1.45× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,562.5 | 5,900.1 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,138.1 | 2,161.9 | 1.45× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,672.7 | 6,663.7 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,357.1 | 3,000.0 | 1.45× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,633.3 | 24,533.3 | 1.45× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 35,733.3 | 24,600.0 | 1.45× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 320.0 | 220.0 | 1.45× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,672.7 | 3,209.1 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 19,900.0 | 13,666.7 | 1.46× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,660.0 | 1,140.0 | 1.46× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 19,833.3 | 13,600.0 | 1.46× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 8,550.0 | 5,862.5 | 1.46× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,475.0 | 1,696.5 | 1.46× faster |
| empty | 3 elements | 125.1 | 85.6 | 1.46× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,054.5 | 8,927.3 | 1.46× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 72,766.7 | 49,733.3 | 1.46× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,700.0 | 3,209.1 | 1.46× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,506,803.8 | 1,028,722.6 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,366.7 | 2,976.2 | 1.47× faster |
| arange: bool | 1 elements | 212.8 | 145.0 | 1.47× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 37,433.3 | 25,500.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,476.2 | 5,090.5 | 1.47× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 150,567.0 | 102,500.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,485.7 | 5,095.3 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,071.4 | 2,090.5 | 1.47× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,881.8 | 4,681.8 | 1.47× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,394.3 | 948.0 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,481.0 | 5,085.8 | 1.47× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,000.0 | 10,866.7 | 1.47× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,366.7 | 21,300.3 | 1.47× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 70,600.3 | 47,933.3 | 1.47× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 6,909.2 | 4,681.8 | 1.48× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 31,533.3 | 21,366.7 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,204.8 | 2,171.4 | 1.48× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,525.0 | 5,775.0 | 1.48× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 8,525.1 | 5,775.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,500.0 | 3,047.7 | 1.48× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 13,345.5 | 9,036.4 | 1.48× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 294,280.6 | 199,260.6 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,495.3 | 3,042.9 | 1.48× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 11,700.0 | 7,916.7 | 1.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,100.0 | 13,600.0 | 1.48× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 31,466.7 | 21,266.7 | 1.48× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 296,667.3 | 200,467.3 | 1.48× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,687.5 | 2,491.7 | 1.48× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 8,550.0 | 5,775.0 | 1.48× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,333.7 | 42,100.0 | 1.48× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 148,900.3 | 100,467.0 | 1.48× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 33,266.7 | 22,433.3 | 1.48× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 19,033.3 | 12,833.3 | 1.48× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,700.0 | 7,883.3 | 1.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,600.0 | 5,119.0 | 1.48× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 7,481.8 | 5,036.4 | 1.49× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 145,800.0 | 98,066.7 | 1.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,975.0 | 4,687.5 | 1.49× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,279.2 | 2,875.0 | 1.49× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,500.0 | 41,967.0 | 1.49× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,816.8 | 10,616.7 | 1.49× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,700.0 | 3,154.5 | 1.49× faster |
| zeros | 3 elements | 136.2 | 91.4 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 18,787.5 | 12,600.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 18,812.6 | 12,612.5 | 1.49× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 62,433.7 | 41,833.3 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 18,825.0 | 12,612.5 | 1.49× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,908.3 | 3,958.3 | 1.49× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,279.2 | 2,866.7 | 1.49× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 16,000.2 | 10,716.7 | 1.49× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 296,567.3 | 198,634.0 | 1.49× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 7,509.1 | 5,027.3 | 1.49× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,381.9 | 8,954.5 | 1.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 20,333.3 | 13,600.3 | 1.50× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,209.2 | 9,500.0 | 1.50× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 93,833.3 | 62,733.7 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 55,200.3 | 36,866.7 | 1.50× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 62,500.3 | 41,733.3 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,062.5 | 12,725.0 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,133.3 | 36,800.3 | 1.50× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 286.2 | 191.0 | 1.50× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 11,716.7 | 7,816.7 | 1.50× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 281.5 | 187.7 | 1.50× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,718.2 | 3,145.5 | 1.50× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 277,780.6 | 185,180.4 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,167.0 | 36,766.7 | 1.50× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 77,933.7 | 51,933.3 | 1.50× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 280.3 | 186.7 | 1.50× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 437,161.2 | 291,220.6 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,576.2 | 3,047.6 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,476.2 | 2,981.0 | 1.50× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 15,833.3 | 10,533.3 | 1.50× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 5,900.0 | 3,925.0 | 1.50× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 31,333.3 | 20,833.7 | 1.50× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,471.4 | 2,971.4 | 1.50× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 71,266.7 | 47,300.0 | 1.51× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,400.0 | 20,833.3 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,871.4 | 7,871.4 | 1.51× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 150,633.7 | 99,866.7 | 1.51× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 581,081.2 | 385,080.8 | 1.51× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 33,100.0 | 21,933.7 | 1.51× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 5,109.6 | 3,385.7 | 1.51× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,881.0 | 2,571.4 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,557.1 | 3,019.0 | 1.51× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 31,400.0 | 20,800.0 | 1.51× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,941.7 | 3,933.3 | 1.51× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,152.4 | 2,085.7 | 1.51× faster |
| float64 | scalar 1,024 | 122.5 | 81.0 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 11,928.6 | 7,885.7 | 1.51× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,567.0 | 24,166.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 55,733.7 | 36,833.3 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 30,566.7 | 20,200.3 | 1.51× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,237.5 | 12,700.1 | 1.51× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 5,925.0 | 3,908.3 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 11,928.6 | 7,857.1 | 1.52× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,138,382.8 | 749,381.8 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,871.4 | 7,814.3 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,554.5 | 4,972.7 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 89,500.3 | 58,866.7 | 1.52× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 4,076.2 | 2,681.0 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,570.8 | 1,032.3 | 1.52× faster |
| float64 | scalar 3 | 122.5 | 80.5 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 11,914.3 | 7,828.6 | 1.52× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,700.0 | 7,683.3 | 1.52× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,844.5 | 6,463.0 | 1.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,762.0 | 5,095.2 | 1.52× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 14,127.3 | 9,272.7 | 1.52× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,847.6 | 2,523.8 | 1.52× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,716.7 | 7,683.3 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,644.6 | 1,078.5 | 1.52× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,666.7 | 7,650.0 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 30,200.3 | 19,800.0 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 30,666.7 | 20,100.0 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 85,033.7 | 55,733.3 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,485.8 | 2,938.1 | 1.53× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,509.1 | 4,918.3 | 1.53× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 11,683.3 | 7,650.0 | 1.53× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,516.7 | 13,433.5 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,757.8 | 1,150.8 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 11,985.7 | 7,842.9 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,985.7 | 7,842.9 | 1.53× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,195.5 | 5,359.0 | 1.53× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,033.3 | 20,933.3 | 1.53× faster |
| arange: bool | 2 elements | 222.0 | 145.0 | 1.53× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 9,000.1 | 5,875.0 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,928.6 | 7,785.7 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,109.2 | 2,029.2 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 30,500.3 | 19,900.0 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,042.9 | 7,857.1 | 1.53× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 37,000.0 | 24,133.3 | 1.53× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,916.7 | 3,858.4 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,985.9 | 7,814.3 | 1.53× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,812.0 | 1,833.3 | 1.53× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 330.3 | 215.3 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 30,333.3 | 19,766.7 | 1.53× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 18,883.3 | 12,300.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 30,400.0 | 19,800.0 | 1.54× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 310.7 | 202.3 | 1.54× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 316,400.8 | 205,820.6 | 1.54× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,866.7 | 2,514.3 | 1.54× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 5,925.1 | 3,850.0 | 1.54× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 32,067.0 | 20,833.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,661.9 | 3,028.6 | 1.54× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 83,033.3 | 53,933.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 30,433.3 | 19,766.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 31,166.7 | 20,233.4 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,971.4 | 7,771.4 | 1.54× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,933.3 | 3,850.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,200.0 | 2,076.2 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 30,700.0 | 19,900.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 30,300.0 | 19,633.7 | 1.54× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 5,933.3 | 3,841.7 | 1.54× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 167,037.7 | 108,118.4 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,028.6 | 7,785.7 | 1.54× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 327,734.0 | 212,100.3 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 89,133.3 | 57,666.7 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,571.4 | 2,957.1 | 1.55× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,284.0 | 5,358.0 | 1.55× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,362.5 | 2,820.8 | 1.55× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,681.0 | 1,733.3 | 1.55× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 170,182.2 | 109,986.6 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 30,333.4 | 19,600.0 | 1.55× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,001.0 | 1,939.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 89,200.0 | 57,633.3 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 30,800.0 | 19,900.0 | 1.55× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,708.3 | 2,395.9 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,100.0 | 7,814.3 | 1.55× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 3,516.7 | 2,270.8 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 89,467.0 | 57,766.7 | 1.55× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,822.0 | 5,049.0 | 1.55× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 23,155.1 | 14,940.0 | 1.55× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,400.0 | 8,000.0 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 30,800.0 | 19,867.0 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,285.7 | 2,119.0 | 1.55× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,999.0 | 6,447.0 | 1.55× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,166.7 | 17,500.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 88,866.7 | 57,233.3 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 89,500.0 | 57,633.3 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 89,733.7 | 57,766.7 | 1.55× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,362.5 | 2,808.3 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 30,500.3 | 19,633.3 | 1.55× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 6,554.6 | 4,218.2 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,142.9 | 7,814.3 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 89,833.7 | 57,800.0 | 1.55× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,147,142.8 | 737,961.8 | 1.55× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,681.0 | 1,723.8 | 1.56× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 88,900.3 | 57,133.3 | 1.56× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,233.3 | 17,500.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 89,466.7 | 57,466.7 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 89,366.7 | 57,400.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,087.5 | 4,550.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,012.5 | 4,500.1 | 1.56× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 20,266.7 | 13,000.2 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 88,967.0 | 57,067.0 | 1.56× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 12,266.7 | 7,866.8 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 30,566.7 | 19,600.0 | 1.56× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 27,200.0 | 17,433.7 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,666.7 | 2,990.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,200.0 | 4,612.5 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 30,966.7 | 19,833.3 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,100.0 | 7,742.9 | 1.56× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,362.5 | 5,987.5 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 89,500.3 | 57,233.7 | 1.56× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 27,266.7 | 17,433.3 | 1.56× faster |
| arange: integer step float dtype | 576 elements | 508.8 | 325.3 | 1.56× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 165,115.2 | 105,481.6 | 1.57× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,337.5 | 5,962.5 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,128.7 | 7,742.9 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,566.7 | 2,914.3 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 89,633.3 | 57,166.7 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,966.7 | 52,100.0 | 1.57× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,266.7 | 2,709.5 | 1.57× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 82,067.0 | 52,100.0 | 1.58× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,700.0 | 9,950.0 | 1.58× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,862.0 | 2,442.9 | 1.58× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 31,800.0 | 20,066.7 | 1.58× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 4,052.4 | 2,557.1 | 1.58× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 4,042.9 | 2,547.7 | 1.59× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,045.0 | 4,437.5 | 1.59× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,545.9 | 2,233.3 | 1.59× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,433.4 | 4,050.0 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,798.4 | 1,132.0 | 1.59× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,375.0 | 5,900.1 | 1.59× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,049.5 | 4,436.0 | 1.59× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 271.5 | 170.7 | 1.59× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 15,850.0 | 9,966.7 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,135.4 | 1,970.8 | 1.59× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 24,894.1 | 15,643.0 | 1.59× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 82,133.7 | 51,600.3 | 1.59× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,166.7 | 17,066.7 | 1.59× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,375.0 | 5,887.5 | 1.59× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,995.9 | 2,508.3 | 1.59× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 321,800.7 | 202,000.3 | 1.59× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,900.0 | 2,447.6 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,250.0 | 4,550.0 | 1.59× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,200.0 | 17,066.7 | 1.59× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 15,566.7 | 9,766.7 | 1.59× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 32,100.3 | 20,133.3 | 1.59× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 15,683.5 | 9,833.5 | 1.59× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 15,850.0 | 9,933.5 | 1.60× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 169,785.9 | 106,381.9 | 1.60× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,166.7 | 12,633.3 | 1.60× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 27,200.3 | 17,033.3 | 1.60× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,745.0 | 4,222.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,309.5 | 2,071.5 | 1.60× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 424,760.8 | 265,820.6 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 62,566.7 | 39,133.7 | 1.60× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 27,233.3 | 17,033.3 | 1.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,337.5 | 4,587.5 | 1.60× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,225.0 | 4,512.5 | 1.60× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,063.6 | 4,409.1 | 1.60× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 919,702.2 | 574,021.4 | 1.60× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 82,700.3 | 51,600.0 | 1.60× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 138,400.3 | 86,300.0 | 1.60× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,695.8 | 2,304.2 | 1.60× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,656.7 | 5,391.8 | 1.61× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,687.5 | 2,295.9 | 1.61× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 6,466.7 | 4,025.0 | 1.61× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,766.7 | 19,767.0 | 1.61× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,200.0 | 8,833.5 | 1.61× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 130,400.3 | 81,100.0 | 1.61× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,525.0 | 2,191.7 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,633.9 | 1,015.4 | 1.61× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 3,533.3 | 2,195.8 | 1.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,958.5 | 1,836.9 | 1.61× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,865.0 | 3,640.0 | 1.61× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 31,800.0 | 19,733.3 | 1.61× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,294.5 | 3,285.0 | 1.61× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 14,183.3 | 8,800.0 | 1.61× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,037.5 | 6,212.5 | 1.62× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,923.9 | 2,428.6 | 1.62× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 301.5 | 186.3 | 1.62× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,766.7 | 1,708.8 | 1.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 7,100.0 | 1.62× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 133,700.3 | 82,500.3 | 1.62× faster |
| sqrt | 1,024 elements | 672.1 | 414.0 | 1.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 15,533.3 | 9,566.7 | 1.62× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 139,967.0 | 86,166.7 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,915.4 | 1,793.8 | 1.63× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,097.0 | 4,360.0 | 1.63× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,770.2 | 1,701.8 | 1.63× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,133.3 | 12,366.7 | 1.63× faster |
| sinh | 3 elements | 261.5 | 160.5 | 1.63× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 85,133.7 | 52,200.0 | 1.63× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 251,889.2 | 154,408.1 | 1.63× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,019.0 | 2,461.9 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,909.2 | 1,781.6 | 1.63× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 90,900.0 | 55,533.3 | 1.64× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 149,033.3 | 91,033.7 | 1.64× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 335,841.0 | 205,120.6 | 1.64× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 47,800.0 | 29,133.3 | 1.64× faster |
| sin out **Below 2.0×** | 8 elements | 320.0 | 195.0 | 1.64× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,441.7 | 3,925.0 | 1.64× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,373.5 | 4,492.0 | 1.64× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 335.7 | 204.3 | 1.64× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 13,300.0 | 8,091.0 | 1.64× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,130.3 | 1,295.3 | 1.64× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 6,458.3 | 3,925.0 | 1.65× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,183.3 | 8,616.7 | 1.65× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 6,800.0 | 4,128.6 | 1.65× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 288.3 | 175.0 | 1.65× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 14,166.7 | 8,600.0 | 1.65× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 47,733.7 | 28,966.7 | 1.65× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 39,266.7 | 23,800.0 | 1.65× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,146.5 | 4,327.0 | 1.65× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,800.0 | 2,300.0 | 1.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,100.0 | 1,876.2 | 1.65× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 89,200.0 | 53,933.3 | 1.65× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 13,554.5 | 8,190.9 | 1.65× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,408.0 | 4,469.5 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,926.2 | 1,763.1 | 1.66× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,300.0 | 8,009.2 | 1.66× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 4,257.1 | 2,561.9 | 1.66× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,445.5 | 8,090.9 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,418.3 | 8,072.7 | 1.66× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,583.3 | 61,069.6 | 1.66× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,600.0 | 6,366.7 | 1.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,333.3 | 33,833.7 | 1.67× faster |
| log10 | 3 elements | 253.5 | 152.2 | 1.67× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,533.3 | 23,733.3 | 1.67× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,906.2 | 1,744.6 | 1.67× faster |
| iterable | 1,024 elements | 112.5 | 67.5 | 1.67× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 10,062.5 | 6,037.5 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 324,140.8 | 194,420.4 | 1.67× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 315,160.8 | 188,960.6 | 1.67× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 6,672.8 | 4,000.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,912.3 | 1,744.6 | 1.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,138.1 | 1,876.2 | 1.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,061.9 | 1,828.6 | 1.67× faster |
| iterable | 3 elements | 113.5 | 67.8 | 1.68× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,984.0 | 5,360.9 | 1.68× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 19,333.3 | 11,533.3 | 1.68× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,018.2 | 8,354.5 | 1.68× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,672.7 | 4,572.7 | 1.68× faster |
| arctan2 | 3 elements | 256.2 | 152.6 | 1.68× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,463.6 | 8,018.2 | 1.68× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,472.8 | 8,018.2 | 1.68× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 314.0 | 186.8 | 1.68× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,218.2 | 4,290.9 | 1.68× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,391.5 | 2,609.5 | 1.68× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,189.5 | 1,300.0 | 1.68× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,435.5 | 7,972.0 | 1.69× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 5,010.0 | 2,970.0 | 1.69× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 6,736.5 | 3,990.9 | 1.69× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,050.1 | 5,950.0 | 1.69× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,740.0 | 1,030.0 | 1.69× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 19,433.3 | 11,500.0 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,976.9 | 1,760.0 | 1.69× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,487.5 | 9,151.0 | 1.69× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,328,083.2 | 784,702.0 | 1.69× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 218,280.4 | 128,800.4 | 1.69× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 10,062.5 | 5,937.5 | 1.69× faster |
| arcsin | 3 elements | 245.0 | 144.5 | 1.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 19,500.3 | 11,500.0 | 1.70× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 140,167.0 | 82,600.3 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,984.6 | 1,756.9 | 1.70× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 143,400.3 | 84,400.3 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,975.4 | 1,750.8 | 1.70× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,662.5 | 3,919.0 | 1.70× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,021.9 | 5,305.5 | 1.70× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 321.0 | 188.7 | 1.70× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,145.2 | 111,183.1 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,562.5 | 4,437.5 | 1.70× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,236.4 | 4,245.5 | 1.70× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,376.0 | 2,565.5 | 1.71× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 311,140.8 | 182,320.4 | 1.71× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,856.8 | 4,014.3 | 1.71× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 23,899.0 | 13,984.0 | 1.71× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,846.5 | 4,002.0 | 1.71× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,161.9 | 1,847.6 | 1.71× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 19,633.3 | 11,467.0 | 1.71× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,170.8 | 1,850.0 | 1.71× faster |
| in-place multiply | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,841.0 | 1,656.3 | 1.72× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,175.0 | 1,850.0 | 1.72× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,800.0 | 2,212.5 | 1.72× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 351.3 | 204.5 | 1.72× faster |
| arcsinh | 3 elements | 268.5 | 156.3 | 1.72× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,831.6 | 1,647.4 | 1.72× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 423,603.5 | 246,137.5 | 1.72× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 318.0 | 184.7 | 1.72× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,566.7 | 6,133.3 | 1.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,024.6 | 1,755.4 | 1.72× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,233.7 | 22,766.7 | 1.72× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,316,263.4 | 763,561.8 | 1.72× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 6,663.6 | 3,863.6 | 1.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,027.7 | 1,755.4 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,317,803.2 | 763,741.8 | 1.73× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 565.3 | 327.5 | 1.73× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 139,900.3 | 81,033.3 | 1.73× faster |
| expm1 | 3 elements | 262.5 | 152.0 | 1.73× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,842.1 | 1,645.6 | 1.73× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 316,040.8 | 182,900.4 | 1.73× faster |
| arctan | 3 elements | 243.0 | 140.5 | 1.73× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,195.8 | 1,845.8 | 1.73× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 444,560.8 | 256,720.4 | 1.73× faster |
| Arguments: empty like shape | 8 × 3, float64 | 296.5 | 171.0 | 1.73× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 35,033.3 | 20,200.0 | 1.73× faster |
| log | 3 elements | 240.3 | 138.5 | 1.73× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,833.8 | 1,633.5 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 264,575.3 | 152,483.2 | 1.74× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,508.4 | 2,595.8 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,228.6 | 1,857.1 | 1.74× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 141,167.0 | 81,166.7 | 1.74× faster |
| tan | 3 elements | 217.9 | 125.3 | 1.74× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,008.3 | 2,304.2 | 1.74× faster |
| log1p | 3 elements | 267.5 | 153.8 | 1.74× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,516.7 | 2,595.8 | 1.74× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,620.5 | 2,654.0 | 1.74× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,989.5 | 1,140.0 | 1.75× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 35,100.0 | 20,100.0 | 1.75× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 432,118.3 | 247,450.8 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 685.2 | 392.2 | 1.75× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,165.5 | 1,239.5 | 1.75× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,606.0 | 2,636.0 | 1.75× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,883.7 | 109,232.4 | 1.75× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 6,736.4 | 3,854.5 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 723.0 | 413.7 | 1.75× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,916.0 | 1,096.0 | 1.75× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 451,228.5 | 258,110.3 | 1.75× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 354.5 | 202.8 | 1.75× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 777,121.8 | 444,441.2 | 1.75× faster |
| exp | 3 elements | 254.5 | 145.5 | 1.75× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 312.3 | 178.5 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,030.8 | 1,732.3 | 1.75× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,359,083.4 | 775,981.8 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,041.5 | 1,733.9 | 1.75× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 332.0 | 189.2 | 1.75× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,695,186.8 | 1,536,123.8 | 1.75× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,266.7 | 1,858.3 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,614.3 | 4,328.6 | 1.76× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,397.0 | 4,204.0 | 1.76× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 35,800.0 | 20,333.3 | 1.76× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 428,928.8 | 243,608.5 | 1.76× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 46,089.1 | 26,166.1 | 1.76× faster |
| integer operator.power | 3 elements, int64 | 268.5 | 152.4 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,614.3 | 4,309.5 | 1.77× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,404,982.8 | 795,001.6 | 1.77× faster |
| Array method: flatten | 1,024 elements | 347.4 | 196.4 | 1.77× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,750.0 | 3,250.0 | 1.77× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 248,109.8 | 140,204.4 | 1.77× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,887.7 | 1,066.7 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,542.9 | 4,261.9 | 1.77× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 352.8 | 199.2 | 1.77× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,064.5 | 1,165.8 | 1.77× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 187,379.7 | 105,764.9 | 1.77× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 34,633.7 | 19,533.3 | 1.77× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 243,350.0 | 137,196.4 | 1.77× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 272,120.6 | 153,220.4 | 1.78× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,405.0 | 3,042.5 | 1.78× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,187.5 | 15,300.1 | 1.78× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,614.3 | 4,281.0 | 1.78× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,743.0 | 1,542.0 | 1.78× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,900.5 | 1,068.3 | 1.78× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 72,800.3 | 40,900.3 | 1.78× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 346.3 | 194.5 | 1.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,200.0 | 1,795.2 | 1.78× faster |
| arccos | 3 elements | 220.5 | 123.7 | 1.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,552.4 | 4,233.3 | 1.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,476.2 | 4,190.5 | 1.78× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,001.8 | 3,923.5 | 1.78× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 362.8 | 203.2 | 1.78× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 27,262.6 | 15,275.1 | 1.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,481.0 | 4,190.5 | 1.79× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,325.1 | 15,300.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,612.9 | 902.4 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,676.2 | 4,290.5 | 1.79× faster |
| Array method: copy | 1,024 elements | 347.6 | 194.2 | 1.79× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,802,887.0 | 1,564,124.0 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,714.3 | 4,304.8 | 1.79× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 27,312.5 | 15,237.5 | 1.79× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 790,241.8 | 440,701.2 | 1.79× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 362.0 | 201.7 | 1.79× faster |
| Array method: copy | 3 elements | 178.2 | 99.3 | 1.79× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,412.5 | 2,458.3 | 1.79× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 44,744.6 | 24,903.1 | 1.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,609.6 | 4,233.3 | 1.80× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 2,404.2 | 1,337.5 | 1.80× faster |
| sin | 3 elements | 223.0 | 124.0 | 1.80× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 365.3 | 203.0 | 1.80× faster |
| log2 | 3 elements | 260.5 | 144.8 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 973.0 | 540.6 | 1.80× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| deg2rad | 3 elements | 218.0 | 121.1 | 1.80× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 2,416.7 | 1,341.7 | 1.80× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,420.8 | 2,454.2 | 1.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,738.1 | 4,295.3 | 1.80× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,065.8 | 1,145.0 | 1.80× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 370.0 | 205.0 | 1.80× faster |
| Arguments: repeat counts | 8 × 3, float64 | 664.8 | 368.0 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,110.8 | 1,721.5 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,733.3 | 4,276.2 | 1.81× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,334.5 | 1,843.8 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,113.8 | 1,721.5 | 1.81× faster |
| frombuffer.writable | 3 elements | 192.3 | 106.2 | 1.81× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 41,535.0 | 22,937.5 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,666.7 | 4,233.3 | 1.81× faster |
| Column-major output: less | 16 × 8, float64, transposed | 367.7 | 203.0 | 1.81× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,233.3 | 1,783.3 | 1.81× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,368.7 | 1,306.2 | 1.81× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,012.9 | 4,967.6 | 1.81× faster |
| Column-major output: less | 15 × 9, float64, transposed | 372.0 | 205.0 | 1.81× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,406.0 | 2,977.5 | 1.82× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,374.8 | 1,858.0 | 1.82× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,225.0 | 4,527.5 | 1.82× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 347.0 | 191.0 | 1.82× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 357.0 | 196.5 | 1.82× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,028.5 | 1,116.5 | 1.82× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,225.0 | 1,775.0 | 1.82× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,215.8 | 1,219.3 | 1.82× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,187.7 | 2,854.4 | 1.82× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,816.7 | 3,200.0 | 1.82× faster |
| cos | 3 elements | 221.5 | 121.8 | 1.82× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 844,681.6 | 464,621.0 | 1.82× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 367.7 | 202.2 | 1.82× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,022.2 | 2,210.3 | 1.82× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,275.0 | 1,250.0 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,935.4 | 1,612.3 | 1.82× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 190,401.7 | 104,558.9 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 191.8 | 105.2 | 1.82× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 255,000.6 | 139,860.4 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,229.2 | 1,770.8 | 1.82× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,671.4 | 4,204.8 | 1.82× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 373.3 | 204.5 | 1.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,120.0 | 1,709.2 | 1.83× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 371.5 | 203.5 | 1.83× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 499,673.4 | 273,657.6 | 1.83× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 350.8 | 192.0 | 1.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,127.7 | 1,710.8 | 1.83× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 640.0 | 350.0 | 1.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,915.4 | 1,593.8 | 1.83× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,319.0 | 1,814.3 | 1.83× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 851,241.8 | 465,221.0 | 1.83× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 380.8 | 208.0 | 1.83× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,012.6 | 10,375.0 | 1.83× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 330.0 | 180.0 | 1.83× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 193,025.7 | 105,226.4 | 1.83× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 368.8 | 201.0 | 1.83× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 354.3 | 193.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 18,975.0 | 10,337.5 | 1.84× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,235.1 | 2,850.9 | 1.84× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,278.9 | 1,240.6 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 355.5 | 193.5 | 1.84× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,221.1 | 2,840.4 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 18,787.5 | 10,212.5 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 18,787.6 | 10,212.5 | 1.84× faster |
| concatenate | 1,024 elements | 744.5 | 404.5 | 1.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,050.1 | 10,350.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,100.0 | 10,375.0 | 1.84× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 811,562.0 | 440,701.2 | 1.84× faster |
| integer floor divide | 3 elements, int64 | 241.6 | 131.2 | 1.84× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,245.8 | 1,762.5 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 362.8 | 196.7 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,062.6 | 10,337.5 | 1.84× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 357.8 | 194.0 | 1.84× faster |
| empty like | 3 elements | 217.3 | 117.7 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,847.7 | 4,252.4 | 1.85× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,372.9 | 1,285.4 | 1.85× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 354.0 | 191.8 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,087.6 | 10,337.5 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,978.5 | 1,612.3 | 1.85× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,370.9 | 1,283.3 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,290.5 | 1,781.0 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,137.5 | 10,350.0 | 1.85× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 358.8 | 194.0 | 1.85× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,834.5 | 2,073.3 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,762.0 | 4,195.2 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,150.0 | 10,350.1 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,175.1 | 10,362.5 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 960.5 | 518.8 | 1.85× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 360.8 | 194.8 | 1.85× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 429,161.0 | 231,640.6 | 1.85× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,977.5 | 11,322.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,700.0 | 1.85× faster |
| Array method: flatten | 3 elements | 188.9 | 101.8 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 192,726.7 | 103,906.6 | 1.85× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 47,066.7 | 25,366.7 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,766.7 | 4,185.7 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,112.6 | 10,300.0 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,212.5 | 10,350.1 | 1.86× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,000.0 | 4,309.1 | 1.86× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,029.2 | 1,092.3 | 1.86× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 367.0 | 197.5 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,187.5 | 10,325.0 | 1.86× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 42,578.5 | 22,897.0 | 1.86× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 256,260.4 | 137,680.2 | 1.86× faster |
| Column-major output: add | 16 × 8, float64, transposed | 362.5 | 194.8 | 1.86× faster |
| degrees | 3 elements | 216.9 | 116.5 | 1.86× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,166.7 | 29,600.0 | 1.86× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 380.3 | 204.0 | 1.86× faster |
| Column-major output: square | 16 × 8, float64, transposed | 350.5 | 188.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,610.9 | 864.1 | 1.86× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 262.0 | 140.5 | 1.86× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 72,667.0 | 38,967.0 | 1.86× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,266.7 | 29,633.3 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,237.6 | 10,312.5 | 1.87× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 509.0 | 272.8 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 55,466.7 | 29,700.3 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,237.6 | 10,300.0 | 1.87× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,235.4 | 1,195.8 | 1.87× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,966.7 | 19,766.7 | 1.87× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 256,800.4 | 137,220.4 | 1.87× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,933.3 | 19,733.3 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,350.0 | 10,337.5 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,600.0 | 29,700.3 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,287.5 | 10,300.1 | 1.87× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,009.1 | 1,072.7 | 1.87× faster |
| rad2deg | 3 elements | 221.1 | 118.1 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 55,633.7 | 29,700.0 | 1.87× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,855.0 | 2,057.2 | 1.87× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,202.0 | 1,708.8 | 1.87× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 55,767.0 | 29,733.3 | 1.88× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 43,967.0 | 23,433.3 | 1.88× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 7,614.3 | 4,057.1 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,700.0 | 29,666.7 | 1.88× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,224.6 | 2,782.5 | 1.88× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 351.3 | 187.0 | 1.88× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 423,461.0 | 225,440.6 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 55,833.3 | 29,700.0 | 1.88× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,885.0 | 2,066.5 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 360.5 | 191.8 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,733.7 | 29,633.3 | 1.88× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 382.7 | 203.5 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,800.0 | 29,666.7 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,900.0 | 29,700.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 55,900.3 | 29,700.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,900.0 | 29,666.7 | 1.88× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,245.9 | 1,191.7 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 348.5 | 184.8 | 1.89× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 352.5 | 186.8 | 1.89× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,000.3 | 29,666.7 | 1.89× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 397.0 | 210.3 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 56,400.3 | 29,866.7 | 1.89× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 348.5 | 184.5 | 1.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 734.0 | 388.3 | 1.89× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,312.5 | 4,925.0 | 1.89× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 341.5 | 180.5 | 1.89× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,266.7 | 29,733.3 | 1.89× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,167.0 | 5,900.0 | 1.89× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,100.3 | 29,633.3 | 1.89× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,832,244.6 | 967,382.4 | 1.89× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 334.0 | 176.3 | 1.90× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,712.3 | 1,958.5 | 1.90× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,056.9 | 1,084.6 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 348.5 | 183.8 | 1.90× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,272.9 | 1,197.9 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 366.8 | 193.3 | 1.90× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 56,433.3 | 29,733.3 | 1.90× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 354.0 | 186.5 | 1.90× faster |
| radians | 3 elements | 225.7 | 118.9 | 1.90× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,269.9 | 4,882.0 | 1.90× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 23,084.5 | 12,155.0 | 1.90× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,366.7 | 29,666.7 | 1.90× faster |
| true divide | 1,024 elements | 518.5 | 272.9 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 344.8 | 181.3 | 1.90× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 28,467.1 | 14,942.5 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,833.7 | 31,400.0 | 1.91× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,200.0 | 22,133.3 | 1.91× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,383.0 | 1,774.0 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,517.6 | 4,987.9 | 1.91× faster |
| Column-major output: add | 15 × 9, int64, transposed | 390.0 | 204.3 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 727.3 | 380.9 | 1.91× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,533.0 | 3,420.5 | 1.91× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,874.0 | 3,075.0 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 349.8 | 183.0 | 1.91× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 370.5 | 193.8 | 1.91× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,398.5 | 4,914.1 | 1.91× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,033.9 | 1,586.2 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,610.9 | 841.4 | 1.91× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,227.1 | 1,162.5 | 1.92× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 529.8 | 276.5 | 1.92× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 21,333.3 | 11,133.3 | 1.92× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 21,816.0 | 11,369.5 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,550.0 | 8,100.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 250.0 | 1.92× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 28,818.6 | 15,009.0 | 1.92× faster |
| Column-major output: add | 16 × 8, int64, transposed | 388.5 | 202.2 | 1.92× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 382.5 | 199.0 | 1.92× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 501.3 | 260.7 | 1.92× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,066.7 | 5,233.3 | 1.92× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,341.7 | 1,216.7 | 1.92× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 2,470.8 | 1,283.3 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 680.1 | 353.1 | 1.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 671.9 | 348.8 | 1.93× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,358.4 | 2,262.5 | 1.93× faster |
| integer multiply | 1,024 elements, int64 | 653.2 | 339.0 | 1.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,738.1 | 4,533.3 | 1.93× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,651.5 | 3,446.7 | 1.93× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,239.6 | 1,160.4 | 1.93× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,028.6 | 4,157.1 | 1.93× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 403.0 | 208.5 | 1.93× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 46,267.0 | 23,933.3 | 1.93× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,352.1 | 1,216.7 | 1.93× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 401.5 | 207.5 | 1.93× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 364.8 | 188.5 | 1.94× faster |
| sqrt out **Below 2.0×** | 8 elements | 300.0 | 155.0 | 1.94× faster |
| Column-major output: add | 15 × 9, float64, transposed | 397.0 | 205.0 | 1.94× faster |
| concatenate | 3 elements | 407.7 | 210.5 | 1.94× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,325.0 | 1,200.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 228,988.0 | 118,183.9 | 1.94× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,345.9 | 2,241.7 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,619.1 | 835.2 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,900.0 | 8,200.0 | 1.94× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,021.0 | 4,646.0 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 361.7 | 186.3 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 518.8 | 267.0 | 1.94× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 376.0 | 193.5 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 349.5 | 179.8 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,527.8 | 4,896.9 | 1.95× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.8 | 178.0 | 1.95× faster |
| arange: fractional step | 576 elements | 558.3 | 286.5 | 1.95× faster |
| arange: descending float | 576 elements | 558.8 | 286.5 | 1.95× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,930.6 | 11,757.0 | 1.95× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,268.7 | 1,162.5 | 1.95× faster |
| Arguments: astype dtype | 8 × 3, float64 | 222.5 | 114.0 | 1.95× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 398.2 | 204.0 | 1.95× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 402.2 | 206.0 | 1.95× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 399.5 | 204.5 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 743.4 | 380.5 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 888.7 | 454.8 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 672.7 | 344.1 | 1.95× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 347.5 | 177.7 | 1.95× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 425.8 | 217.8 | 1.96× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,314.0 | 1,694.8 | 1.96× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 1,963.2 | 1,003.5 | 1.96× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,016.9 | 1,030.8 | 1.96× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,687.5 | 3,413.5 | 1.96× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,280.1 | 1,163.3 | 1.96× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 2,516.7 | 1,283.3 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 479.5 | 244.5 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,853.5 | 4,513.3 | 1.96× faster |
| divide | 1,024 elements | 503.1 | 256.4 | 1.96× faster |
| Arguments: bincount weights | 8 elements | 346.5 | 176.5 | 1.96× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,389.6 | 1,216.7 | 1.96× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 198,902.6 | 101,267.2 | 1.96× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,912.0 | 4,534.0 | 1.97× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,927.7 | 980.0 | 1.97× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,859.4 | 4,503.5 | 1.97× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,100.0 | 4,114.3 | 1.97× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 232,379.7 | 118,001.8 | 1.97× faster |
| fmax | 1,024 elements | 487.5 | 247.5 | 1.97× faster |
| subtract | 1,024 elements | 471.0 | 239.1 | 1.97× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,929.5 | 7,577.5 | 1.97× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,166.7 | 5,666.7 | 1.97× faster |
| arange: float stop | 576 elements | 529.2 | 268.5 | 1.97× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 348.5 | 176.7 | 1.97× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 253,820.6 | 128,720.4 | 1.97× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 370.5 | 187.7 | 1.97× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,898.5 | 7,548.0 | 1.97× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,854,824.6 | 939,062.4 | 1.98× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 371.5 | 188.0 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 373.0 | 188.7 | 1.98× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,142.9 | 4,114.3 | 1.98× faster |
| integer operator.multiply | 1,024 elements, int64 | 689.0 | 348.1 | 1.98× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,952.5 | 4,520.0 | 1.98× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 231,297.3 | 116,767.1 | 1.98× faster |
| Array method: astype | 3 elements | 239.1 | 120.7 | 1.98× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 714.5 | 360.5 | 1.98× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 362.7 | 183.0 | 1.98× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,925.1 | 1,475.3 | 1.98× faster |
| Arguments: full like array fill | 8 × 3, float64 | 604.7 | 305.0 | 1.98× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 274,000.4 | 138,180.4 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 563.3 | 284.0 | 1.98× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,200.0 | 1,109.1 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 424.5 | 214.0 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 369.0 | 186.0 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 668.4 | 336.7 | 1.98× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 59,500.0 | 29,966.7 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 244.0 | 122.8 | 1.99× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,886.0 | 4,468.8 | 1.99× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 369.0 | 185.3 | 1.99× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 235,960.4 | 118,460.2 | 1.99× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 372.5 | 187.0 | 1.99× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 51,367.0 | 25,766.7 | 1.99× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,110.8 | 1,560.0 | 1.99× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 334.3 | 167.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 465.0 | 233.0 | 2.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,679.0 | 2,845.6 | 2.00× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 841.0 | 421.1 | 2.00× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,287.5 | 4,650.0 | 2.00× faster |
| Column-major output: square | 15 × 9, float64, transposed | 377.5 | 189.0 | 2.00× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,552.4 | 3,781.0 | 2.00× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 56,600.0 | 28,333.3 | 2.00× faster |
| in-place power | 1,024 elements | 999.9 | 500.0 | 2.00× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 210.0 | 2.00× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,476.2 | 3,738.1 | 2.00× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,036.4 | 1,018.2 | 2.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place add | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place subtract | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place multiply | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 376.0 | 188.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.5 | 600.0 | 2.00× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 398.7 | 199.3 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 763.3 | 381.3 | 2.00× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 369.5 | 184.5 | 2.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,625.0 | 15,287.5 | 2.00× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 363.7 | 181.5 | 2.00× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 347.8 | 173.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 798.0 | 397.7 | 2.01× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 851.0 | 424.0 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,604.8 | 3,785.7 | 2.01× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 247,900.4 | 123,400.4 | 2.01× faster |
| add | 1,024 elements | 471.5 | 234.7 | 2.01× faster |
| Arguments: bincount minlength | 8 elements | 368.8 | 183.5 | 2.01× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,893.8 | 3,427.0 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 768.7 | 382.0 | 2.01× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,900.0 | 29,767.0 | 2.01× faster |
| power | 3 elements | 256.4 | 127.4 | 2.01× faster |
| Output reuse: rint | 512 × 3, float64 | 396.0 | 196.8 | 2.01× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,066.7 | 5,000.0 | 2.01× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,133.3 | 10,000.0 | 2.01× faster |
| Output reuse: ceil | 512 × 3, float64 | 400.2 | 198.8 | 2.01× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 7,971.4 | 3,957.1 | 2.01× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,852.0 | 6,379.5 | 2.01× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 30,700.1 | 15,237.5 | 2.01× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 420.8 | 208.8 | 2.02× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 346.8 | 172.0 | 2.02× faster |
| integer remainder | 3 elements, int64 | 244.1 | 121.1 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 326.0 | 161.5 | 2.02× faster |
| arange: integer step | 576 elements | 552.7 | 273.8 | 2.02× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,537.5 | 4,225.0 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 683.6 | 338.3 | 2.02× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 410.3 | 203.0 | 2.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 8,228.7 | 4,071.4 | 2.02× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,941.7 | 1,454.2 | 2.02× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 381.3 | 188.2 | 2.03× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 368.7 | 182.0 | 2.03× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,847.0 | 8,806.9 | 2.03× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,275.8 | 1,122.6 | 2.03× faster |
| integer divmod | 3 elements, int64 | 552.5 | 272.4 | 2.03× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,636.9 | 1,300.0 | 2.03× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 350.5 | 172.8 | 2.03× faster |
| integer mod | 3 elements, int64 | 244.0 | 120.2 | 2.03× faster |
| isinf | 1,024 elements | 393.2 | 193.8 | 2.03× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 148,600.3 | 73,200.0 | 2.03× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 371.0 | 182.7 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 330.0 | 2.03× faster |
| Output reuse: floor | 512 × 3, float64 | 401.5 | 197.8 | 2.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 673.4 | 331.6 | 2.03× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 364.5 | 179.5 | 2.03× faster |
| pow | 3 elements | 257.0 | 126.3 | 2.03× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,950.0 | 1,450.0 | 2.03× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 15,823.4 | 7,775.4 | 2.04× faster |
| integer maximum | 1,024 elements, int64 | 478.3 | 235.0 | 2.04× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 229,503.4 | 112,761.1 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| maximum | 1,024 elements | 474.4 | 233.0 | 2.04× faster |
| logical and | 3 elements | 250.5 | 123.1 | 2.04× faster |
| Output reuse: abs | 512 × 3, float64 | 423.3 | 207.7 | 2.04× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,445.5 | 1,690.9 | 2.04× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,649.1 | 1,300.0 | 2.04× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 388.0 | 190.2 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 556.3 | 272.7 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 666.4 | 326.6 | 2.04× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,442.3 | 706.8 | 2.04× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,362.5 | 4,587.5 | 2.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,971.1 | 965.6 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 692.2 | 339.1 | 2.04× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,550.0 | 4,187.5 | 2.04× faster |
| array | 3 elements | 219.2 | 107.4 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 673.4 | 329.7 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 272.7 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,666.7 | 3,752.4 | 2.04× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 355.0 | 173.8 | 2.04× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,798.5 | 2,348.5 | 2.04× faster |
| integer subtract | 1,024 elements, int64 | 537.9 | 263.3 | 2.04× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,057.1 | 3,942.9 | 2.04× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,291.7 | 2,100.0 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 512.5 | 250.8 | 2.04× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 347.5 | 170.0 | 2.04× faster |
| integer minimum | 1,024 elements, int64 | 493.4 | 241.3 | 2.04× faster |
| isnan | 1,024 elements | 393.3 | 192.3 | 2.05× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 368.8 | 180.3 | 2.05× faster |
| isfinite | 3 elements | 242.5 | 118.5 | 2.05× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 61,200.0 | 29,900.3 | 2.05× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 691.4 | 337.5 | 2.05× faster |
| signbit | 3 elements | 251.0 | 122.5 | 2.05× faster |
| bitwise or | 1,024 elements | 533.5 | 260.2 | 2.05× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,663.6 | 3,736.4 | 2.05× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 8,512.6 | 4,150.0 | 2.05× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 363.8 | 177.3 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 717.2 | 349.2 | 2.05× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 8,500.0 | 4,137.5 | 2.05× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,116.7 | 1,516.7 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 510.8 | 248.5 | 2.06× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 405.5 | 197.3 | 2.06× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,516.7 | 2,683.3 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 697.3 | 339.1 | 2.06× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,227.7 | 1,083.0 | 2.06× faster |
| hypot | 3 elements | 246.6 | 119.9 | 2.06× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,714.1 | 2,777.2 | 2.06× faster |
| fmin.different | 1,024 elements | 466.2 | 226.5 | 2.06× faster |
| fmin | 1,024 elements | 498.8 | 242.3 | 2.06× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 425.3 | 206.5 | 2.06× faster |
| bitwise xor | 1,024 elements | 528.2 | 256.4 | 2.06× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,622.0 | 787.3 | 2.06× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,350.0 | 4,537.6 | 2.06× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,200.0 | 28,233.3 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,446.0 | 701.0 | 2.06× faster |
| Arguments: tobytes order | 8 × 3, float64 | 259.0 | 125.5 | 2.06× faster |
| isscalar | 3 elements | 533.5 | 258.5 | 2.06× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 252,680.6 | 122,420.4 | 2.06× faster |
| integer less | 1,024 elements, int64 | 434.2 | 210.4 | 2.06× faster |
| minimum | 1,024 elements | 469.1 | 227.2 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 478.0 | 231.5 | 2.06× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,916.9 | 927.7 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 527.2 | 255.0 | 2.07× faster |
| isnan | 3 elements | 244.5 | 118.3 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 936.8 | 453.0 | 2.07× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,164,943.0 | 563,261.4 | 2.07× faster |
| Output reuse: sign | 512 × 3, float64 | 898.3 | 434.3 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 525.5 | 254.0 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 525.5 | 254.0 | 2.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,167.2 | 4,430.9 | 2.07× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,128.6 | 3,928.6 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,655.5 | 1,282.8 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 5,792.2 | 2,796.1 | 2.07× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 595,242.4 | 287,312.8 | 2.07× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,794.4 | 7,617.3 | 2.07× faster |
| Output reuse: divide | 512 × 3, float64 | 640.0 | 308.5 | 2.07× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,924.6 | 927.7 | 2.07× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 430.0 | 207.2 | 2.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 9,200.0 | 2.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,023.4 | 2,900.2 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,471.9 | 1,189.8 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 527.0 | 253.5 | 2.08× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,000.1 | 9,137.5 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 542.1 | 260.7 | 2.08× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 400.0 | 192.3 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,762.0 | 3,728.6 | 2.08× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,483.3 | 2,633.3 | 2.08× faster |
| integer minimum | 3 elements, int64 | 242.3 | 116.3 | 2.08× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,877.5 | 901.5 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 675.4 | 324.2 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 713.3 | 342.2 | 2.08× faster |
| trunc | 1,024 elements | 427.0 | 204.7 | 2.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,700.0 | 3,690.9 | 2.09× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 507.0 | 243.0 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 408.0 | 195.5 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 18,812.5 | 9,012.5 | 2.09× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 255,560.6 | 122,420.2 | 2.09× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,164,662.8 | 557,621.2 | 2.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,062.5 | 9,125.0 | 2.09× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,939.0 | 928.0 | 2.09× faster |
| integer equal | 1,024 elements, int64 | 457.6 | 218.9 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,101.2 | 1,004.7 | 2.09× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,109.5 | 530.2 | 2.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,709.1 | 3,681.8 | 2.09× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,427.3 | 1,636.4 | 2.09× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,110.9 | 1,007.4 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 693.4 | 330.9 | 2.10× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 475.3 | 226.7 | 2.10× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 544.8 | 259.8 | 2.10× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,571.0 | 7,423.5 | 2.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 8,909.0 | 4,246.5 | 2.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 683.6 | 325.8 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 657.4 | 313.3 | 2.10× faster |
| isscalar | 1,024 elements | 537.2 | 256.0 | 2.10× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,830.0 | 9,924.8 | 2.10× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,112.6 | 9,100.0 | 2.10× faster |
| square | 1,024 elements | 458.0 | 218.0 | 2.10× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 275,680.6 | 131,140.4 | 2.10× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 145,833.3 | 69,367.0 | 2.10× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 527.8 | 251.0 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 671.9 | 319.5 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,009.4 | 955.5 | 2.10× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 423,201.0 | 201,220.4 | 2.10× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,016.9 | 958.5 | 2.10× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 530.5 | 252.0 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 8,908.2 | 4,229.3 | 2.11× faster |
| Output reuse: degrees | 8 × 3, float64 | 222.7 | 105.7 | 2.11× faster |
| greater | 1,024 elements | 447.2 | 212.3 | 2.11× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,525.6 | 7,370.1 | 2.11× faster |
| integer greater | 1,024 elements, int64 | 462.3 | 219.4 | 2.11× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,627.4 | 3,145.5 | 2.11× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 430.0 | 204.0 | 2.11× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 474,781.0 | 225,020.6 | 2.11× faster |
| Arguments: eye dtype | 512 × 3, int64 | 950.0 | 450.0 | 2.11× faster |
| less | 1,024 elements | 450.0 | 213.1 | 2.11× faster |
| isinf | 3 elements | 249.8 | 118.2 | 2.11× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,350.0 | 2.11× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 8,242.9 | 3,900.0 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,212.5 | 9,087.5 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,528.9 | 4,507.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,990.6 | 941.4 | 2.11× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,212.5 | 1,991.7 | 2.12× faster |
| bitwise invert | 3 elements | 214.4 | 101.4 | 2.12× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,353.3 | 7,257.9 | 2.12× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,379.5 | 6,324.0 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 506.8 | 239.5 | 2.12× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 1,933.8 | 913.9 | 2.12× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,628.3 | 769.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,355.9 | 1,112.5 | 2.12× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,024.6 | 955.4 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 709.8 | 334.8 | 2.12× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 384,160.8 | 181,180.6 | 2.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,478.5 | 4,464.5 | 2.12× faster |
| Array method: astype | 1,024 elements | 482.4 | 227.1 | 2.12× faster |
| multiply | 1,024 elements | 480.6 | 226.2 | 2.12× faster |
| Arguments: astype dtype | 512 × 3, float64 | 595.0 | 280.0 | 2.12× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,533.7 | 26,133.3 | 2.13× faster |
| empty like | 1,024 elements | 237.5 | 111.7 | 2.13× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,627.3 | 3,118.2 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 55,833.7 | 26,266.7 | 2.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,200.3 | 25,967.0 | 2.13× faster |
| equal | 1,024 elements | 448.9 | 211.2 | 2.13× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,936.9 | 910.8 | 2.13× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,007.7 | 7,523.7 | 2.13× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,483.3 | 697.0 | 2.13× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 410.7 | 193.0 | 2.13× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,517.5 | 713.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 55,500.0 | 26,067.0 | 2.13× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,069.6 | 50,251.6 | 2.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 661.7 | 310.6 | 2.13× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,630.8 | 1,703.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| fromiter | 3 elements | 462.8 | 217.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 376.6 | 176.6 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,038.3 | 954.7 | 2.14× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,036.4 | 3,763.6 | 2.14× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,011.2 | 2,815.1 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 714.5 | 334.4 | 2.14× faster |
| greater equal | 1,024 elements | 452.9 | 211.9 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 683.2 | 319.5 | 2.14× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,046.2 | 956.9 | 2.14× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 3,914.8 | 1,830.8 | 2.14× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,930.6 | 49,535.3 | 2.14× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,947.7 | 910.8 | 2.14× faster |
| invert | 3 elements | 215.5 | 100.8 | 2.14× faster |
| sign | 1,024 elements | 795.0 | 371.6 | 2.14× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 6,115.3 | 2,858.6 | 2.14× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,119.0 | 990.5 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 377.0 | 176.2 | 2.14× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,182.5 | 2,422.0 | 2.14× faster |
| less equal | 1,024 elements | 453.4 | 211.9 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 584.4 | 273.0 | 2.14× faster |
| Output reuse: fmin | 512 × 3, float64 | 763.5 | 356.5 | 2.14× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,979.0 | 924.0 | 2.14× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 55,766.7 | 26,033.3 | 2.14× faster |
| minimum | 3 elements | 247.5 | 115.6 | 2.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.7 | 107.7 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 460.5 | 214.8 | 2.14× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,098.9 | 7,507.6 | 2.14× faster |
| square | 3 elements | 252.5 | 117.8 | 2.14× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,191.0 | 2,420.5 | 2.14× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,152.6 | 1,003.5 | 2.15× faster |
| nanmax | 1,024 elements, finite/NaN | 1,838.5 | 857.0 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 205.0 | 2.15× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,612.3 | 750.9 | 2.15× faster |
| Output reuse: fmax | 512 × 3, float64 | 765.5 | 356.5 | 2.15× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 9,500.0 | 2.15× faster |
| ndim | 3 elements | 160.0 | 74.5 | 2.15× faster |
| Output reuse: radians | 8 × 3, float64 | 221.7 | 103.3 | 2.15× faster |
| ndim | 1,024 elements | 159.5 | 74.3 | 2.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,150.1 | 6,120.0 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 694.1 | 323.0 | 2.15× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,168.4 | 1,008.8 | 2.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,160.0 | 6,120.0 | 2.15× faster |
| bitwise and | 1,024 elements | 552.5 | 256.6 | 2.15× faster |
| Output reuse: add | 1,024 elements, packed float64 | 418.2 | 194.3 | 2.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 6,636.4 | 3,081.8 | 2.15× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,913.3 | 886.8 | 2.16× faster |
| bitwise not | 3 elements | 225.6 | 104.5 | 2.16× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,654.5 | 3,081.8 | 2.16× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,902.9 | 4,121.0 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,518.0 | 1,165.2 | 2.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 670.3 | 310.2 | 2.16× faster |
| column stack | 1,024 elements | 1,747.0 | 808.0 | 2.16× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 430.0 | 2.16× faster |
| operator.divmod | 3 elements | 614.5 | 283.8 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,036.3 | 940.2 | 2.17× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| maximum | 3 elements | 245.6 | 113.3 | 2.17× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,978.3 | 912.5 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,484.0 | 1,145.3 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 522.0 | 240.2 | 2.17× faster |
| size | 3 elements | 197.2 | 90.8 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,337.1 | 1,075.0 | 2.17× faster |
| Output reuse: trunc | 512 × 3, float64 | 449.0 | 206.5 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,389.5 | 4,318.0 | 2.17× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,501.5 | 690.0 | 2.18× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,095.8 | 962.5 | 2.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 335.0 | 2.18× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,201.3 | 1,010.0 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 452.7 | 207.6 | 2.18× faster |
| operator.floordiv | 3 elements | 275.1 | 126.2 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 250.8 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,265.0 | 580.0 | 2.18× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 327,775.9 | 150,254.2 | 2.18× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| size | 1,024 elements | 196.5 | 90.0 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 450.7 | 206.3 | 2.18× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 923,262.4 | 422,421.0 | 2.19× faster |
| isfinite | 1,024 elements | 407.3 | 186.2 | 2.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,170.0 | 6,480.0 | 2.19× faster |
| rint | 3 elements | 233.5 | 106.8 | 2.19× faster |
| operator.xor | 1,024 elements | 556.5 | 254.3 | 2.19× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,932.9 | 2,711.2 | 2.19× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,900.0 | 1,325.0 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 277.5 | 126.8 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 740.6 | 338.3 | 2.19× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,035.3 | 928.8 | 2.19× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 257.0 | 117.3 | 2.19× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 772.3 | 352.2 | 2.19× faster |
| signbit | 1,024 elements | 387.5 | 176.8 | 2.19× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,860.0 | 1,760.0 | 2.19× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 214,700.4 | 97,820.2 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,675.4 | 1,218.0 | 2.20× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,904.2 | 1,320.8 | 2.20× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,470,466.2 | 1,123,302.8 | 2.20× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,689.5 | 1,222.8 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,434.0 | 1,106.6 | 2.20× faster |
| negative | 3 elements | 218.4 | 99.3 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place add | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place true divide | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 740.7 | 336.5 | 2.20× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,911.1 | 4,046.3 | 2.20× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,212.5 | 1,912.5 | 2.20× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,694.7 | 1,221.1 | 2.21× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 566.0 | 256.3 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 409.8 | 185.5 | 2.21× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,237.5 | 1,012.5 | 2.21× faster |
| abs | 3 elements | 220.1 | 99.5 | 2.21× faster |
| integer less equal | 1,024 elements, int64 | 459.9 | 208.0 | 2.21× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 671.3 | 303.5 | 2.21× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,677.2 | 2,114.1 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 705.5 | 318.7 | 2.21× faster |
| integer greater equal | 1,024 elements, int64 | 463.4 | 209.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 700.8 | 316.4 | 2.21× faster |
| integer maximum | 3 elements, int64 | 244.0 | 110.2 | 2.22× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 5,876.8 | 2,652.8 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 504.0 | 227.5 | 2.22× faster |
| Output reuse: less | 512 × 3, float64 | 535.8 | 241.8 | 2.22× faster |
| logical not | 3 elements | 231.6 | 104.5 | 2.22× faster |
| Output reuse: subtract | 512 × 3, float64 | 564.2 | 254.5 | 2.22× faster |
| right shift | 1,024 elements | 585.9 | 264.3 | 2.22× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 3,902.5 | 1,760.0 | 2.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 39,542.6 | 17,822.5 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,082.8 | 938.3 | 2.22× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,110.0 | 500.0 | 2.22× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 214,860.4 | 96,780.2 | 2.22× faster |
| Column-major output: square | 99 × 331, float64, transposed | 6,104.8 | 2,747.2 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,412.5 | 1,085.6 | 2.22× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,362.5 | 1,962.5 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,087.1 | 938.3 | 2.22× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,830.0 | 3,969.6 | 2.22× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,933.3 | 2,665.1 | 2.23× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,188.0 | 1,431.8 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 718.8 | 322.7 | 2.23× faster |
| Output reuse: add | 512 × 3, float64 | 567.8 | 254.8 | 2.23× faster |
| rint | 1,024 elements | 426.3 | 191.3 | 2.23× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 15,530.3 | 6,967.8 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,983.6 | 889.8 | 2.23× faster |
| fabs | 3 elements | 248.0 | 111.2 | 2.23× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 47,245.6 | 21,183.5 | 2.23× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,350.0 | 1,950.0 | 2.23× faster |
| unravel index | 3 elements | 534.5 | 239.5 | 2.23× faster |
| Output reuse: equal | 512 × 3, float64 | 532.5 | 238.5 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 740.6 | 331.6 | 2.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 387.5 | 173.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,400.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 709.0 | 317.2 | 2.24× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,672.2 | 747.4 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,147.3 | 959.8 | 2.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 388.3 | 173.5 | 2.24× faster |
| Arguments: fromiter count | 8 Python integers | 537.5 | 240.0 | 2.24× faster |
| ceil | 1,024 elements | 421.8 | 188.3 | 2.24× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 3,942.8 | 1,759.3 | 2.24× faster |
| integer operator.less equal | 1,024 elements, int64 | 463.8 | 206.8 | 2.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 537.0 | 239.3 | 2.24× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 20,643.5 | 9,189.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 216.8 | 96.5 | 2.25× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,109.1 | 3,163.6 | 2.25× faster |
| integer positive | 3 elements, int64 | 226.2 | 100.6 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 685.2 | 304.7 | 2.25× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,894.3 | 2,620.3 | 2.25× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,813.5 | 3,472.0 | 2.25× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 7,047.0 | 3,131.0 | 2.25× faster |
| Output reuse: greater | 512 × 3, float64 | 540.5 | 240.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 624.6 | 277.3 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 362.5 | 160.9 | 2.25× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,794.0 | 3,460.0 | 2.25× faster |
| integer operator.greater equal | 1,024 elements, int64 | 484.6 | 215.1 | 2.25× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,502,186.2 | 1,110,442.8 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 554.7 | 246.1 | 2.25× faster |
| Array method: max | 1,024 elements | 495.0 | 219.6 | 2.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 538.3 | 238.8 | 2.25× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,154.5 | 3,172.7 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 754.3 | 334.4 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 711.3 | 315.2 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.9 | 241.4 | 2.26× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 40,728.6 | 18,040.5 | 2.26× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 573.4 | 253.9 | 2.26× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 2,022.0 | 895.3 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,011.3 | 889.8 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 9,200.0 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 545.3 | 241.0 | 2.26× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,051.3 | 906.3 | 2.26× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 4,021.3 | 1,776.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 4,900.0 | 2.27× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 288,824.8 | 127,425.6 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 662.5 | 292.2 | 2.27× faster |
| Output reuse: clip | 512 × 3, float64 | 1,702.3 | 750.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,450.0 | 2.27× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,639.8 | 1,603.5 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.1 | 241.4 | 2.27× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,430.0 | 1,070.0 | 2.27× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,723.0 | 6,479.5 | 2.27× faster |
| reshape | 1,024 elements | 512.5 | 225.2 | 2.28× faster |
| positive | 3 elements | 219.0 | 96.2 | 2.28× faster |
| trunc | 3 elements | 240.3 | 105.5 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 545.3 | 239.5 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 459.5 | 201.7 | 2.28× faster |
| integer negative | 3 elements, int64 | 229.1 | 100.5 | 2.28× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,675.0 | 6,433.3 | 2.28× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,677.3 | 735.1 | 2.28× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,722.6 | 3,822.3 | 2.28× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,773.8 | 2,529.1 | 2.28× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 371,554.6 | 162,750.6 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.4 | 241.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 690.6 | 302.3 | 2.28× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 350.0 | 2.29× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 350.0 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 725.0 | 317.2 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 566.5 | 247.5 | 2.29× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,019.3 | 2,629.3 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 660.6 | 288.3 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 751.2 | 327.7 | 2.29× faster |
| integer abs | 3 elements, int64 | 220.7 | 96.3 | 2.29× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,133.3 | 1,366.7 | 2.29× faster |
| column stack | 3 elements | 1,157.5 | 504.8 | 2.29× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 6,149.9 | 2,681.8 | 2.29× faster |
| abs | 1,024 elements | 426.9 | 186.1 | 2.29× faster |
| integer not equal | 1,024 elements, int64 | 479.4 | 209.0 | 2.29× faster |
| copysign | 1,024 elements | 739.0 | 322.0 | 2.30× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,950.0 | 849.5 | 2.30× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 244.5 | 106.5 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 672.7 | 293.0 | 2.30× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,518.8 | 5,451.3 | 2.30× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,753.3 | 1,634.2 | 2.30× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 243.5 | 106.0 | 2.30× faster |
| not equal | 1,024 elements | 483.3 | 210.4 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 729.7 | 317.6 | 2.30× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 397.5 | 173.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 716.4 | 311.7 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 731.3 | 318.0 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 500.0 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 550.0 | 239.1 | 2.30× faster |
| integer add | 1,024 elements, int64 | 517.3 | 224.8 | 2.30× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,220.0 | 530.0 | 2.30× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,652.2 | 3,757.0 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 770.3 | 334.4 | 2.30× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,653.9 | 1,585.4 | 2.30× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 292,160.6 | 126,720.4 | 2.31× faster |
| Array method: min | 1,024 elements | 503.4 | 218.3 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.7 | 237.5 | 2.31× faster |
| 2D vector absolute value | pre-existing rows | 216.8 | 94.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,081.6 | 902.3 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 248.8 | 2.31× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 5,897.0 | 2,554.2 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,056.6 | 890.6 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 586.3 | 253.9 | 2.31× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,056.8 | 3,055.0 | 2.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,181.8 | 3,109.1 | 2.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,422.5 | 1,481.5 | 2.31× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,902.5 | 2,121.5 | 2.31× faster |
| Arguments: unravel index order | 8 coordinates, F order | 782.8 | 338.5 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.6 | 252.3 | 2.31× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 849.8 | 367.2 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,450.0 | 2.31× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 270,360.6 | 116,780.2 | 2.32× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,062.8 | 2,618.4 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 401.8 | 173.5 | 2.32× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 292,541.6 | 126,333.4 | 2.32× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,287.5 | 1,850.0 | 2.32× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,831.0 | 6,829.3 | 2.32× faster |
| Array protocol: unpickle | 3 int64 elements | 2,732.2 | 1,178.4 | 2.32× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,597.5 | 689.0 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 639.5 | 275.8 | 2.32× faster |
| floor | 1,024 elements | 426.9 | 184.1 | 2.32× faster |
| diag | 32 elements | 977.8 | 421.5 | 2.32× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,688.7 | 727.8 | 2.32× faster |
| negative | 1,024 elements | 430.7 | 185.5 | 2.32× faster |
| add | 3 elements | 241.6 | 104.1 | 2.32× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 236.2 | 101.8 | 2.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.0 | 450.0 | 2.32× faster |
| Arguments: eye dtype | 8 × 3, int64 | 791.0 | 340.5 | 2.32× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,952.8 | 3,853.8 | 2.32× faster |
| atleast 1d | 3 elements | 218.5 | 94.0 | 2.32× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,780.4 | 3,776.6 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.3 | 331.3 | 2.33× faster |
| absolute | 1,024 elements | 431.6 | 185.6 | 2.33× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,893.0 | 2,533.6 | 2.33× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,997.8 | 2,577.7 | 2.33× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 458,572.4 | 197,057.2 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 638.3 | 274.2 | 2.33× faster |
| left shift | 1,024 elements | 553.7 | 237.7 | 2.33× faster |
| integer operator.negative | 1,024 elements, int64 | 475.0 | 203.9 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.5 | 233.6 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 541.8 | 232.4 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,993.0 | 1,283.2 | 2.33× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 6,057.3 | 2,596.8 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,565.5 | 3,239.3 | 2.34× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,033.3 | 34,266.7 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 538.7 | 230.5 | 2.34× faster |
| atleast 2d | 3 elements | 384.8 | 164.5 | 2.34× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,636.4 | 3,263.6 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,700.0 | 2.34× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,030.0 | 440.0 | 2.34× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 554.3 | 236.7 | 2.34× faster |
| atleast 1d | 1,024 elements | 216.8 | 92.5 | 2.34× faster |
| frombuffer | 1,024 elements | 224.5 | 95.8 | 2.34× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,937.5 | 8,926.5 | 2.35× faster |
| true divide | 3 elements | 237.3 | 101.2 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 546.1 | 232.8 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 583.6 | 248.4 | 2.35× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,000.0 | 34,033.3 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 269.8 | 114.8 | 2.35× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,225.4 | 210,475.9 | 2.35× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,925.0 | 1,666.7 | 2.35× faster |
| Output reuse: concatenate | 8 × 3, float64 | 498.3 | 211.5 | 2.36× faster |
| frombuffer | 3 elements | 226.7 | 96.3 | 2.36× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 278,700.6 | 118,260.2 | 2.36× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 893.3 | 379.0 | 2.36× faster |
| atleast 2d | 1,024 elements | 380.7 | 161.5 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 556.6 | 235.9 | 2.36× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,660.0 | 1,550.0 | 2.36× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,692.8 | 3,680.5 | 2.36× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,866.7 | 33,800.0 | 2.36× faster |
| unravel index | 1,024 elements | 1,827.0 | 773.0 | 2.36× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,941.7 | 1,666.7 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 744.9 | 314.8 | 2.37× faster |
| Output reuse: floor divide | 8 × 3, float64 | 444.3 | 187.7 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 697.3 | 294.5 | 2.37× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,350.0 | 570.0 | 2.37× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,900.5 | 2,069.0 | 2.37× faster |
| absolute | 3 elements | 232.9 | 98.3 | 2.37× faster |
| sqrt | 3 elements | 222.5 | 93.9 | 2.37× faster |
| logical and | 1,024 elements | 787.6 | 332.2 | 2.37× faster |
| 3D vector absolute value | pre-existing rows | 226.9 | 95.7 | 2.37× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 350.0 | 2.37× faster |
| integer operator.negative | 3 elements, int64 | 248.4 | 104.7 | 2.37× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,897.5 | 3,750.8 | 2.37× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,767.8 | 2,009.8 | 2.37× faster |
| copysign | 3 elements | 259.2 | 109.3 | 2.37× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,009.1 | 5,481.8 | 2.37× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,337.5 | 2,670.0 | 2.37× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,791.2 | 3,702.8 | 2.37× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,958.3 | 1,666.7 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.37× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,000.1 | 5,472.7 | 2.38× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,682.5 | 708.2 | 2.38× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 5,922.7 | 2,492.9 | 2.38× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 6,080.6 | 2,558.1 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,900.0 | 5,000.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 710.6 | 298.4 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 616.0 | 258.6 | 2.38× faster |
| sign | 3 elements | 250.1 | 104.8 | 2.39× faster |
| floor | 3 elements | 229.7 | 96.3 | 2.39× faster |
| Output reuse: subtract | 99 × 331, float64, column-major input and output | 8,434.6 | 3,532.5 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 787.5 | 329.7 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| result type | 1,024 elements | 175.8 | 73.5 | 2.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,315.0 | 550.0 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 575.4 | 240.6 | 2.39× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 6,315.0 | 2,640.0 | 2.39× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,749.8 | 3,654.4 | 2.39× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 260.9 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 555.9 | 232.0 | 2.40× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,254.2 | 1,775.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,498.4 | 1,041.4 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 5,855.0 | 2,435.9 | 2.40× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 80,467.0 | 33,466.7 | 2.40× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,246.0 | 1,349.8 | 2.40× faster |
| Arguments: diag offset | 512 × 3, float64 | 770.0 | 320.0 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 562.1 | 233.6 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 596.1 | 247.7 | 2.41× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,045.0 | 434.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,900.0 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 495.9 | 205.7 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 589.1 | 244.1 | 2.41× faster |
| Arguments: interp boundaries | 8 elements | 980.3 | 406.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,465.0 | 1,020.0 | 2.42× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,657.9 | 686.0 | 2.42× faster |
| integer operator.add | 1,024 elements, int64 | 529.9 | 219.3 | 2.42× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 13,036.4 | 5,390.9 | 2.42× faster |
| fmin | 3 elements | 266.7 | 110.2 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 440.0 | 2.42× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,957.8 | 808.8 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 569.5 | 235.2 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 634.0 | 261.7 | 2.42× faster |
| logical xor | 3 elements | 261.7 | 107.9 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 699.2 | 288.3 | 2.43× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,643.3 | 677.3 | 2.43× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,693.8 | 697.9 | 2.43× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 13,090.9 | 5,390.9 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,190.6 | 902.0 | 2.43× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 327,180.6 | 134,640.2 | 2.43× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,965.4 | 43,979.0 | 2.43× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 6,241.7 | 2,564.7 | 2.43× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,601.0 | 657.7 | 2.43× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,634.0 | 671.1 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,497.7 | 1,025.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 656.7 | 269.5 | 2.44× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 75,466.7 | 30,966.7 | 2.44× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,689.3 | 2,744.8 | 2.44× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,701.0 | 697.9 | 2.44× faster |
| Output reuse: signbit | 512 × 3, float64 | 351.0 | 144.0 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.0 | 221.9 | 2.44× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,689.7 | 692.8 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.8 | 901.2 | 2.44× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,837.5 | 3,617.6 | 2.44× faster |
| arange | 3 elements | 301.9 | 123.5 | 2.44× faster |
| floor divide | 3 elements | 250.5 | 102.5 | 2.44× faster |
| fmax | 3 elements | 266.5 | 109.0 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 222.7 | 2.45× faster |
| searchsorted | 1,024 elements | 9,197.8 | 3,760.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,231.3 | 912.1 | 2.45× faster |
| logical or | 3 elements | 249.4 | 101.9 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 426.6 | 174.2 | 2.45× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,897.6 | 3,633.3 | 2.45× faster |
| integer greater equal | 3 elements, int64 | 250.5 | 102.2 | 2.45× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,296.3 | 2,569.9 | 2.45× faster |
| diag | 3 elements | 767.3 | 312.7 | 2.45× faster |
| operator.divmod | 1,024 elements | 1,960.8 | 799.1 | 2.45× faster |
| Arguments: diag offset | 8 × 3, float64 | 719.0 | 293.0 | 2.45× faster |
| integer operator.invert | 3 elements, int64 | 237.1 | 96.6 | 2.45× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 543.0 | 221.3 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,437.8 | 5,882.0 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.3 | 235.2 | 2.46× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,400.0 | 7,900.0 | 2.46× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 8,550.2 | 3,480.9 | 2.46× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,287.0 | 1,338.0 | 2.46× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,760.7 | 3,565.5 | 2.46× faster |
| divide | 3 elements | 237.2 | 96.4 | 2.46× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,149.5 | 2,500.0 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 697.7 | 283.6 | 2.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 591.8 | 240.5 | 2.46× faster |
| operator.left shift | 1,024 elements | 587.7 | 238.8 | 2.46× faster |
| logical or | 1,024 elements | 789.9 | 320.6 | 2.46× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,926.3 | 780.7 | 2.47× faster |
| integer pow | 3 elements, int64 | 243.3 | 98.5 | 2.47× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,637.1 | 662.9 | 2.47× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 8,516.9 | 3,446.4 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,271.5 | 919.1 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.5 | 220.3 | 2.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,161.3 | 1,278.1 | 2.47× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,573.8 | 2,657.7 | 2.47× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,978.5 | 4,437.0 | 2.47× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,645.4 | 664.9 | 2.47× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,859.8 | 3,580.1 | 2.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,499.6 | 1,414.1 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,000.0 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 657.4 | 265.6 | 2.48× faster |
| integer less | 3 elements, int64 | 243.3 | 98.3 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 622.7 | 251.6 | 2.48× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 22,727.5 | 9,182.0 | 2.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,535.0 | 620.0 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 651.2 | 262.9 | 2.48× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,550.8 | 1,433.5 | 2.48× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,944.3 | 4,412.5 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 642.6 | 259.0 | 2.48× faster |
| copy | 1,024 elements | 482.0 | 194.3 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 643.7 | 259.4 | 2.48× faster |
| bincount | 3 elements | 265.0 | 106.7 | 2.48× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,158.3 | 1,675.0 | 2.48× faster |
| ceil | 3 elements | 220.3 | 88.7 | 2.48× faster |
| integer power | 3 elements, int64 | 244.9 | 98.6 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 251.6 | 2.48× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 96,066.7 | 38,633.3 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,240.6 | 900.8 | 2.49× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 6,424.5 | 2,582.6 | 2.49× faster |
| around.decimals | 3 elements | 1,594.5 | 640.7 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.0 | 238.3 | 2.49× faster |
| where(condition): 2d | 512 × 2 | 4,095.0 | 1,645.0 | 2.49× faster |
| around.decimals | 1,024 elements | 2,195.8 | 882.0 | 2.49× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 8,442.8 | 3,388.4 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 247.4 | 99.2 | 2.49× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,110.0 | 445.0 | 2.49× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 98,567.0 | 39,500.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,363.3 | 946.5 | 2.50× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,128.6 | 852.4 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 650.0 | 260.2 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,820.5 | 1,927.3 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 264.8 | 2.50× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,212.5 | 1,683.4 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 717.6 | 286.7 | 2.50× faster |
| Column-major output: less | 99 × 331, float64, transposed | 6,451.3 | 2,577.1 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.1 | 955.5 | 2.51× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,567.2 | 2,619.3 | 2.51× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 879.8 | 350.8 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 425.4 | 169.5 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,152.0 | 1,254.7 | 2.51× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,862.5 | 1,537.5 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 734.4 | 292.2 | 2.51× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 497.8 | 198.0 | 2.51× faster |
| 3D vector negation | pre-existing rows | 235.1 | 93.5 | 2.52× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 96,200.3 | 38,233.3 | 2.52× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,837.5 | 3,512.3 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 630.1 | 250.4 | 2.52× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,855.2 | 3,515.8 | 2.52× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,895.8 | 1,545.8 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 222.3 | 2.52× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 622.3 | 246.9 | 2.52× faster |
| subtract | 3 elements | 243.1 | 96.4 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,546.5 | 1,009.4 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 221.1 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,411.7 | 955.9 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| Arguments: sort axis | 8 × 3, float64 | 838.5 | 332.0 | 2.53× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,883.3 | 1,537.5 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 554.7 | 219.5 | 2.53× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,503.1 | 3,362.8 | 2.53× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 96,100.3 | 38,000.3 | 2.53× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,369.9 | 2,518.6 | 2.53× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 14,502.5 | 5,734.0 | 2.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,960.0 | 1,170.0 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 247.0 | 97.6 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 630.9 | 249.2 | 2.53× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,556.3 | 2,588.5 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,500.0 | 2.53× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 8,508.9 | 3,357.8 | 2.53× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,744.6 | 3,450.5 | 2.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.2 | 270.3 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 4,300.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,287.9 | 902.4 | 2.54× faster |
| integer abs | 1,024 elements, int64 | 489.5 | 193.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 426.3 | 168.0 | 2.54× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,385.0 | 940.0 | 2.54× faster |
| operator.floordiv | 1,024 elements | 1,333.0 | 525.2 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: divide | 99 × 331, float64, column-major input and output | 8,337.9 | 3,284.3 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,440.6 | 961.3 | 2.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 98,267.0 | 38,700.3 | 2.54× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,598.4 | 2,597.6 | 2.54× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 664.8 | 261.7 | 2.54× faster |
| divmod | 1,024 elements | 5,539.7 | 2,179.0 | 2.54× faster |
| arange: integer step float dtype | 10,000 elements | 3,888.5 | 1,529.5 | 2.54× faster |
| result type | 3 elements | 175.4 | 69.0 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 405.5 | 159.4 | 2.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 97,033.7 | 38,100.0 | 2.55× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,450.0 | 2,925.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,080.5 | 1,993.3 | 2.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,606.8 | 1,022.5 | 2.55× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,300.0 | 7,566.7 | 2.55× faster |
| integer equal | 3 elements, int64 | 245.9 | 96.4 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 972.7 | 381.2 | 2.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 761.3 | 298.3 | 2.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,700.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 730.1 | 285.9 | 2.55× faster |
| multiply | 3 elements | 243.9 | 95.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: interp boundaries | 512 elements | 2,020.0 | 790.0 | 2.56× faster |
| integer multiply | 3 elements, int64 | 239.9 | 93.8 | 2.56× faster |
| remainder | 3 elements | 249.5 | 97.6 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 446.9 | 174.6 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,250.0 | 2.56× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,519.4 | 3,327.6 | 2.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,292.3 | 2,456.3 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 594.5 | 232.0 | 2.56× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,643.4 | 3,371.3 | 2.56× faster |
| round.decimals | 3 elements | 1,626.5 | 634.2 | 2.56× faster |
| greater equal | 3 elements | 255.6 | 99.7 | 2.56× faster |
| integer absolute | 1,024 elements, int64 | 515.2 | 200.8 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 503.0 | 195.8 | 2.57× faster |
| integer floor divide | 1,024 elements, int64 | 1,286.2 | 500.7 | 2.57× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 93,600.3 | 36,433.3 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 724.6 | 282.0 | 2.57× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,169.3 | 844.3 | 2.57× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,719.0 | 669.0 | 2.57× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,991.7 | 775.0 | 2.57× faster |
| Output reuse: sqrt | 8 × 3, float64 | 201.8 | 78.5 | 2.57× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,861.4 | 3,447.9 | 2.57× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 110,698.1 | 43,067.8 | 2.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 762.8 | 296.8 | 2.57× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,627.9 | 2,578.6 | 2.57× faster |
| bool | scalar 1,024 | 181.2 | 70.5 | 2.57× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,859.6 | 1,112.3 | 2.57× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,855.5 | 1,888.5 | 2.57× faster |
| in-place true divide | 3 elements | 900.0 | 350.0 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,975.5 | 768.2 | 2.57× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,200.0 | 3,966.7 | 2.57× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 65,614.6 | 25,516.5 | 2.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 625.0 | 243.0 | 2.57× faster |
| operator.right shift | 1,024 elements | 659.1 | 256.1 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 410.2 | 159.4 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 651.6 | 253.1 | 2.57× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,859.6 | 1,110.5 | 2.58× faster |
| full | 1,024 elements | 737.5 | 286.2 | 2.58× faster |
| Output reuse: square | 8 × 3, float64 | 207.5 | 80.5 | 2.58× faster |
| integer greater | 3 elements, int64 | 260.2 | 100.9 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,396.5 | 928.5 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 397.5 | 154.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,826.2 | 47,574.8 | 2.58× faster |
| integer less equal | 3 elements, int64 | 247.0 | 95.6 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 574.2 | 222.3 | 2.58× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 8,855.2 | 3,427.4 | 2.58× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,219.2 | 76,677.1 | 2.59× faster |
| eye | 2 × 2 | 744.0 | 287.8 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.6 | 242.2 | 2.59× faster |
| less | 3 elements | 265.0 | 102.4 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,887.9 | 729.3 | 2.59× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,497.8 | 2,509.8 | 2.59× faster |
| round.decimals | 1,024 elements | 2,292.7 | 885.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,350.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,310.2 | 890.6 | 2.59× faster |
| invert | 1,024 elements | 488.8 | 188.4 | 2.59× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 93,233.7 | 35,933.7 | 2.59× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 6,667.6 | 2,568.8 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 648.0 | 249.6 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.2 | 224.6 | 2.60× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,894.5 | 3,039.8 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 669.9 | 257.8 | 2.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 72,566.7 | 27,900.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.8 | 211.7 | 2.60× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,594.0 | 1,381.0 | 2.60× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 399.5 | 153.5 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,300.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 662.5 | 254.3 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 3,800.0 | 2.61× faster |
| 3D vector unary plus | pre-existing rows | 246.6 | 94.6 | 2.61× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,980.9 | 3,444.1 | 2.61× faster |
| 2D vector unary plus | pre-existing rows | 244.2 | 93.6 | 2.61× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 9,404.5 | 3,604.5 | 2.61× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,494.5 | 5,936.8 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,366.4 | 906.3 | 2.61× faster |
| integer divmod | 1,024 elements, int64 | 2,013.2 | 770.7 | 2.61× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 918,762.2 | 351,641.0 | 2.61× faster |
| not equal | 3 elements | 250.3 | 95.8 | 2.61× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,790.0 | 2,980.0 | 2.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 390.0 | 2.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 213.2 | 81.5 | 2.62× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,758.3 | 2,582.4 | 2.62× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 519.5 | 198.5 | 2.62× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 6,275.1 | 2,397.3 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 938.7 | 358.6 | 2.62× faster |
| integer positive | 1,024 elements, int64 | 509.4 | 194.6 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 663.7 | 253.5 | 2.62× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 99,289.4 | 37,892.3 | 2.62× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,735.0 | 1,807.0 | 2.62× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 6,697.5 | 2,555.6 | 2.62× faster |
| bitwise or | 3 elements | 240.0 | 91.6 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,950.4 | 39,243.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 6,557.9 | 2,497.7 | 2.63× faster |
| nanmin | 1,024 elements, finite/NaN | 1,911.0 | 727.8 | 2.63× faster |
| bool | scalar 3 | 184.5 | 70.2 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 648.4 | 246.9 | 2.63× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,868.0 | 711.0 | 2.63× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 192,646.9 | 73,288.1 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,450.0 | 2.63× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,121,764.2 | 806,941.6 | 2.63× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,888.0 | 718.0 | 2.63× faster |
| Output reuse: sign | 8 × 3, float64 | 217.0 | 82.5 | 2.63× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 6,338.1 | 2,409.4 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,372.7 | 901.6 | 2.63× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,735.4 | 2,557.2 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,380.9 | 903.9 | 2.63× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 8,813.4 | 3,345.0 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,516.8 | 955.1 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.0 | 212.1 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,768.4 | 1,049.1 | 2.64× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,180,650.4 | 1,584,064.0 | 2.64× faster |
| equal | 3 elements | 252.8 | 95.8 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 647.7 | 245.3 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.6 | 240.6 | 2.64× faster |
| shape | 1,024 elements | 182.3 | 69.0 | 2.64× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,194.5 | 1,209.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 2,800.0 | 2.64× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 8,298.5 | 3,139.0 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.7 | 240.6 | 2.65× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,915.0 | 723.3 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.6 | 210.9 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,000.0 | 2.65× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,927.1 | 13,557.0 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 697.0 | 263.0 | 2.65× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,135.3 | 2,690.8 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 210.9 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,383.6 | 898.8 | 2.65× faster |
| Array method: prod | 3 elements | 446.5 | 168.3 | 2.65× faster |
| 2D vector negation | pre-existing rows | 251.1 | 94.6 | 2.65× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 295,780.6 | 111,380.4 | 2.66× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,478.1 | 2,439.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 591.4 | 222.7 | 2.66× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,036.9 | 39,163.0 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 4,400.0 | 2.66× faster |
| arange: descending float | 10,000 elements | 3,971.3 | 1,493.3 | 2.66× faster |
| floor divide | 1,024 elements | 4,951.2 | 1,861.7 | 2.66× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 6,701.3 | 2,519.5 | 2.66× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,200.0 | 3,833.7 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 644.9 | 242.2 | 2.66× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,289.0 | 1,609.8 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 4,500.0 | 2.67× faster |
| in-place subtract | 3 elements | 800.0 | 300.0 | 2.67× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,793.0 | 1,047.4 | 2.67× faster |
| integer operator.absolute | 1,024 elements, int64 | 519.5 | 194.8 | 2.67× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,862.1 | 3,322.9 | 2.67× faster |
| integer not equal | 3 elements, int64 | 258.2 | 96.8 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,779.7 | 666.8 | 2.67× faster |
| eye | 32 × 32 | 1,024.5 | 383.5 | 2.67× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 188,568.7 | 70,516.6 | 2.67× faster |
| bitwise and | 3 elements | 244.8 | 91.5 | 2.68× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 11,402.4 | 4,260.3 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.6 | 1,007.8 | 2.68× faster |
| integer add | 3 elements, int64 | 252.9 | 94.4 | 2.68× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 124,113.7 | 46,310.6 | 2.68× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 6,547.2 | 2,439.1 | 2.68× faster |
| Array method: max | 3 elements | 352.3 | 131.2 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,582.8 | 960.9 | 2.69× faster |
| arange: fractional step | 10,000 elements | 3,999.0 | 1,487.8 | 2.69× faster |
| bitwise xor | 3 elements | 246.0 | 91.5 | 2.69× faster |
| reshape | 3 elements | 536.5 | 199.5 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.0 | 247.7 | 2.69× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,540.9 | 35,890.8 | 2.69× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,038.3 | 1,500.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| mod | 3 elements | 249.7 | 92.7 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 3,600.0 | 2.69× faster |
| Arguments: array dtype | 512 × 3, int64 | 86,370.2 | 32,040.1 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| bitwise invert | 1,024 elements | 529.8 | 196.5 | 2.70× faster |
| Array method: all | 1,024 elements | 811.9 | 301.0 | 2.70× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 430.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,475.0 | 917.2 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 603.1 | 223.4 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.2 | 244.5 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 999.9 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 702.7 | 260.2 | 2.70× faster |
| greater | 3 elements | 266.2 | 98.5 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.3 | 254.7 | 2.70× faster |
| Output reuse: rint | 8 × 3, float64 | 201.7 | 74.5 | 2.71× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,952.6 | 721.1 | 2.71× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 219,300.6 | 80,980.2 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 653.9 | 241.4 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.3 | 244.1 | 2.71× faster |
| transpose | 16 × 64 | 318.5 | 117.5 | 2.71× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 320,940.6 | 118,400.2 | 2.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,980.0 | 730.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 3D vector addition | pre-existing rows | 266.4 | 98.1 | 2.72× faster |
| transpose | 1 × 3 | 319.7 | 117.8 | 2.72× faster |
| left shift | 3 elements | 247.0 | 90.9 | 2.72× faster |
| less equal | 3 elements | 255.3 | 93.9 | 2.72× faster |
| diagonal | 32 × 32 | 510.3 | 187.5 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 287.3 | 105.5 | 2.72× faster |
| diagonal | 1 × 3 | 509.3 | 187.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 378.0 | 138.6 | 2.73× faster |
| Array protocol: pickle | 3 int64 elements | 4,382.9 | 1,605.6 | 2.73× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 6,706.5 | 2,456.6 | 2.73× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 189,040.2 | 69,222.8 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 663.7 | 243.0 | 2.73× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 200,134.9 | 73,250.3 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.5 | 285.5 | 2.73× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,566.7 | 2,033.3 | 2.74× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.0 | 420.0 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 696.9 | 254.3 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,404.3 | 877.0 | 2.74× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,209.3 | 5,545.5 | 2.74× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,960,904.8 | 714,861.8 | 2.74× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 484.3 | 176.5 | 2.74× faster |
| right shift | 3 elements | 242.6 | 88.4 | 2.74× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,349.1 | 4,133.0 | 2.75× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 400.0 | 2.75× faster |
| nonzero | 3 elements | 411.3 | 149.5 | 2.75× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,505.4 | 2,364.3 | 2.75× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 6,664.6 | 2,420.3 | 2.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 291,340.6 | 105,740.2 | 2.76× faster |
| 3D vector component-wise division | pre-existing rows | 263.2 | 95.5 | 2.76× faster |
| Output reuse: negative | 8 × 3, float64 | 220.7 | 80.0 | 2.76× faster |
| Array method: min | 3 elements | 359.2 | 130.1 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 7,220.0 | 2,615.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,200.0 | 2.76× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,366.0 | 856.3 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,432.8 | 880.1 | 2.76× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,755.8 | 3,166.3 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,411.3 | 871.9 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,620.8 | 6,005.0 | 2.77× faster |
| arange: integer step | 10,000 elements | 3,570.0 | 1,289.0 | 2.77× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,526.6 | 11,022.0 | 2.77× faster |
| full like | 1,024 elements | 873.3 | 315.2 | 2.77× faster |
| integer operator.greater equal | 3 elements, int64 | 270.5 | 97.6 | 2.77× faster |
| Output reuse: floor | 8 × 3, float64 | 210.7 | 76.0 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.2 | 228.1 | 2.78× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,093.0 | 754.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,700.0 | 2.78× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.4 | 225.0 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,950.8 | 701.8 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 227.3 | 2.78× faster |
| Output reuse: positive | 8 × 3, float64 | 222.5 | 80.0 | 2.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,225.0 | 440.0 | 2.78× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,666.7 | 5,266.7 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: abs | 8 × 3, float64 | 221.5 | 79.5 | 2.79× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,510.7 | 68,340.3 | 2.79× faster |
| bitwise not | 1,024 elements | 519.3 | 186.1 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,230.0 | 440.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,454.7 | 877.7 | 2.80× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.invert | 1,024 elements, int64 | 505.0 | 180.3 | 2.80× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,122.8 | 757.9 | 2.80× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,343.3 | 836.5 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 668.8 | 238.7 | 2.80× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 14,666.7 | 5,233.3 | 2.80× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 214,940.6 | 76,600.2 | 2.81× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 744.5 | 265.2 | 2.81× faster |
| outer | 1,024 elements | 6,794.5 | 2,419.3 | 2.81× faster |
| vstack | 1,024 elements | 1,677.3 | 597.0 | 2.81× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,339.0 | 1,544.3 | 2.81× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,062.5 | 1,445.8 | 2.81× faster |
| 2D vector addition | pre-existing rows | 273.5 | 97.3 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.5 | 236.3 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 751.0 | 267.0 | 2.81× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,026,225.0 | 720,261.8 | 2.81× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,101.8 | 1,456.8 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 261.8 | 93.0 | 2.82× faster |
| integer subtract | 3 elements, int64 | 249.7 | 88.6 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 684.8 | 243.0 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.2 | 236.7 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.4 | 236.3 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 265,941.3 | 94,120.9 | 2.83× faster |
| Output reuse: invert | 8 × 3, int64 | 219.8 | 77.8 | 2.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.7 | 73.5 | 2.83× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,312.5 | 1,525.0 | 2.83× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,124.6 | 750.9 | 2.83× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 767,141.8 | 271,040.6 | 2.83× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,234.0 | 2,908.0 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 265.5 | 93.7 | 2.83× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,108.3 | 1,450.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 6,000.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 3,600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,600.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 264.8 | 93.4 | 2.83× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 21,366.7 | 7,533.3 | 2.84× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 11,331.3 | 3,994.8 | 2.84× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 261,706.7 | 92,261.1 | 2.84× faster |
| Output reuse: invert | 512 × 3, int64 | 551.8 | 194.5 | 2.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.7 | 93.7 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,050.0 | 4,600.0 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| Output reuse: isnan | 8 × 3, float64 | 211.5 | 74.5 | 2.84× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,307.5 | 812.7 | 2.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.3 | 94.1 | 2.84× faster |
| count nonzero | 3 elements | 226.5 | 79.8 | 2.84× faster |
| Output reuse: sum | 512 × 3, float64 | 4,675.8 | 1,646.3 | 2.84× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,189.8 | 1,123.0 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,561.3 | 901.6 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.8 | 219.5 | 2.84× faster |
| Array method: any | 3 elements | 740.2 | 260.5 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 751.5 | 264.3 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,950.0 | 4,200.0 | 2.85× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,893.0 | 665.0 | 2.85× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,560.8 | 1,601.0 | 2.85× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,283.4 | 3,959.3 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,798.4 | 980.1 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| integer operator.greater | 3 elements, int64 | 266.8 | 93.3 | 2.86× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 324,280.6 | 113,360.4 | 2.86× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,816.7 | 2,033.3 | 2.86× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 981,722.4 | 343,180.8 | 2.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 212.5 | 74.2 | 2.86× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,313.3 | 807.5 | 2.86× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,453.8 | 856.0 | 2.87× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,545.5 | 1,236.4 | 2.87× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,759.8 | 1,310.5 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 423.8 | 147.7 | 2.87× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 702.0 | 244.5 | 2.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 206.8 | 72.0 | 2.87× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,184.6 | 25,482.6 | 2.87× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,172.0 | 1,104.2 | 2.87× faster |
| integer operator.less equal | 3 elements, int64 | 279.7 | 97.4 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,050.0 | 2.88× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,268.0 | 1,483.8 | 2.88× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,911.0 | 664.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,187.9 | 760.2 | 2.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,073.5 | 2,457.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,487.7 | 863.2 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,594.1 | 900.0 | 2.88× faster |
| flip | 3 elements | 344.5 | 119.5 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,390.0 | 1,522.8 | 2.88× faster |
| arange | 1,024 elements | 638.0 | 221.3 | 2.88× faster |
| ones | 1,024 elements | 840.2 | 291.2 | 2.89× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,192.3 | 1,105.5 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 390.0 | 135.0 | 2.89× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,905.3 | 1,005.3 | 2.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 698.1 | 241.4 | 2.89× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,110.5 | 729.8 | 2.89× faster |
| Output reuse: isfinite | 8 × 3, float64 | 212.8 | 73.5 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 692.2 | 239.1 | 2.90× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,907.0 | 1,003.5 | 2.90× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,059.8 | 711.0 | 2.90× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,407.5 | 5,663.0 | 2.90× faster |
| fmin.different | 3 elements | 247.0 | 85.3 | 2.90× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,111.0 | 1,764.0 | 2.90× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,800.0 | 12,700.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,286.0 | 788.0 | 2.90× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,083.0 | 1,751.5 | 2.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 186,310.2 | 64,168.3 | 2.90× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,129.0 | 1,422.0 | 2.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 190,665.4 | 65,615.6 | 2.91× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,915.4 | 1,003.1 | 2.91× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,302.4 | 1,824.3 | 2.91× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,101.8 | 722.8 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| Arguments: bincount weights | 512 elements | 960.0 | 330.0 | 2.91× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 32,245.6 | 11,072.5 | 2.91× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,133.3 | 1,417.3 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 17,497.0 | 5,997.0 | 2.92× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,585.3 | 885.7 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 743.8 | 254.7 | 2.92× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,800.0 | 12,600.0 | 2.92× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 193,620.4 | 66,266.8 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,150.0 | 4,500.0 | 2.92× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,033.3 | 3,433.3 | 2.92× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,033.3 | 3,433.3 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 400.0 | 2.93× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,907.8 | 651.8 | 2.93× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,133.7 | 3,800.0 | 2.93× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,357.5 | 1,828.0 | 2.93× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,489.5 | 849.1 | 2.93× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,842.1 | 968.4 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,300.0 | 2.93× faster |
| flip | 1,024 elements | 349.3 | 119.0 | 2.93× faster |
| Output reuse: copysign | 512 × 3, float64 | 983.3 | 335.0 | 2.94× faster |
| logical and: int64 / float scalar | 576 elements | 1,115.8 | 380.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,166.7 | 3,800.0 | 2.94× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,908.5 | 1,329.0 | 2.94× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 850.0 | 2.94× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,391.5 | 1,833.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,645.3 | 899.2 | 2.94× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,829.8 | 961.4 | 2.94× faster |
| logical and: int64 / float scalar first | 576 elements | 1,104.3 | 374.7 | 2.95× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,166.7 | 6,833.3 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,100.0 | 2.95× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 430.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,494.8 | 843.9 | 2.96× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,671.8 | 1,580.0 | 2.96× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,712.5 | 579.2 | 2.96× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 4,362.5 | 1,475.0 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,813.3 | 951.2 | 2.96× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,002.8 | 6,419.9 | 2.96× faster |
| Output reuse: trunc | 8 × 3, float64 | 206.5 | 69.8 | 2.96× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 19,193.1 | 6,482.1 | 2.96× faster |
| interp.periodic | 1,024 elements | 24,944.5 | 8,422.0 | 2.96× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,462.5 | 493.8 | 2.96× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,494.0 | 4,892.8 | 2.96× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,429.8 | 1,157.0 | 2.96× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,138.3 | 721.2 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 4,300.0 | 2.97× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 193,010.2 | 65,072.3 | 2.97× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,720.8 | 579.2 | 2.97× faster |
| arange: float dtype | 576 elements | 509.0 | 171.2 | 2.97× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,496.0 | 4,876.3 | 2.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,345.1 | 12,897.0 | 2.97× faster |
| squeeze | 1 × 3 | 239.5 | 80.5 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.5 | 2,300.0 | 2.98× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,568,031.2 | 1,533,563.8 | 2.98× faster |
| Arguments: interp period | 512 elements | 9,745.0 | 3,270.0 | 2.98× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,642.1 | 886.0 | 2.98× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,288,425.8 | 766,861.8 | 2.98× faster |
| operator.left shift | 3 elements | 281.2 | 94.2 | 2.99× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,150.0 | 385.0 | 2.99× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 213,980.6 | 71,620.2 | 2.99× faster |
| 2D vector subtraction | pre-existing rows | 280.5 | 93.9 | 2.99× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,928.8 | 15,703.0 | 2.99× faster |
| sort | 3 elements, non-monotonic | 577.5 | 193.0 | 2.99× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,303.1 | 435.4 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,698.8 | 566.2 | 3.00× faster |
| copy | 3 elements | 309.8 | 103.3 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 699.9 | 3.00× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,897.5 | 632.3 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,859.0 | 618.8 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,904.7 | 633.6 | 3.01× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,167.3 | 1,052.5 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,215.2 | 735.9 | 3.01× faster |
| integer operator.subtract | 3 elements, int64 | 266.8 | 88.6 | 3.01× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 405.0 | 134.5 | 3.01× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 18,928.5 | 6,278.5 | 3.01× faster |
| 3D vector subtraction | pre-existing rows | 283.7 | 94.0 | 3.02× faster |
| intp | scalar 3 | 211.2 | 70.0 | 3.02× faster |
| fliplr | 1,024 elements | 282.2 | 93.5 | 3.02× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,187.7 | 1,055.0 | 3.02× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 388.0 | 128.3 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,500.0 | 3.03× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 113,306.5 | 37,392.1 | 3.03× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 112,975.7 | 37,214.3 | 3.04× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 26,087.6 | 8,587.5 | 3.04× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 218,060.4 | 71,740.2 | 3.04× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 26,075.0 | 8,575.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,650.5 | 3,500.0 | 3.04× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,008.4 | 1,316.7 | 3.04× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.9 | 87.3 | 3.04× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,656.6 | 34,036.5 | 3.05× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 3,545.5 | 1,163.6 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| fliplr | 3 elements | 286.5 | 94.0 | 3.05× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,137.5 | 2,669.5 | 3.05× faster |
| normalize | 1,024 elements | 1,968.6 | 645.5 | 3.05× faster |
| frombuffer.offset | 1,024 elements | 429.3 | 140.7 | 3.05× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 26,000.1 | 8,525.1 | 3.05× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,029.2 | 1,320.8 | 3.05× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,288.5 | 1,076.8 | 3.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,026.2 | 990.8 | 3.05× faster |
| int64 | scalar 1,024 | 215.5 | 70.5 | 3.06× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 380.7 | 124.5 | 3.06× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,129.9 | 369.1 | 3.06× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,554.4 | 833.3 | 3.07× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 563.3 | 183.6 | 3.07× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 26,112.6 | 8,500.0 | 3.07× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,206.4 | 6,251.6 | 3.07× faster |
| integer operator.multiply | 3 elements, int64 | 265.2 | 86.3 | 3.07× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 207,220.4 | 67,400.2 | 3.07× faster |
| frombuffer.offset | 3 elements | 432.3 | 140.5 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 206,560.6 | 67,020.2 | 3.08× faster |
| operator.right shift | 3 elements | 266.6 | 86.5 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,500.0 | 1,783.3 | 3.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 649.2 | 210.2 | 3.09× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,167.5 | 2,319.5 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,513.3 | 813.3 | 3.09× faster |
| operator.xor | 3 elements | 281.9 | 91.1 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| int64 | scalar 3 | 216.0 | 69.8 | 3.10× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,602.3 | 34,076.0 | 3.10× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,501.8 | 3,711.1 | 3.10× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,658,463.4 | 534,881.0 | 3.10× faster |
| trace | 32 × 32 | 766.0 | 247.0 | 3.10× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,236.6 | 3,943.8 | 3.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.4 | 657.8 | 3.10× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,056.8 | 662.7 | 3.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,388.0 | 447.3 | 3.10× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,251.5 | 1,369.7 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,866.4 | 600.8 | 3.11× faster |
| Arguments: bincount minlength | 512 elements | 870.0 | 280.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 899.9 | 3.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,421.5 | 456.7 | 3.11× faster |
| Arguments: take clip | 512 × 3, float64 | 1,930.0 | 620.0 | 3.11× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,500.0 | 1,766.7 | 3.11× faster |
| integer operator.add | 3 elements, int64 | 268.5 | 86.2 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,166.3 | 374.5 | 3.11× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 212,500.6 | 68,140.2 | 3.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.2 | 86.9 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,955.1 | 946.9 | 3.12× faster |
| trace | 1 × 3 | 752.3 | 241.0 | 3.12× faster |
| Array protocol: iter | 3 int64 elements | 449.5 | 144.0 | 3.12× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,478.7 | 473.3 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Arguments: full dtype | 8 × 3, int64 | 640.7 | 205.0 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,411.6 | 451.5 | 3.13× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,981.5 | 633.7 | 3.13× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,331.3 | 1,703.3 | 3.13× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,932.8 | 616.0 | 3.14× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,111.5 | 991.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,400.0 | 3.15× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 21,633.7 | 6,866.7 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.5 | 2,300.0 | 3.15× faster |
| count nonzero | 1,024 elements | 506.8 | 160.5 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,873.4 | 909.4 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,832.4 | 579.3 | 3.16× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,099,765.2 | 663,801.6 | 3.16× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,261.8 | 1,031.0 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,215.0 | 700.0 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 730.0 | 3.16× faster |
| broadcast arrays | 1,024 elements | 930.8 | 294.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,891.8 | 596.9 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,862.5 | 2,161.0 | 3.18× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 211,660.6 | 66,600.2 | 3.18× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,955.5 | 2,188.0 | 3.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.4 | 220.3 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,950.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,950.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,950.0 | 3.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 720.0 | 3.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.8 | 220.3 | 3.18× faster |
| integer operator.power | 1,024 elements, int64 | 1,630.5 | 512.3 | 3.18× faster |
| Output reuse: hypot | 8 × 3, float64 | 423.5 | 133.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,350.0 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,294.5 | 720.3 | 3.19× faster |
| Output reuse: fabs | 8 × 3, float64 | 234.3 | 73.5 | 3.19× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,212.3 | 1,006.8 | 3.19× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,718.5 | 2,102.5 | 3.20× faster |
| intp | scalar 1,024 | 235.0 | 73.5 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,150.0 | 5,050.0 | 3.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,461.5 | 1,081.8 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,250.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.5 | 1,000.0 | 3.20× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 30,271.1 | 9,457.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 552.7 | 172.7 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,811.3 | 877.0 | 3.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 348.8 | 108.7 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,800.0 | 3.21× faster |
| integer pow | 1,024 elements, int64 | 1,535.6 | 478.6 | 3.21× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,984.2 | 618.3 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 350.0 | 109.0 | 3.21× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 113,326.0 | 35,292.1 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,266.4 | 704.7 | 3.22× faster |
| array equiv | 1,024 elements | 1,419.3 | 441.3 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,150.0 | 3.22× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,224.1 | 21,198.5 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,805.1 | 871.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 113,778.0 | 35,231.8 | 3.23× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,578.3 | 797.7 | 3.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,056.3 | 635.9 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,134.0 | 350.5 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,237.1 | 690.6 | 3.24× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,572.0 | 485.0 | 3.24× faster |
| logical xor | 1,024 elements | 891.2 | 274.8 | 3.24× faster |
| fromiter | 1,024 elements | 13,591.5 | 4,188.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,875.4 | 885.5 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,754.0 | 5,462.6 | 3.25× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 132,020.2 | 40,620.2 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,884.4 | 579.7 | 3.25× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,811.0 | 4,547.0 | 3.26× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,919.5 | 589.0 | 3.26× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 257,312.2 | 78,944.8 | 3.26× faster |
| array equal | 1,024 elements | 1,199.5 | 367.7 | 3.26× faster |
| Output reuse: add | 8 × 3, float64 | 339.2 | 104.0 | 3.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,146.1 | 657.8 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,483.5 | 2,293.0 | 3.26× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,092.8 | 641.0 | 3.26× faster |
| integer power | 1,024 elements, int64 | 1,607.8 | 492.4 | 3.27× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 257,648.5 | 78,834.6 | 3.27× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,267.3 | 1,610.0 | 3.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.7 | 167.2 | 3.28× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,933.5 | 590.3 | 3.28× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,336.4 | 1,018.2 | 3.28× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 2,590.0 | 790.0 | 3.28× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 501.0 | 152.7 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,861.3 | 871.5 | 3.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 600.0 | 3.28× faster |
| mean: empty rows | 10,000 elements | 7,835.3 | 2,386.0 | 3.28× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,863.5 | 3,611.5 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,894.9 | 881.3 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| broadcast arrays | 3 elements | 936.8 | 285.0 | 3.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,450.0 | 4,700.0 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,128.1 | 951.6 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,900.0 | 3.29× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,619.1 | 42,401.3 | 3.29× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,131.8 | 647.3 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.6 | 176.6 | 3.29× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,207.5 | 366.5 | 3.29× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,177.1 | 1,571.1 | 3.30× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,086.5 | 633.0 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.6 | 167.2 | 3.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,021.5 | 915.6 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,965.0 | 595.0 | 3.30× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,236.8 | 677.0 | 3.30× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,070.1 | 323.7 | 3.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,345.0 | 2,220.0 | 3.31× faster |
| ix | 1,024 elements | 1,684.9 | 509.1 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,500.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,500.0 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,399.2 | 724.2 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,987.9 | 901.2 | 3.32× faster |
| divmod | 3 elements | 559.0 | 168.6 | 3.32× faster |
| flatnonzero | 3 elements | 743.7 | 224.2 | 3.32× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,147.4 | 647.4 | 3.32× faster |
| vstack | 3 elements | 1,277.8 | 385.0 | 3.32× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.6 | 175.8 | 3.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 166.0 | 3.32× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,800.0 | 7,762.5 | 3.32× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,775.1 | 7,750.0 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,016.4 | 906.3 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,650.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| integer remainder | 1,024 elements, int64 | 1,667.5 | 500.1 | 3.33× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,766.7 | 529.2 | 3.34× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 126,922,157.8 | 37,984,723.5 | 3.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 637.5 | 190.6 | 3.34× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.1 | 156.6 | 3.35× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,909.2 | 570.5 | 3.35× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,837.6 | 7,712.5 | 3.35× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 598.4 | 178.5 | 3.35× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 529.7 | 158.0 | 3.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 339.5 | 101.2 | 3.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,171.9 | 647.4 | 3.36× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.8 | 464.5 | 3.36× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,958.9 | 1,475.8 | 3.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 550.0 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 923.5 | 274.5 | 3.36× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 1,994.3 | 592.8 | 3.36× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 25,825.0 | 7,675.1 | 3.36× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 143,219.1 | 42,549.8 | 3.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,309.1 | 981.8 | 3.37× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,709.0 | 2,286.0 | 3.37× faster |
| random.rand | 3 elements | 466.5 | 138.2 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,304.3 | 80,946.1 | 3.38× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,326,490.6 | 1,281,083.2 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 773.4 | 228.9 | 3.38× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 272,978.5 | 80,761.3 | 3.38× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,775.0 | 525.0 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.7 | 898.4 | 3.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,256.6 | 667.2 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.1 | 157.5 | 3.38× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,494.8 | 736.8 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 384,961.0 | 113,480.2 | 3.39× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 122,852.2 | 36,190.3 | 3.39× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,508.8 | 738.6 | 3.40× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 275,992.8 | 81,121.3 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 776.2 | 228.1 | 3.40× faster |
| cumprod | 1,024 elements | 4,712.5 | 1,384.3 | 3.40× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,690.0 | 790.0 | 3.41× faster |
| diff | 1,024 elements | 1,666.0 | 489.2 | 3.41× faster |
| positive | 1,024 elements | 657.1 | 192.9 | 3.41× faster |
| array equiv | 3 elements | 1,101.3 | 323.2 | 3.41× faster |
| identity | 32 × 32 | 1,393.5 | 409.0 | 3.41× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 48,180.2 | 14,140.0 | 3.41× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,755.5 | 1,981.0 | 3.41× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,671.5 | 3,129.0 | 3.41× faster |
| Arguments: full like dtype | 8 × 3, int64 | 787.5 | 230.8 | 3.41× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,759.2 | 35,668.8 | 3.41× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,059.0 | 602.8 | 3.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 886.0 | 259.3 | 3.42× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,334.8 | 1,267.8 | 3.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 167.2 | 3.42× faster |
| take | 1,024 elements | 1,356.5 | 396.0 | 3.43× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.8 | 155.1 | 3.43× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 257,362.0 | 74,999.8 | 3.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 256,397.5 | 74,617.6 | 3.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,450.0 | 3.44× faster |
| Output reuse: logical not | 512 × 3, float64 | 867.5 | 252.3 | 3.44× faster |
| random.randint | 1,024 elements | 9,887.8 | 2,875.0 | 3.44× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,368.7 | 397.9 | 3.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,062.9 | 890.2 | 3.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,150.0 | 4,400.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,147.5 | 333.0 | 3.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,698.8 | 492.5 | 3.45× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,929.0 | 559.0 | 3.45× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 273,792.8 | 79,335.6 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 519.6 | 150.5 | 3.45× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 257,495.5 | 74,564.6 | 3.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.7 | 149.5 | 3.46× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,929.0 | 558.0 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 257,802.0 | 74,544.3 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,290.6 | 951.2 | 3.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,068.8 | 2,040.5 | 3.46× faster |
| isclose | 128 × 128, strided float64, broadcast column | 46,606.0 | 13,452.5 | 3.46× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,201.3 | 635.0 | 3.47× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,080.1 | 600.0 | 3.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 547.3 | 157.8 | 3.47× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,337.5 | 1,250.0 | 3.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 550.8 | 158.6 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,701.3 | 489.8 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,694.4 | 487.7 | 3.47× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.4 | 149.7 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.7 | 148.3 | 3.48× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 979.3 | 281.5 | 3.48× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,350.0 | 1,250.0 | 3.48× faster |
| Output reuse: divide | 8 × 3, float64 | 341.3 | 98.0 | 3.48× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 310.0 | 3.48× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,947.0 | 558.5 | 3.49× faster |
| matmul | 3 elements | 490.3 | 140.6 | 3.49× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,562.1 | 734.4 | 3.49× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,728.3 | 3,361.0 | 3.49× faster |
| vecdot | 3 elements | 420.5 | 120.5 | 3.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 550.0 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.4 | 146.4 | 3.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,063.7 | 877.0 | 3.49× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 876.2 | 250.8 | 3.49× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,956.0 | 559.0 | 3.50× faster |
| mod | 1,024 elements | 5,051.4 | 1,443.5 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 680.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 599.9 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 623.8 | 178.1 | 3.50× faster |
| identity | 2 × 2 | 1,097.3 | 313.3 | 3.50× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,490.9 | 4,136.4 | 3.50× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,727.8 | 3,346.8 | 3.50× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,972.0 | 562.0 | 3.51× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,809.0 | 515.0 | 3.51× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,595.0 | 454.0 | 3.51× faster |
| logical not | 1,024 elements | 746.6 | 212.5 | 3.51× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,331.0 | 663.3 | 3.51× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 475.5 | 135.2 | 3.52× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,271.3 | 1,499.2 | 3.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.0 | 722.7 | 3.52× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,240,003.0 | 352,260.8 | 3.52× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 21,733.3 | 6,166.7 | 3.52× faster |
| integer mod | 1,024 elements, int64 | 1,758.6 | 499.0 | 3.52× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,236,383.0 | 350,620.8 | 3.53× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,728.8 | 3,034.8 | 3.54× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,007.0 | 1,415.8 | 3.54× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,192.7 | 902.7 | 3.54× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 21,733.3 | 6,133.3 | 3.54× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,399.6 | 9,984.0 | 3.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,781.8 | 4,163.7 | 3.55× faster |
| diff | 3 elements | 1,413.0 | 398.0 | 3.55× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,413.8 | 679.7 | 3.55× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 684.3 | 192.5 | 3.55× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.2 | 150.3 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 899.9 | 3.56× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,086.0 | 1,429.8 | 3.56× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,825.0 | 513.0 | 3.56× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,033.3 | 1,414.0 | 3.56× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,566,105.8 | 720,401.4 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.5 | 800.0 | 3.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 344.8 | 96.8 | 3.56× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,828.0 | 513.0 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 643.4 | 180.5 | 3.56× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,762.0 | 494.0 | 3.57× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 239,180.6 | 67,040.0 | 3.57× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,127.0 | 876.3 | 3.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 627.7 | 175.8 | 3.57× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,125.0 | 875.0 | 3.57× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,824.0 | 1,069.5 | 3.58× faster |
| Array method: any | 1,024 elements | 899.2 | 251.5 | 3.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,338.3 | 374.2 | 3.58× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,128.6 | 595.2 | 3.58× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,108.8 | 1,428.1 | 3.58× faster |
| random.uniform | 1,024 elements | 5,031.8 | 1,406.5 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 682.0 | 190.6 | 3.58× faster |
| random.rand | 1,024 elements | 3,937.5 | 1,099.7 | 3.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,543.4 | 710.2 | 3.58× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 7,609.5 | 2,124.5 | 3.58× faster |
| Output reuse: subtract | 8 × 3, float64 | 365.5 | 102.0 | 3.58× faster |
| remainder | 1,024 elements | 4,944.4 | 1,379.2 | 3.58× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,591.0 | 1,559.0 | 3.59× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 537.7 | 149.9 | 3.59× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,523.3 | 13,521.5 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,100.0 | 3.59× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,032.5 | 1,122.5 | 3.59× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 858,962.2 | 239,100.6 | 3.59× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,844.0 | 513.0 | 3.59× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 792.8 | 220.3 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 607.8 | 168.7 | 3.60× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,843.5 | 1,343.8 | 3.60× faster |
| Output reuse: positive | 512 × 3, float64 | 787.3 | 218.2 | 3.61× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 15,891.0 | 4,400.1 | 3.61× faster |
| integer divide | 3 elements, int64 | 534.1 | 147.8 | 3.61× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,596.5 | 1,271.8 | 3.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,170.0 | 600.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,815.2 | 778.1 | 3.62× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 242,360.6 | 66,880.2 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,690.0 | 1,570.0 | 3.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,504.7 | 690.6 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 540.3 | 148.9 | 3.63× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,646.5 | 1,280.5 | 3.63× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.8 | 116.2 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 550.1 | 151.6 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 539.3 | 148.5 | 3.63× faster |
| Arguments: take clip | 8 × 3, float64 | 779.0 | 214.5 | 3.63× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,916.5 | 1,353.7 | 3.63× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,607.0 | 442.1 | 3.63× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,640.7 | 1,276.5 | 3.64× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 888.0 | 244.3 | 3.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,644.0 | 452.0 | 3.64× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,860.0 | 511.0 | 3.64× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,501.5 | 412.5 | 3.64× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,125.0 | 858.3 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 560.6 | 153.6 | 3.65× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,406.0 | 659.3 | 3.65× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,657.0 | 454.0 | 3.65× faster |
| ones like | 1,024 elements | 1,064.3 | 291.5 | 3.65× faster |
| where | 1,024 elements | 1,091.3 | 298.5 | 3.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,748.4 | 478.1 | 3.66× faster |
| ix | 3 elements | 1,769.2 | 483.8 | 3.66× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 7,259.5 | 1,984.5 | 3.66× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 239,940.4 | 65,580.2 | 3.66× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,221.5 | 333.8 | 3.66× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.1 | 4,685.0 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,864.9 | 782.4 | 3.66× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 935.8 | 255.5 | 3.66× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 126,071.5 | 34,399.8 | 3.66× faster |
| argmax | 1,024 elements | 1,098.8 | 299.7 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| ravel multi index | 3 elements | 647.3 | 176.5 | 3.67× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,901.0 | 518.0 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.4 | 117.5 | 3.67× faster |
| Output reuse: mean | 512 × 3, float64 | 6,348.0 | 1,728.0 | 3.67× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,886.5 | 513.5 | 3.67× faster |
| 2D vector addition | existing row, tuple as left operand | 432.9 | 117.7 | 3.68× faster |
| Arguments: ones dtype | 8 × 3, int64 | 650.5 | 176.7 | 3.68× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 108,420.7 | 29,454.1 | 3.68× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,468.5 | 2,028.0 | 3.68× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,995.7 | 541.4 | 3.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,602.4 | 705.5 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 455.6 | 123.5 | 3.69× faster |
| matmul | 1,024 elements | 891.4 | 241.5 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 647.7 | 175.4 | 3.69× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,071.3 | 290.0 | 3.69× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,666.5 | 1,262.7 | 3.70× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,210.5 | 868.4 | 3.70× faster |
| squared length | 128 values, packed bool | 196.0 | 53.0 | 3.70× faster |
| count nonzero | 16,384 values, packed bool | 806.5 | 218.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: ones like shape | 8 × 3, float64 | 823.5 | 222.5 | 3.70× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,693.7 | 32,862.1 | 3.70× faster |
| arange: float stop | 10,000 elements | 3,833.0 | 1,033.5 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,631.3 | 709.0 | 3.71× faster |
| Output reuse: right shift | 512 × 3, int64 | 752.0 | 202.5 | 3.71× faster |
| hstack | 1,024 elements | 1,414.1 | 380.6 | 3.71× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 13,681.4 | 3,681.1 | 3.72× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 121,352.0 | 32,648.1 | 3.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,728.1 | 464.8 | 3.72× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,070.2 | 1,363.2 | 3.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 747.3 | 200.8 | 3.72× faster |
| array equal | 3 elements | 920.8 | 247.3 | 3.72× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,157.9 | 1,384.2 | 3.73× faster |
| Output reuse: left shift | 512 × 3, int64 | 750.3 | 201.3 | 3.73× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 13,804.9 | 3,702.8 | 3.73× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,152.6 | 1,380.7 | 3.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,038.3 | 546.1 | 3.73× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,070.2 | 1,357.9 | 3.73× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,322.6 | 12,130.5 | 3.74× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,638.0 | 438.0 | 3.74× faster |
| Arguments: full like shape | 8 × 3, float64 | 858.8 | 229.5 | 3.74× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,707.0 | 456.0 | 3.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,663,845.2 | 711,541.4 | 3.74× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 9,400.0 | 2,510.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 643.8 | 171.9 | 3.75× faster |
| Output reuse: minimum | 8 × 3, float64 | 354.3 | 94.5 | 3.75× faster |
| rollaxis | 1 × 3 | 509.0 | 135.8 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,959.0 | 5,855.5 | 3.75× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,064.1 | 550.0 | 3.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,050.8 | 546.1 | 3.76× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,156.5 | 2,438.3 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 660.6 | 175.8 | 3.76× faster |
| rollaxis | 16 × 64 | 508.2 | 135.3 | 3.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,873,692.0 | 1,296,303.2 | 3.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 829.3 | 220.5 | 3.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,025.0 | 5,843.0 | 3.77× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 14,845.5 | 3,936.4 | 3.77× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 728.1 | 193.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 564.0 | 149.4 | 3.78× faster |
| Array method: sum | 1,024 elements | 577.9 | 153.1 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 764.1 | 202.3 | 3.78× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,281.5 | 1,133.5 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 46,081.6 | 12,192.5 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.5 | 113.1 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 719.9 | 190.2 | 3.78× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,689.5 | 710.5 | 3.79× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,662.0 | 439.0 | 3.79× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,196.9 | 579.7 | 3.79× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 124,553.0 | 32,859.1 | 3.79× faster |
| squared length | 16,384 values, packed bool | 807.5 | 213.0 | 3.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,479.3 | 1,179.5 | 3.80× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,845.5 | 3,909.1 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,258.2 | 594.5 | 3.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 39,728,046.5 | 10,450,965.8 | 3.80× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,008.5 | 1,317.5 | 3.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,063.7 | 541.8 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,287.9 | 862.9 | 3.81× faster |
| linalg.norm | 1,024 elements | 1,248.4 | 327.6 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,094.3 | 6,057.3 | 3.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,538.1 | 1,976.2 | 3.81× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,770.0 | 1,250.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 76,811.7 | 20,097.0 | 3.82× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,271.2 | 46,634.6 | 3.82× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 109,044.0 | 28,524.1 | 3.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 242,940.6 | 63,520.2 | 3.82× faster |
| Array method: sum | 3 elements | 362.0 | 94.6 | 3.83× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,474,906.0 | 646,081.6 | 3.83× faster |
| Output reuse: maximum | 8 × 3, float64 | 352.5 | 92.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,540.6 | 1,184.0 | 3.84× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 857.2 | 223.5 | 3.84× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 15,026.5 | 3,915.5 | 3.84× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,170.0 | 565.0 | 3.84× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,228.0 | 838.7 | 3.85× faster |
| stack | 1,024 elements | 2,023.3 | 525.4 | 3.85× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,353.8 | 1,129.7 | 3.85× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,445.5 | 3,487.5 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 792.8 | 205.5 | 3.86× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,892.0 | 490.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,778.5 | 1,236.3 | 3.87× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,944.5 | 1,278.2 | 3.87× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,930.8 | 498.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,766.8 | 455.9 | 3.88× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,885.8 | 5,901.5 | 3.88× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,322.0 | 46,495.1 | 3.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,311.3 | 595.7 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 14,827.3 | 3,818.2 | 3.88× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 457.5 | 117.7 | 3.89× faster |
| integer true divide | 3 elements, int64 | 562.7 | 144.7 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 899.9 | 3.89× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,691.7 | 434.5 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,816.0 | 466.4 | 3.89× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,726.3 | 700.0 | 3.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 436.5 | 112.1 | 3.89× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,944.3 | 1,268.5 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 1,950.0 | 500.0 | 3.90× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,657.2 | 1,961.9 | 3.90× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 215.0 | 3.91× faster |
| count nonzero | 128 values, packed bool | 195.5 | 50.0 | 3.91× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,769.1 | 10,158.0 | 3.92× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 111,005.8 | 28,349.5 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,664.5 | 1,190.5 | 3.92× faster |
| where | 3 elements | 507.5 | 129.5 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,550.0 | 650.0 | 3.92× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,923.0 | 490.0 | 3.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 437.7 | 111.3 | 3.93× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 15,054.5 | 3,827.3 | 3.93× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,107.1 | 3,585.8 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 679.3 | 172.7 | 3.93× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,214.3 | 561.9 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,044.9 | 518.8 | 3.94× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,130.0 | 1,300.0 | 3.95× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,975.1 | 500.0 | 3.95× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 15,054.5 | 3,800.0 | 3.96× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,121.0 | 534.7 | 3.97× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,246.5 | 818.2 | 3.97× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,434.2 | 1,116.7 | 3.97× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,070.8 | 520.8 | 3.98× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,732.0 | 1,189.7 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 767.6 | 193.0 | 3.98× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,502.0 | 377.0 | 3.98× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,116.4 | 530.9 | 3.99× faster |
| 2D vector subtraction | existing row, tuple as left operand | 455.8 | 114.3 | 3.99× faster |
| 2D vector addition | existing row, tuple as right operand | 445.7 | 111.7 | 3.99× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,288.5 | 1,074.3 | 3.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.0 | 1,780.0 | 3.99× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,155.0 | 1,290.0 | 4.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,989.8 | 26,003.5 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,200.0 | 550.0 | 4.00× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,504.0 | 376.0 | 4.00× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 14,193.7 | 3,545.3 | 4.00× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,824.0 | 455.0 | 4.01× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 212,740.4 | 53,000.2 | 4.01× faster |
| squared distance | 1,024 elements | 1,437.2 | 357.6 | 4.02× faster |
| full like | 3 elements | 626.0 | 155.8 | 4.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.3 | 112.1 | 4.02× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,026.5 | 2,739.3 | 4.03× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,445.1 | 25,940.0 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,310.2 | 821.9 | 4.03× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,275.0 | 563.3 | 4.04× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,531.5 | 874.3 | 4.04× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,233.3 | 5,742.3 | 4.05× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,740.5 | 1,417.0 | 4.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 456.1 | 112.6 | 4.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,641.0 | 1,145.0 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 454.2 | 112.0 | 4.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,302.8 | 6,481.3 | 4.06× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,230.8 | 303.1 | 4.06× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,183.3 | 1,029.8 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 184.4 | 45.3 | 4.07× faster |
| repeat | 1,024 elements | 1,877.8 | 460.8 | 4.08× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,995.5 | 489.5 | 4.08× faster |
| integer operator.true divide | 3 elements, int64 | 577.0 | 141.5 | 4.08× faster |
| Array protocol: iter | 1,024 int64 elements | 21,598.1 | 5,291.6 | 4.08× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,433.5 | 3,291.3 | 4.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 105,158.8 | 25,760.8 | 4.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 784.8 | 192.2 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,150.0 | 4.09× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,418.0 | 591.5 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 729.7 | 178.1 | 4.10× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 106,616.3 | 26,021.0 | 4.10× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,857.0 | 453.0 | 4.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,845.0 | 450.0 | 4.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,377.1 | 335.4 | 4.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,420.7 | 589.1 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 899.9 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.0 | 114.5 | 4.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,309.0 | 5,173.4 | 4.12× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,562.0 | 1,107.5 | 4.12× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,640.4 | 14,709.3 | 4.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 734.4 | 178.1 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 799.9 | 4.13× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,821.3 | 4,314.8 | 4.13× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,709.0 | 1,139.0 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 446.4 | 108.0 | 4.13× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,133.8 | 25,909.5 | 4.13× faster |
| 3D vector addition | existing row, tuple as left operand | 465.9 | 112.7 | 4.14× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,249.5 | 785.0 | 4.14× faster |
| 3D vector addition | existing row, tuple as right operand | 461.5 | 111.5 | 4.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.8 | 181.3 | 4.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 415.0 | 4.14× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,670.5 | 1,125.3 | 4.15× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,561.5 | 2,062.0 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.0 | 111.7 | 4.15× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,288.3 | 2,956.8 | 4.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,128.0 | 271.0 | 4.16× faster |
| broadcast shapes | 1,024 elements | 903.8 | 217.0 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 739.1 | 177.3 | 4.17× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 25,950.0 | 6,225.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| arange: float dtype | 10,000 elements | 3,713.3 | 887.8 | 4.18× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,661.8 | 1,113.8 | 4.19× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,683.0 | 402.0 | 4.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| deg2rad | 1,024 elements | 1,237.6 | 295.2 | 4.19× faster |
| meshgrid | two 32-element vectors | 7,966.3 | 1,900.3 | 4.19× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,441.7 | 343.7 | 4.19× faster |
| interp.unordered | 3 elements | 569.0 | 135.5 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 942.3 | 224.3 | 4.20× faster |
| rad2deg | 1,024 elements | 1,234.3 | 293.7 | 4.20× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 941.5 | 224.0 | 4.20× faster |
| vecdot | 1,024 elements | 861.0 | 204.8 | 4.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,863.3 | 918.0 | 4.21× faster |
| radians | 1,024 elements | 1,228.7 | 291.7 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 741.0 | 175.8 | 4.22× faster |
| operator.matmul | 3 elements | 461.8 | 109.5 | 4.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,674.5 | 1,107.3 | 4.22× faster |
| degrees | 1,024 elements | 1,246.8 | 295.2 | 4.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,384.0 | 564.1 | 4.23× faster |
| Output reuse: less | 8 × 3, float64 | 356.3 | 84.2 | 4.23× faster |
| squared length | 128 values, stepped bool | 226.5 | 53.5 | 4.23× faster |
| broadcast shapes | 3 elements | 917.3 | 216.5 | 4.24× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,981.8 | 467.5 | 4.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,300.0 | 1,250.0 | 4.24× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,709.0 | 403.0 | 4.24× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,431.5 | 573.0 | 4.24× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,396.3 | 799.0 | 4.25× faster |
| full | 3 elements | 494.2 | 116.3 | 4.25× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 405,260.8 | 95,280.2 | 4.25× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,679.8 | 1,099.8 | 4.26× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 4,800.0 | 1,127.3 | 4.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,402.7 | 562.9 | 4.27× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,429.5 | 1,037.5 | 4.27× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 4,736.4 | 1,109.1 | 4.27× faster |
| Output reuse: round | 512 × 3, float64 | 894.8 | 209.5 | 4.27× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,428.5 | 1,036.5 | 4.27× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,300.5 | 1,474.0 | 4.27× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,621.5 | 1,081.0 | 4.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,461.7 | 575.8 | 4.28× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,361.0 | 1,020.0 | 4.28× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,440.3 | 1,038.5 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 180.5 | 42.2 | 4.28× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,707.0 | 399.0 | 4.28× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,733.0 | 405.0 | 4.28× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,381.8 | 790.0 | 4.28× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 779.7 | 182.0 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 776.6 | 181.3 | 4.28× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,313.0 | 1,003.5 | 4.30× faster |
| integer divide | 1,024 elements, int64 | 1,359.4 | 316.0 | 4.30× faster |
| interp | 3 elements | 576.5 | 134.0 | 4.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,700.0 | 860.0 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 188.3 | 43.8 | 4.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,148.8 | 731.2 | 4.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,386.0 | 785.3 | 4.31× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 108,419.9 | 25,133.3 | 4.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,243.0 | 519.9 | 4.31× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,076.3 | 249.5 | 4.31× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,477.5 | 1,037.5 | 4.32× faster |
| zeros like: dtype=bool | 8 elements | 820.0 | 190.0 | 4.32× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,875.0 | 434.0 | 4.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,278.5 | 527.3 | 4.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,238.7 | 518.0 | 4.32× faster |
| Output reuse: not equal | 8 × 3, float64 | 358.8 | 83.0 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 744.1 | 171.9 | 4.33× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,558.5 | 1,052.0 | 4.33× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,496.5 | 1,037.5 | 4.33× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,768.4 | 638.6 | 4.34× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,763.2 | 636.8 | 4.34× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,389.3 | 1,010.8 | 4.34× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,128.9 | 259.8 | 4.35× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,369.0 | 1,005.5 | 4.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,572.0 | 1,051.8 | 4.35× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 200.0 | 4.35× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 190.6 | 43.8 | 4.36× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,565.8 | 359.0 | 4.36× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,893.0 | 434.0 | 4.36× faster |
| Output reuse: greater equal | 8 × 3, float64 | 353.5 | 81.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,509.4 | 2,633.6 | 4.37× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 743.0 | 170.0 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,515.7 | 2,631.6 | 4.38× faster |
| indices | 32 × 32 | 2,418.8 | 552.0 | 4.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,012.6 | 4,337.5 | 4.38× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,197.5 | 729.0 | 4.39× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 490.0 | 4.39× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 106,664.7 | 24,290.3 | 4.39× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,410.3 | 321.0 | 4.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,498.8 | 1,021.8 | 4.40× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,293.8 | 293.8 | 4.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,329.7 | 528.9 | 4.40× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 27,100.0 | 6,150.0 | 4.41× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,311.0 | 751.3 | 4.41× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 857,582.2 | 194,560.6 | 4.41× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 307.5 | 69.7 | 4.41× faster |
| Output reuse: amax | 512 × 3, float64 | 8,511.3 | 1,929.3 | 4.41× faster |
| cumsum | 1,024 elements | 4,508.5 | 1,020.0 | 4.42× faster |
| Output reuse: equal | 8 × 3, float64 | 356.0 | 80.5 | 4.42× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,613.3 | 1,043.0 | 4.42× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,912.0 | 432.0 | 4.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,325.0 | 525.0 | 4.43× faster |
| Output reuse: greater | 8 × 3, float64 | 361.0 | 81.5 | 4.43× faster |
| array | 1,024 elements | 18,520.5 | 4,179.2 | 4.43× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 282,100.4 | 63,600.2 | 4.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,857.0 | 869.2 | 4.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,137.5 | 4,312.5 | 4.44× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 878,562.0 | 197,820.4 | 4.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,319.1 | 29,327.3 | 4.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 360.0 | 81.0 | 4.44× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,405.0 | 990.0 | 4.45× faster |
| Arguments: index range | 8 × 3, float64 | 1,445.3 | 324.5 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 109,054.7 | 24,479.0 | 4.46× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,950.3 | 437.5 | 4.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 1,200.0 | 4.46× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,294.0 | 738.7 | 4.46× faster |
| integer true divide | 1,024 elements, int64 | 1,345.1 | 301.4 | 4.46× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 4,790.9 | 1,072.7 | 4.47× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,939.0 | 434.0 | 4.47× faster |
| around | 1,024 elements | 939.0 | 210.0 | 4.47× faster |
| all | 1,024 elements | 1,405.0 | 312.5 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 180.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 211,360.4 | 46,940.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,194.5 | 709.4 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,325.1 | 6,505.0 | 4.51× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 885.9 | 196.5 | 4.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 197.7 | 43.8 | 4.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 780.1 | 172.7 | 4.52× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,275.8 | 724.8 | 4.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,700.0 | 5,900.0 | 4.53× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,758.0 | 388.0 | 4.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,146.9 | 694.1 | 4.53× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 780.9 | 171.9 | 4.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,288.3 | 502.3 | 4.56× faster |
| zeros like: dtype=float | 8 elements | 820.0 | 180.0 | 4.56× faster |
| stack | 3 elements | 1,425.1 | 312.7 | 4.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,263.5 | 714.5 | 4.57× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,389.8 | 742.0 | 4.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,050.0 | 4.57× faster |
| 2D vector cross product | pre-existing rows | 334.1 | 73.1 | 4.57× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,258.9 | 27,991.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,802.7 | 828.1 | 4.59× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,079.0 | 670.5 | 4.59× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,840.0 | 6,495.0 | 4.59× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 399.7 | 87.0 | 4.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,783.0 | 387.0 | 4.61× faster |
| repeat | 3 elements | 643.0 | 139.5 | 4.61× faster |
| distance | 1,024 elements | 1,850.6 | 401.4 | 4.61× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,535.3 | 766.3 | 4.61× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,690.0 | 366.0 | 4.62× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 401.0 | 86.7 | 4.62× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,037.5 | 1,089.8 | 4.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,111.7 | 672.7 | 4.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,995.1 | 5,830.0 | 4.63× faster |
| clip | 1,024 elements | 1,677.7 | 362.1 | 4.63× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,123.0 | 1,105.0 | 4.64× faster |
| unique: return index | 512 elements | 8,625.0 | 1,860.0 | 4.64× faster |
| Arguments: searchsorted right | 8 elements | 740.5 | 159.5 | 4.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,283.5 | 705.0 | 4.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,870.7 | 830.5 | 4.66× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,805.0 | 387.0 | 4.66× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.4 | 544.5 | 4.67× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,958.0 | 419.2 | 4.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,127.8 | 455.5 | 4.67× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,850.0 | 610.0 | 4.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,953.5 | 631.6 | 4.68× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,862.1 | 6,385.5 | 4.68× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,891.0 | 404.0 | 4.68× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,292.3 | 703.2 | 4.68× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,887.0 | 403.0 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,812.5 | 2,521.5 | 4.68× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 295,951.8 | 63,006.2 | 4.70× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,814.0 | 386.0 | 4.70× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,711.0 | 364.0 | 4.70× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,887,324.6 | 401,401.0 | 4.70× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 53,062.1 | 11,266.8 | 4.71× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,555.0 | 330.0 | 4.71× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,145.1 | 6,396.5 | 4.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 766.8 | 162.5 | 4.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| hypot | 1,024 elements | 4,360.4 | 921.5 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,450.0 | 4.73× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,179.6 | 9,961.8 | 4.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 55,433.3 | 11,700.0 | 4.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,396.9 | 505.5 | 4.74× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,964.4 | 27,185.5 | 4.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,716.4 | 783.2 | 4.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,615.8 | 340.5 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 932.4 | 196.5 | 4.75× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,949.3 | 22,112.5 | 4.75× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,401.2 | 295.0 | 4.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,625.8 | 342.0 | 4.75× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,760.3 | 5,839.0 | 4.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,841.0 | 807.8 | 4.75× faster |
| operator.matmul | 1,024 elements | 926.0 | 194.8 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,291.8 | 481.3 | 4.76× faster |
| argwhere | 1,024 elements | 3,712.4 | 779.2 | 4.76× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,302.0 | 902.3 | 4.77× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 55,666.7 | 11,666.7 | 4.77× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,570.0 | 329.0 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,303.5 | 2,570.7 | 4.79× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,104.0 | 648.5 | 4.79× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 779.7 | 162.9 | 4.79× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,376.3 | 21,799.0 | 4.79× faster |
| ptp | 1,024 elements | 1,660.5 | 346.8 | 4.79× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,852,784.6 | 386,721.0 | 4.79× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 104,335.1 | 21,769.3 | 4.79× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,616.9 | 26,816.8 | 4.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,924.5 | 5,611.5 | 4.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,199.3 | 666.0 | 4.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,064.9 | 637.5 | 4.81× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 207,799.2 | 43,219.1 | 4.81× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,843.0 | 3,289.5 | 4.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,770.0 | 990.0 | 4.82× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,940.0 | 610.0 | 4.82× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,117.8 | 646.5 | 4.82× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,156.0 | 653.8 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,400.0 | 4.83× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 105,259.6 | 21,766.3 | 4.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,479.7 | 719.5 | 4.84× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 815.5 | 168.5 | 4.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,381.7 | 1,111.7 | 4.84× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,322.2 | 892.5 | 4.84× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 309,535.5 | 63,908.0 | 4.84× faster |
| round | 1,024 elements | 903.4 | 186.2 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: prod | 512 × 3, float64 | 4,285.3 | 881.8 | 4.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,341.3 | 687.5 | 4.86× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,149.8 | 647.7 | 4.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 450.0 | 4.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,352.3 | 688.3 | 4.87× faster |
| moveaxis | 1 × 3 | 2,010.8 | 412.8 | 4.87× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,836.5 | 3,250.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,666.8 | 749.5 | 4.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,440.2 | 703.1 | 4.89× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,869.5 | 586.3 | 4.89× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,659.8 | 338.5 | 4.90× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,414.1 | 491.4 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,345.7 | 273.8 | 4.91× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 113,757.5 | 23,123.8 | 4.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,668.0 | 745.0 | 4.92× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,179.0 | 645.2 | 4.93× faster |
| broadcast to | 1,024 elements | 1,656.5 | 335.7 | 4.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 343.0 | 69.5 | 4.94× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 694.0 | 140.5 | 4.94× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,290.7 | 665.8 | 4.94× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,285.7 | 664.5 | 4.94× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,850.8 | 2,800.3 | 4.95× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,218.3 | 650.3 | 4.95× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 9,405.0 | 1,900.0 | 4.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 470.0 | 4.96× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,793.0 | 1,368.0 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,704.3 | 745.8 | 4.97× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 165,092.1 | 33,211.6 | 4.97× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 5,891.0 | 1,184.5 | 4.97× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,984.9 | 5,016.3 | 4.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,687.0 | 338.5 | 4.98× faster |
| broadcast to | 3 elements | 1,647.8 | 330.3 | 4.99× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 727.3 | 145.8 | 4.99× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,280.5 | 657.4 | 4.99× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 25,825.0 | 5,175.1 | 4.99× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 433.5 | 86.8 | 5.00× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,378.8 | 676.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 200.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 220.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 750.0 | 5.00× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,170.3 | 6,827.3 | 5.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,295.8 | 658.2 | 5.01× faster |
| moveaxis | 16 × 64 | 2,008.0 | 401.0 | 5.01× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 26,050.0 | 5,200.0 | 5.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,955.0 | 390.0 | 5.01× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,805.0 | 360.0 | 5.01× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,686.5 | 336.3 | 5.02× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,721.8 | 343.2 | 5.02× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,461.3 | 490.6 | 5.02× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 203.9 | 40.6 | 5.02× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 296,093.1 | 58,974.2 | 5.02× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 25,875.0 | 5,137.5 | 5.04× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,837.5 | 5,125.0 | 5.04× faster |
| Output reuse: stack | 8 × 3, float64 | 1,769.3 | 350.7 | 5.04× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 8,737.0 | 1,732.0 | 5.04× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,593.4 | 19,938.8 | 5.05× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,056.5 | 22,804.8 | 5.05× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,833.0 | 363.0 | 5.05× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 200.0 | 5.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,342.0 | 859.0 | 5.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,001.6 | 790.2 | 5.06× faster |
| interp | 1,024 elements | 3,332.0 | 657.8 | 5.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,933.6 | 1,762.1 | 5.07× faster |
| inner | 3 elements | 470.3 | 92.7 | 5.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 410.0 | 5.07× faster |
| Output reuse: argmin | 8 × 3, float64 | 702.7 | 138.5 | 5.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,712.5 | 337.5 | 5.07× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,621.5 | 22,391.0 | 5.07× faster |
| linalg.det | 32 × 32 | 6,319.0 | 1,244.5 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,178.1 | 1,018.4 | 5.08× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,856.0 | 365.0 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,350.8 | 658.0 | 5.09× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,534.3 | 694.0 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.2 | 261.7 | 5.09× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 115,927.2 | 22,752.3 | 5.10× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,708.3 | 335.2 | 5.10× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 115,787.0 | 22,682.8 | 5.10× faster |
| Output reuse: argmax | 8 × 3, float64 | 701.5 | 137.3 | 5.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,047.5 | 789.5 | 5.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,632.4 | 513.3 | 5.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,146.9 | 1,003.1 | 5.13× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,444.8 | 58,308.5 | 5.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,000.5 | 778.7 | 5.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,912.3 | 1,150.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,939.0 | 1,152.5 | 5.15× faster |
| 3D vector dot product | pre-existing rows | 380.0 | 73.7 | 5.16× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 431.5 | 83.5 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,346.9 | 260.5 | 5.17× faster |
| Arguments: split axis | 512 × 3, float64 | 4,575.0 | 885.0 | 5.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 297,510.1 | 57,440.9 | 5.18× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 26,287.6 | 5,075.0 | 5.18× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,278.0 | 632.7 | 5.18× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,200.4 | 37,665.2 | 5.18× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,165.5 | 1,189.0 | 5.19× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 439.5 | 84.8 | 5.19× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 240,260.5 | 46,299.1 | 5.19× faster |
| Array method: mean | 1,024 elements | 1,618.3 | 311.8 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 859.8 | 165.6 | 5.19× faster |
| prod | 1,024 elements | 2,242.0 | 431.8 | 5.19× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,556.5 | 21,849.3 | 5.20× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 317.2 | 60.9 | 5.21× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 317.2 | 60.9 | 5.21× faster |
| flatnonzero | 1,024 elements | 2,633.3 | 505.8 | 5.21× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,919.3 | 1,134.8 | 5.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,112.9 | 596.5 | 5.22× faster |
| bincount | 1,024 elements | 1,262.3 | 241.5 | 5.23× faster |
| linspace: dtype=int64 | 512 samples | 4,235.0 | 810.0 | 5.23× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,399.1 | 57,577.9 | 5.23× faster |
| determinant | 32 × 32 | 6,445.2 | 1,230.7 | 5.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,338.3 | 255.5 | 5.24× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 99,672.7 | 19,024.8 | 5.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,951.6 | 562.5 | 5.25× faster |
| Arguments: split axis | 8 × 3, float64 | 4,699.0 | 895.3 | 5.25× faster |
| inner | 1,024 elements | 945.5 | 179.8 | 5.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 900.0 | 5.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,687.3 | 887.5 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| diagflat | 32 elements | 2,627.5 | 496.5 | 5.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,636.8 | 876.0 | 5.29× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,196.3 | 602.8 | 5.30× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 115,399.0 | 21,695.8 | 5.32× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,308.5 | 1,186.0 | 5.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,915.0 | 360.0 | 5.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,724.8 | 888.0 | 5.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,520.7 | 473.4 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,457.4 | 273.4 | 5.33× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,270.0 | 613.5 | 5.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 405.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 780.1 | 146.1 | 5.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,636.9 | 36,622.5 | 5.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,704.3 | 505.5 | 5.35× faster |
| nonzero | 1,024 elements | 2,296.8 | 429.3 | 5.35× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,246.3 | 606.3 | 5.35× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,968.2 | 55,759.3 | 5.36× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,893.3 | 1,099.0 | 5.36× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,424.3 | 1,197.5 | 5.36× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,408.3 | 1,194.5 | 5.36× faster |
| dot | 1,024 elements | 836.8 | 155.9 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,234.8 | 601.2 | 5.38× faster |
| array split | 1,024 elements | 4,401.0 | 817.5 | 5.38× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,925.8 | 729.0 | 5.39× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,647.5 | 862.5 | 5.39× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,869.5 | 718.0 | 5.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,498.4 | 463.3 | 5.39× faster |
| linspace: dtype=bool | 512 samples | 3,830.0 | 710.0 | 5.39× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,035.1 | 933.3 | 5.39× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,456.0 | 640.5 | 5.40× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,867.6 | 52,224.7 | 5.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,431.3 | 1,190.3 | 5.40× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,893.5 | 720.5 | 5.40× faster |
| 2D vector dot product | pre-existing rows | 394.3 | 72.9 | 5.41× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,244.0 | 600.0 | 5.41× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,483.3 | 459.3 | 5.41× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,520.0 | 2,130.0 | 5.41× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,891.5 | 717.5 | 5.42× faster |
| dot | 3 elements | 399.8 | 73.7 | 5.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,070.0 | 750.0 | 5.43× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,456.5 | 1,189.0 | 5.43× faster |
| Output reuse: left shift | 8 × 3, int64 | 429.0 | 79.0 | 5.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,115.7 | 573.7 | 5.43× faster |
| squared length | 1,024 elements | 874.3 | 160.9 | 5.43× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,080.7 | 935.1 | 5.43× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 25,725.0 | 4,725.0 | 5.44× faster |
| Output reuse: right shift | 8 × 3, int64 | 430.5 | 79.0 | 5.45× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 16,800.0 | 3,080.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,344.5 | 246.5 | 5.45× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,008.8 | 367.8 | 5.46× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,174.6 | 54,033.0 | 5.46× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 299,247.2 | 54,714.3 | 5.47× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,028.2 | 51,380.3 | 5.47× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,528.5 | 462.0 | 5.47× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 295,104.0 | 53,900.8 | 5.47× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 27,450.0 | 5,012.5 | 5.48× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,943.0 | 354.0 | 5.49× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,512.3 | 1,004.3 | 5.49× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,624.5 | 1,206.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 700.0 | 5.50× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 7,260.0 | 1,320.0 | 5.50× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,950.1 | 2,172.7 | 5.50× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,600.0 | 2,470.0 | 5.51× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,533.6 | 278.5 | 5.51× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,851.1 | 1,788.8 | 5.51× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,954.5 | 718.0 | 5.51× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,508.8 | 1,181.5 | 5.51× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,610.0 | 2,470.0 | 5.51× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,551.8 | 1,189.0 | 5.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,492.8 | 996.8 | 5.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,480.0 | 450.0 | 5.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,930.0 | 350.0 | 5.51× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 25,925.1 | 4,700.0 | 5.52× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,012.3 | 1,633.0 | 5.52× faster |
| split | 1,024 elements | 4,999.0 | 905.8 | 5.52× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,221.1 | 945.6 | 5.52× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,509.6 | 54,051.1 | 5.52× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,259.7 | 37,334.0 | 5.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 295,415.4 | 53,412.5 | 5.53× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,877.3 | 339.0 | 5.54× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 420.0 | 5.55× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,330.0 | 600.0 | 5.55× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,066.7 | 552.0 | 5.56× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,696.5 | 1,205.3 | 5.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 903.5 | 162.5 | 5.56× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,161.4 | 928.1 | 5.56× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,323.5 | 1,135.7 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,170.0 | 210.0 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,362.3 | 6,331.8 | 5.58× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,208.5 | 574.3 | 5.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 303,233.9 | 54,271.5 | 5.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,570.4 | 53,659.5 | 5.60× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,182.5 | 568.0 | 5.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 670.0 | 5.61× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,982.5 | 887.8 | 5.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,743.0 | 665.8 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,986.5 | 530.5 | 5.63× faster |
| array split | 3 elements | 3,839.0 | 681.2 | 5.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,701.6 | 301.2 | 5.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,278.3 | 578.5 | 5.67× faster |
| meshgrid | two 3-element vectors | 7,256.5 | 1,279.3 | 5.67× faster |
| split | 3 elements | 4,411.8 | 776.7 | 5.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,565.2 | 451.6 | 5.68× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 968.0 | 170.3 | 5.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 190.0 | 5.68× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 420.0 | 5.69× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,931.8 | 52,876.3 | 5.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 925.8 | 162.5 | 5.70× faster |
| Arguments: isclose atol | 512 × 3, float64 | 12,135.0 | 2,130.0 | 5.70× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,043.3 | 709.5 | 5.70× faster |
| 3D vector squared length | pre-existing rows | 409.2 | 71.8 | 5.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,106.3 | 1,596.9 | 5.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,575.8 | 627.0 | 5.70× faster |
| isneginf | 1,024 elements | 1,248.5 | 218.5 | 5.71× faster |
| ravel multi index | 1,024 elements | 3,777.5 | 660.8 | 5.72× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,093.0 | 889.5 | 5.73× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 298,761.9 | 52,159.8 | 5.73× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,261.0 | 1,092.8 | 5.73× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,087.7 | 887.7 | 5.73× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,626.8 | 283.8 | 5.73× faster |
| hstack | 3 elements | 920.9 | 160.3 | 5.74× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,430.0 | 945.0 | 5.75× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,119.2 | 541.5 | 5.76× faster |
| mean: empty rows | 576 elements | 4,888.3 | 845.8 | 5.78× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 26,675.0 | 4,612.5 | 5.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,148.8 | 544.0 | 5.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 390.0 | 5.79× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,883.3 | 1,187.8 | 5.80× faster |
| Output reuse: std | 512 × 3, float64 | 15,943.5 | 2,750.0 | 5.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,133.5 | 538.8 | 5.82× faster |
| Array method: mean | 3 elements | 1,413.8 | 242.8 | 5.82× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,163.3 | 542.8 | 5.83× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,270.5 | 560.5 | 5.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,714.0 | 636.5 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 342.2 | 58.6 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 346.9 | 59.4 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 346.9 | 59.4 | 5.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,267.8 | 558.3 | 5.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,281.8 | 559.3 | 5.87× faster |
| Output reuse: stack | 512 × 3, float64 | 5,150.8 | 876.3 | 5.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 952.0 | 161.7 | 5.89× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,300.0 | 4,637.5 | 5.89× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,457.3 | 926.2 | 5.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,748.5 | 296.7 | 5.89× faster |
| 2D vector squared length | pre-existing rows | 413.7 | 70.2 | 5.90× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,234.8 | 547.7 | 5.91× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,755.0 | 47,363.3 | 5.91× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,383.0 | 46,850.1 | 5.92× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,121.8 | 526.0 | 5.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,050.1 | 2,860.0 | 5.96× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 209,620.6 | 35,160.2 | 5.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 288,737.8 | 48,417.1 | 5.96× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,851.5 | 980.8 | 5.97× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 209,700.6 | 35,060.2 | 5.98× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,226.5 | 538.3 | 5.99× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,936.3 | 4,158.5 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,127,345.2 | 354,441.0 | 6.00× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,194.6 | 5,861.0 | 6.00× faster |
| Output reuse: take | 512 × 3, float64 | 2,136.0 | 355.0 | 6.02× faster |
| take | 3 elements | 680.2 | 113.0 | 6.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,606.3 | 598.8 | 6.02× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,470.0 | 244.0 | 6.02× faster |
| coplanar: integer points | 10,000 elements | 75,174.9 | 12,462.3 | 6.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,685.0 | 2,430.0 | 6.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 883.6 | 146.1 | 6.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,050.0 | 1,000.0 | 6.05× faster |
| argmin | 1,024 elements | 1,053.5 | 173.8 | 6.06× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,039.9 | 45,954.3 | 6.07× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,514.1 | 46,001.5 | 6.08× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,791.6 | 11,149.5 | 6.08× faster |
| isclose | 1,024 elements | 10,653.3 | 1,752.0 | 6.08× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 282,134.3 | 46,358.5 | 6.09× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,494.3 | 574.0 | 6.09× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,388.3 | 4,825.5 | 6.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,252.5 | 205.5 | 6.09× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,672.0 | 766.0 | 6.10× faster |
| Arguments: unique options | 512 elements | 17,200.0 | 2,820.0 | 6.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| around | 3 elements | 741.5 | 121.5 | 6.10× faster |
| Output reuse: var | 512 × 3, float64 | 14,515.3 | 2,371.8 | 6.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 285,499.8 | 46,596.6 | 6.13× faster |
| amin | 1,024 elements | 1,089.5 | 177.8 | 6.13× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,265.0 | 2,490.0 | 6.13× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,639.0 | 45,274.3 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,389.5 | 226.6 | 6.13× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,170.0 | 679.2 | 6.14× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,605.8 | 2,052.0 | 6.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,705.0 | 440.0 | 6.15× faster |
| zeros like | 1,024 elements | 1,018.1 | 165.5 | 6.15× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,220,570.4 | 684,461.8 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,365.7 | 545.8 | 6.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,321.5 | 214.0 | 6.18× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 215,040.4 | 34,780.2 | 6.18× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 490.0 | 6.18× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,699.8 | 598.3 | 6.18× faster |
| linspace: retstep=True | 512 samples | 3,280.0 | 530.0 | 6.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,518.4 | 405.5 | 6.21× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 277,712.0 | 44,671.3 | 6.22× faster |
| diagflat | 3 elements | 2,375.8 | 382.0 | 6.22× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,339.3 | 536.8 | 6.22× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,982.5 | 639.5 | 6.23× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,756.3 | 924.2 | 6.23× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,985.1 | 1,120.0 | 6.24× faster |
| squared length | 3 elements | 438.3 | 70.3 | 6.24× faster |
| amax | 1,024 elements | 1,179.4 | 188.8 | 6.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 351.6 | 56.3 | 6.25× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,751.3 | 45,502.0 | 6.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 914.8 | 146.1 | 6.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,351.8 | 693.8 | 6.27× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,189.0 | 189.0 | 6.29× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,842.5 | 769.5 | 6.29× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,101.0 | 333.5 | 6.30× faster |
| ones | 3 elements | 566.6 | 89.9 | 6.30× faster |
| Arguments: var correction | 512 × 3, float64 | 14,560.0 | 2,310.0 | 6.30× faster |
| Arguments: std correction | 512 × 3, float64 | 15,060.0 | 2,380.1 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| expand dims | 1,024 elements | 1,194.0 | 188.5 | 6.33× faster |
| expand dims | 3 elements | 1,200.5 | 189.3 | 6.34× faster |
| Output reuse: amin | 512 × 3, float64 | 8,486.5 | 1,333.3 | 6.37× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,395.3 | 690.5 | 6.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,485.0 | 2,270.0 | 6.38× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 286,608.8 | 44,904.1 | 6.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,170.1 | 2,375.0 | 6.39× faster |
| searchsorted | 3 elements | 664.5 | 104.0 | 6.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,380.0 | 840.0 | 6.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| argsort | 3 elements, non-monotonic | 869.8 | 135.3 | 6.43× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,258.0 | 195.0 | 6.45× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,740.5 | 578.5 | 6.47× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,957.3 | 612.0 | 6.47× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,128.1 | 793.0 | 6.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,335.6 | 514.8 | 6.48× faster |
| linspace | 1,024 elements | 3,292.4 | 505.5 | 6.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,335.1 | 1,120.0 | 6.55× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,135.1 | 782.5 | 6.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,380.0 | 210.0 | 6.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,050.0 | 6.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,216.8 | 489.1 | 6.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 600.0 | 6.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,644.8 | 553.0 | 6.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,086.7 | 42,074.3 | 6.61× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 52,006.3 | 7,858.3 | 6.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 430.0 | 6.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,654.5 | 248.2 | 6.66× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,326.0 | 498.8 | 6.67× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,335.0 | 800.0 | 6.67× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,239.7 | 42,619.6 | 6.69× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,482.8 | 519.5 | 6.70× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 364,645.0 | 54,312.8 | 6.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 365,859.6 | 54,475.0 | 6.72× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,859.3 | 54,166.8 | 6.72× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 278,197.6 | 41,357.0 | 6.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 550.0 | 6.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,036.5 | 53,919.8 | 6.73× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,330.4 | 41,155.3 | 6.74× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,106.5 | 609.2 | 6.74× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,644.6 | 58,708.6 | 6.76× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,178.3 | 468.0 | 6.79× faster |
| ones like | 3 elements | 796.0 | 116.8 | 6.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,157.3 | 463.0 | 6.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| linspace: dtype=int64 | 8 samples | 3,555.0 | 520.0 | 6.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,050.0 | 6.86× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,750.0 | 6.86× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,950.0 | 430.0 | 6.86× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 402,437.4 | 58,632.1 | 6.86× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,289.5 | 623.5 | 6.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,730.1 | 4,030.0 | 6.88× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,688.0 | 245.3 | 6.88× faster |
| random.uniform | 3 elements | 1,449.0 | 209.7 | 6.91× faster |
| isneginf | 3 elements | 855.5 | 123.5 | 6.93× faster |
| unique: return index | 8 elements | 2,845.0 | 410.0 | 6.94× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 21,380.0 | 3,080.0 | 6.94× faster |
| argmax | 3 elements | 772.2 | 111.3 | 6.94× faster |
| Array method: all | 3 elements | 607.0 | 87.4 | 6.94× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,682.3 | 242.2 | 6.94× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,468.8 | 499.0 | 6.95× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 509.5 | 73.2 | 6.96× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,315.8 | 763.2 | 6.97× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,688.8 | 242.2 | 6.97× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,319.3 | 761.4 | 6.99× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,711.5 | 243.5 | 7.03× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 61,360.0 | 8,720.0 | 7.04× faster |
| linspace: dtype=float64 | 512 samples | 3,520.0 | 500.0 | 7.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 501.7 | 71.3 | 7.04× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 209,106.6 | 29,616.3 | 7.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,755.0 | 390.0 | 7.06× faster |
| argmin | 3 elements | 769.3 | 108.7 | 7.07× faster |
| tile | 1,024 elements | 2,313.3 | 326.5 | 7.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,960.0 | 2,390.0 | 7.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,910.0 | 410.0 | 7.10× faster |
| outer | 3 elements | 1,271.5 | 179.0 | 7.10× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,076.5 | 292.3 | 7.11× faster |
| logical and: int64 / int scalar first | 576 elements | 1,180.0 | 165.5 | 7.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,850.0 | 1,100.0 | 7.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,662.9 | 1,348.1 | 7.17× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,979.1 | 28,516.3 | 7.19× faster |
| linspace: dtype=bool | 8 samples | 3,310.0 | 460.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,070.0 | 1,120.0 | 7.21× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,853.3 | 534.8 | 7.21× faster |
| allclose | 1,024 elements | 11,914.3 | 1,651.0 | 7.22× faster |
| linspace: retstep=True | 8 samples | 2,815.1 | 390.0 | 7.22× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 255,640.4 | 35,380.0 | 7.23× faster |
| cumsum | 3 elements | 1,022.8 | 141.0 | 7.25× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,213.0 | 166.7 | 7.27× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,255.5 | 172.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 999.9 | 7.30× faster |
| round | 3 elements | 692.0 | 94.6 | 7.32× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,089.5 | 694.7 | 7.33× faster |
| isposinf | 1,024 elements | 1,596.0 | 217.5 | 7.34× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,516.0 | 478.8 | 7.34× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 255,720.6 | 34,780.0 | 7.35× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,765.5 | 239.5 | 7.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,351.2 | 318.8 | 7.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,220.2 | 164.7 | 7.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,052.5 | 142.0 | 7.41× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,107.0 | 687.7 | 7.43× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,859.0 | 249.5 | 7.45× faster |
| linspace: endpoint=False | 8 samples | 2,610.1 | 350.0 | 7.46× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 792.8 | 106.3 | 7.46× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,800.1 | 3,720.1 | 7.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,186.7 | 425.8 | 7.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,355.0 | 180.0 | 7.53× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,837.0 | 243.0 | 7.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,358.1 | 48,676.8 | 7.59× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,900.0 | 1,700.0 | 7.59× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,730.1 | 3,390.0 | 7.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| sum | 1,024 elements | 1,184.3 | 155.6 | 7.61× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,900,230.0 | 642,501.2 | 7.63× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 83,611.7 | 10,940.5 | 7.64× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,695.3 | 483.0 | 7.65× faster |
| logical and: int64 / int scalar | 576 elements | 1,263.0 | 164.5 | 7.68× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,123.1 | 47,549.5 | 7.72× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,277.0 | 43,939.3 | 7.72× faster |
| zeros like | 3 elements | 731.5 | 94.5 | 7.74× faster |
| Arguments: interp period | 8 elements | 6,010.5 | 775.5 | 7.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 340,720.4 | 43,836.8 | 7.77× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,959.3 | 25,854.5 | 7.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,468,966.2 | 316,220.6 | 7.81× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,786.8 | 228.7 | 7.81× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 42,054.6 | 5,382.0 | 7.81× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,668.4 | 43,277.0 | 7.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,470.1 | 3,380.0 | 7.83× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 191,865.0 | 24,489.0 | 7.83× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,193.1 | 30,115.3 | 7.84× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,656.7 | 43,160.0 | 7.87× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,967.1 | 25,524.5 | 7.87× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 192,947.8 | 24,354.3 | 7.92× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 482.8 | 60.9 | 7.92× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,708.9 | 25,820.5 | 7.93× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,070.1 | 3,410.0 | 7.94× faster |
| indices | 2 × 2 | 1,702.0 | 214.2 | 7.94× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,920.5 | 240.5 | 7.99× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 486.7 | 60.9 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,275.5 | 158.5 | 8.05× faster |
| any | 3 elements | 1,250.8 | 155.3 | 8.06× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 492.2 | 60.9 | 8.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,119.8 | 25,008.3 | 8.08× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 493.0 | 60.9 | 8.09× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,422.5 | 421.8 | 8.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,615.0 | 3,400.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,961.5 | 240.5 | 8.16× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 4,080.0 | 500.0 | 8.16× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,725.5 | 334.0 | 8.16× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,595.1 | 3,380.0 | 8.16× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,435.0 | 3,360.0 | 8.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,627.4 | 28,561.8 | 8.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,185.0 | 1,240.0 | 8.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,125.1 | 1,230.0 | 8.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 851.0 | 103.0 | 8.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 490.6 | 59.4 | 8.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,392.6 | 168.4 | 8.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,020.0 | 1,330.0 | 8.29× faster |
| interp.periodic | 3 elements | 5,549.5 | 669.5 | 8.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,650.0 | 800.0 | 8.31× faster |
| Output reuse: amax | 8 × 3, float64 | 1,288.3 | 154.8 | 8.32× faster |
| cumprod | 3 elements | 1,027.3 | 123.4 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,385.9 | 166.0 | 8.35× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 400.0 | 8.35× faster |
| Output reuse: prod | 8 × 3, float64 | 1,182.3 | 141.0 | 8.38× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,282.8 | 152.8 | 8.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,700.0 | 1,630.0 | 8.40× faster |
| ptp | 3 elements | 1,374.0 | 163.2 | 8.42× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,386.1 | 24,209.8 | 8.44× faster |
| interp.unordered | 1,024 elements | 44,702.8 | 5,290.8 | 8.45× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 503.1 | 59.4 | 8.47× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,514.5 | 178.0 | 8.51× faster |
| Output reuse: logical xor | 8 × 3, float64 | 834.8 | 98.0 | 8.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 750.0 | 8.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,271.8 | 148.5 | 8.56× faster |
| linspace: dtype=float64 | 8 samples | 3,090.0 | 360.0 | 8.58× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 465.7 | 54.3 | 8.59× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 464.0 | 54.0 | 8.59× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,302.9 | 12,065.0 | 8.65× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 40,758.3 | 4,704.0 | 8.66× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,868.7 | 12,322.3 | 8.67× faster |
| 2D vector squared distance | pre-existing rows | 633.2 | 73.0 | 8.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,310.1 | 380.0 | 8.71× faster |
| isposinf | 3 elements | 1,078.0 | 123.7 | 8.71× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,019.9 | 12,042.3 | 8.72× faster |
| Output reuse: round | 8 × 3, float64 | 694.0 | 79.5 | 8.73× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,559.9 | 21,214.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,502.3 | 171.5 | 8.76× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,732.7 | 23,589.8 | 8.76× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,583.6 | 180.5 | 8.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,660.2 | 189.1 | 8.78× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,357.9 | 11,738.5 | 8.81× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,434.1 | 23,230.0 | 8.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.87× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,408.2 | 11,688.5 | 8.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 800.0 | 8.94× faster |
| squared distance | 3 elements | 673.0 | 75.2 | 8.94× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 190,310.7 | 21,262.5 | 8.95× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 191,273.7 | 21,362.0 | 8.95× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 104,291.4 | 11,606.8 | 8.99× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,129.3 | 125.5 | 9.00× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,617.1 | 23,281.8 | 9.00× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,043.3 | 226.0 | 9.04× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,234.6 | 22,184.8 | 9.07× faster |
| var | 1,024 elements | 5,688.8 | 627.0 | 9.07× faster |
| Output reuse: logical or | 8 × 3, float64 | 840.0 | 92.5 | 9.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,688.3 | 22,422.3 | 9.08× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,514.0 | 22,189.5 | 9.13× faster |
| Output reuse: any | 8 × 3, float64 | 1,221.0 | 133.8 | 9.13× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,337.5 | 146.5 | 9.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,751.2 | 22,753.5 | 9.13× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 192,906.9 | 21,126.5 | 9.13× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 205,241.0 | 22,464.8 | 9.14× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 195,105.7 | 21,313.0 | 9.15× faster |
| Output reuse: amin | 8 × 3, float64 | 1,313.8 | 143.5 | 9.16× faster |
| 3D vector squared distance | pre-existing rows | 669.2 | 73.0 | 9.17× faster |
| mean | 1,024 elements | 1,899.5 | 207.0 | 9.18× faster |
| prod | 3 elements | 964.0 | 105.0 | 9.18× faster |
| clip | 3 elements | 1,328.3 | 144.1 | 9.22× faster |
| Output reuse: all | 8 × 3, float64 | 1,215.0 | 131.5 | 9.24× faster |
| roll | 1,024 elements | 4,596.5 | 497.0 | 9.25× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,474.6 | 21,455.0 | 9.25× faster |
| std | 1,024 elements | 6,022.5 | 651.0 | 9.25× faster |
| any | 1,024 elements | 1,380.3 | 149.0 | 9.26× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,598.8 | 172.3 | 9.28× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,957.1 | 22,064.8 | 9.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,510.0 | 270.0 | 9.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,864.2 | 21,992.8 | 9.32× faster |
| squared length | 16,384 values, stepped bool | 5,096.3 | 546.8 | 9.32× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,074.0 | 19,258.8 | 9.40× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,100.0 | 3,080.0 | 9.45× faster |
| cross | 1,024 × 3 | 16,884.0 | 1,785.1 | 9.46× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,370.0 | 250.0 | 9.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,710.0 | 180.0 | 9.50× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,005.7 | 105.3 | 9.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,776.0 | 185.5 | 9.57× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,883.8 | 196.0 | 9.61× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,746.3 | 18,969.0 | 9.69× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,730.0 | 385.0 | 9.69× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,084.1 | 19,049.2 | 9.72× faster |
| 3D vector length (norm) | pre-existing rows | 787.2 | 80.7 | 9.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 142.0 | 9.79× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 5,898.5 | 601.0 | 9.81× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,851.8 | 596.0 | 9.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,217.3 | 122.5 | 9.94× faster |
| 2D vector length (norm) | pre-existing rows | 794.9 | 79.3 | 10.02× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,864.0 | 583.5 | 10.05× faster |
| amax | 3 elements | 979.2 | 97.1 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,078.5 | 596.5 | 10.19× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 220,660.6 | 21,600.0 | 10.22× faster |
| linalg.norm | 3 elements | 797.7 | 77.9 | 10.24× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 221,680.4 | 21,600.2 | 10.26× faster |
| 2D vector distance | pre-existing rows | 1,082.3 | 104.3 | 10.38× faster |
| Arguments: randint dtype | 8 Boolean elements | 3,422.8 | 329.3 | 10.40× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,708.3 | 164.2 | 10.40× faster |
| sum | 3 elements | 966.2 | 92.7 | 10.42× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,327.7 | 127.3 | 10.43× faster |
| 3D vector distance | pre-existing rows | 1,087.3 | 104.2 | 10.44× faster |
| Output reuse: take | 8 × 3, float64 | 1,062.2 | 101.7 | 10.44× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,652.8 | 1,879.3 | 10.46× faster |
| amin | 3 elements | 952.0 | 90.8 | 10.49× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 215,386.4 | 20,420.0 | 10.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,675.0 | 820.0 | 10.58× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,441.0 | 230.5 | 10.59× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,192.6 | 207.0 | 10.59× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,203.5 | 207.8 | 10.60× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 218,005.9 | 20,521.0 | 10.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| distance | 3 elements | 1,105.2 | 103.5 | 10.68× faster |
| Output reuse: isneginf | 8 × 3, float64 | 765.0 | 71.5 | 10.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,638.3 | 152.7 | 10.73× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 250,703.5 | 23,231.0 | 10.79× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,180.1 | 18,009.8 | 10.84× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 33,660.0 | 3,100.0 | 10.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 185.0 | 10.86× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,766.8 | 160.8 | 10.99× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 248,528.7 | 22,497.0 | 11.05× faster |
| Arguments: size axis | 512 × 3, float64 | 1,770.0 | 160.0 | 11.06× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 192,429.9 | 17,368.3 | 11.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,650.0 | 600.0 | 11.08× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,107.2 | 17,012.3 | 11.12× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,251.0 | 202.5 | 11.12× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,477.0 | 582.0 | 11.13× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,865.8 | 17,679.0 | 11.14× faster |
| determinant | 3 × 3 | 1,573.3 | 140.3 | 11.21× faster |
| fabs | 1,024 elements | 2,280.3 | 203.3 | 11.22× faster |
| Output reuse: any | 512 × 3, float64 | 4,875.5 | 433.7 | 11.24× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,170.9 | 16,516.8 | 11.27× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,458.7 | 16,608.0 | 11.29× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,910.1 | 1,230.0 | 11.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,896.5 | 1,665.0 | 11.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 100,040.2 | 8,740.0 | 11.45× faster |
| random.randint | 3 elements | 2,944.3 | 254.0 | 11.59× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,705.8 | 146.7 | 11.62× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 191,187.3 | 16,444.8 | 11.63× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,232.5 | 105.8 | 11.65× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,046.0 | 596.5 | 11.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| mean | 3 elements | 1,683.3 | 141.7 | 11.87× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,150.0 | 600.0 | 11.92× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 272,160.6 | 22,800.0 | 11.94× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 92,347.4 | 7,728.5 | 11.95× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 189,811.1 | 15,763.3 | 12.04× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 261,080.4 | 21,580.2 | 12.10× faster |
| all | 3 elements | 1,205.8 | 99.0 | 12.18× faster |
| linalg.det | 3 × 3 | 1,607.8 | 131.2 | 12.26× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 237,425.1 | 19,246.3 | 12.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,766.8 | 141.0 | 12.53× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,456.0 | 116.0 | 12.55× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,295.1 | 1,055.0 | 12.60× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 232,811.6 | 18,469.0 | 12.61× faster |
| nansum | 1,024 elements, finite/NaN | 4,453.0 | 353.3 | 12.61× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,945.8 | 233.5 | 12.62× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,962.3 | 154.0 | 12.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 229,881.7 | 17,985.3 | 12.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,082.0 | 162.9 | 12.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,000.4 | 17,777.3 | 12.83× faster |
| linspace | 3 elements | 2,502.0 | 195.0 | 12.83× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 113,153.4 | 8,719.8 | 12.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,334.5 | 101.7 | 13.12× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,160.3 | 164.5 | 13.13× faster |
| argwhere | 3 elements | 1,592.0 | 119.8 | 13.28× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,535.0 | 2,140.0 | 13.33× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,170.2 | 387.7 | 13.33× faster |
| Arguments: size axis | 8 × 3, float64 | 1,707.0 | 128.0 | 13.34× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 198,728.1 | 14,819.3 | 13.41× faster |
| unique: return counts | 8 elements | 5,125.0 | 380.0 | 13.49× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 93,067.0 | 6,900.0 | 13.49× faster |
| normalize | 3 elements | 1,213.5 | 89.4 | 13.57× faster |
| Output reuse: isposinf | 8 × 3, float64 | 974.0 | 71.7 | 13.57× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,492.1 | 12,583.5 | 13.95× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 93,133.7 | 6,633.3 | 14.04× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,270.1 | 2,080.0 | 14.07× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 176,535.1 | 12,531.0 | 14.09× faster |
| 3D vector normalization | pre-existing rows | 1,285.6 | 90.6 | 14.19× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 197,496.6 | 13,886.5 | 14.22× faster |
| tile | 3 elements | 2,010.5 | 141.3 | 14.23× faster |
| roll | 3 elements | 4,513.0 | 317.0 | 14.24× faster |
| 2D vector normalization | pre-existing rows | 1,341.9 | 94.2 | 14.24× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,566.2 | 12,492.0 | 14.29× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,329.8 | 12,473.7 | 14.30× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,150.0 | 220.0 | 14.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,651.6 | 184.4 | 14.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 93,900.0 | 6,500.0 | 14.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,323.8 | 160.6 | 14.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,778.6 | 13,571.8 | 14.50× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,756.5 | 13,628.3 | 14.58× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,475.0 | 580.0 | 14.61× faster |
| Output reuse: mean | 8 × 3, float64 | 2,313.3 | 158.0 | 14.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,317.0 | 13,351.5 | 14.70× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 15,372.7 | 1,045.5 | 14.70× faster |
| Output reuse: var | 8 × 3, float64 | 5,160.0 | 350.5 | 14.72× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 15,400.0 | 1,045.5 | 14.73× faster |
| Output reuse: all | 512 × 3, float64 | 5,822.0 | 394.0 | 14.78× faster |
| Output reuse: std | 8 × 3, float64 | 5,819.3 | 393.3 | 14.80× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 202,371.1 | 13,620.3 | 14.86× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 204,732.2 | 13,779.0 | 14.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,705.0 | 2,200.0 | 14.87× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 15,345.5 | 1,027.3 | 14.94× faster |
| random.seed | seed value | 1,417.5 | 94.7 | 14.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,414.1 | 160.9 | 15.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,845.0 | 2,120.0 | 15.02× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,220.3 | 13,054.3 | 15.03× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 210,618.4 | 13,968.3 | 15.08× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 15,491.0 | 1,027.3 | 15.08× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,805.6 | 3,831.0 | 15.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 196,467.0 | 12,988.8 | 15.13× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,304.3 | 12,910.3 | 15.13× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,017.7 | 12,874.5 | 15.15× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,307.6 | 12,007.5 | 15.35× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,484.1 | 12,330.5 | 15.37× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,494.6 | 12,139.0 | 15.45× faster |
| nanmin | 3 elements, finite/NaN | 1,654.5 | 106.7 | 15.50× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 93,000.3 | 6,000.0 | 15.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,020.3 | 194.8 | 15.51× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,150.0 | 590.0 | 15.51× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,544.9 | 11,765.8 | 15.60× faster |
| nanmax | 3 elements, finite/NaN | 1,668.8 | 106.8 | 15.63× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,535.8 | 11,790.3 | 15.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 216,680.6 | 13,839.8 | 15.66× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,805.9 | 13,907.0 | 15.66× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,032.8 | 511.7 | 15.70× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 181,820.8 | 11,433.5 | 15.90× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,751.3 | 109.7 | 15.96× faster |
| Array protocol: contains | 3 int64 elements | 1,036.4 | 64.6 | 16.04× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 197,618.5 | 12,243.3 | 16.14× faster |
| Arguments: unique equal nan | 8 elements | 5,029.3 | 309.5 | 16.25× faster |
| sum | 128 values, packed bool | 1,324.8 | 81.5 | 16.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,082.3 | 11,241.3 | 16.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,641.4 | 11,318.5 | 16.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 193,704.2 | 11,340.3 | 17.08× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,905.0 | 1,630.1 | 17.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,685.0 | 1,670.0 | 17.18× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,865.8 | 166.5 | 17.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,606.8 | 322.5 | 17.39× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,080.0 | 1,670.0 | 17.41× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 16,670.1 | 950.0 | 17.55× faster |
| Arguments: unique options | 8 elements | 9,226.3 | 522.8 | 17.65× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 227,353.8 | 12,774.3 | 17.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,420.1 | 1,630.0 | 18.05× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,679.0 | 148.3 | 18.07× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,850.1 | 1,420.0 | 18.20× faster |
| unique | 1,024 elements | 8,362.2 | 454.0 | 18.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,145.1 | 1,400.0 | 18.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,591.3 | 299.0 | 18.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,638.5 | 298.0 | 18.92× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,380.8 | 282.0 | 19.08× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,307.0 | 840.7 | 19.40× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,460.1 | 1,360.0 | 19.46× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,935.1 | 1,370.0 | 19.66× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,711.5 | 187.5 | 19.79× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 196,472.7 | 9,908.3 | 19.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,988.5 | 302.0 | 19.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 198,951.7 | 9,839.8 | 20.22× faster |
| nansum | 3 elements, finite/NaN | 2,365.8 | 113.7 | 20.80× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 15,395.0 | 730.0 | 21.09× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,699.3 | 601.3 | 21.12× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,983.3 | 188.0 | 21.19× faster |
| unique: return counts | 512 elements | 7,240.0 | 340.0 | 21.29× faster |
| Arguments: std correction | 8 × 3, float64 | 5,943.3 | 278.0 | 21.38× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,321.0 | 468.5 | 24.16× faster |
| coplanar: integer points | 576 elements | 20,663.8 | 819.3 | 25.22× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,530.5 | 890.2 | 25.31× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,551.3 | 453.7 | 25.46× faster |
| unique | 3 elements | 5,000.0 | 186.7 | 26.78× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,559.0 | 319.0 | 26.83× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,518.8 | 315.5 | 27.00× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,237.5 | 962.5 | 28.30× faster |
| unique: axis=0, return counts | 512 × 2 | 134,355.3 | 4,300.1 | 31.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,245.3 | 4,735.0 | 31.31× faster |
| unique: axis=0, return index | 8 × 2 | 16,245.0 | 500.0 | 32.49× faster |
| sum | 16,384 values, packed bool | 7,979.3 | 243.8 | 32.74× faster |
| std | 3 elements | 5,132.5 | 155.8 | 32.95× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,430.0 | 680.0 | 32.99× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,700.4 | 5,630.1 | 33.34× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,892.3 | 293.5 | 33.70× faster |
| isclose | 3 elements | 8,878.0 | 252.3 | 35.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,373.3 | 577.8 | 35.26× faster |
| unique: axis=0, return counts | 8 × 2 | 18,410.0 | 520.0 | 35.40× faster |
| unique: axis=0, return index | 512 × 2 | 140,200.3 | 3,865.0 | 36.27× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 71,932.8 | 1,826.2 | 39.39× faster |
| var | 3 elements | 4,822.8 | 121.5 | 39.69× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,914.0 | 219.5 | 45.17× faster |
| Arguments: allclose atol | 8 × 3, float64 | 10,136.5 | 221.3 | 45.81× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,754.0 | 178.5 | 60.25× faster |
| allclose | 3 elements | 9,532.0 | 150.2 | 63.44× faster |
| 3D vector cross product | pre-existing rows | 11,160.0 | 93.2 | 119.75× faster |
| cross | 3 elements | 11,190.5 | 93.2 | 120.09× faster |
| Array protocol: repr | 3 int64 elements | 13,090.5 | 107.4 | 121.89× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,247.8 | 165.5 | 128.39× faster |
| coplanar | 4 points | 14,260.0 | 55.0 | 259.27× faster |
| coplanar | 1,024 points | 708,024.1 | 981.5 | 721.37× faster |
| get vector math | Python setting | — | 54.5 | — |
| set vector math | Python setting | — | 56.3 | — |
| vector math | Python setting | — | 1,034.2 | — |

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

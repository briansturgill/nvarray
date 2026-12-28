# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-28 14:04 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4812/5042**
Output reuse at or above 2.0× NumPy: **878/1372**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.53× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,100.0 | 58,200.0 | 2.00× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,420.0 | 55,320.0 | 1.88× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 45,300.0 | 83,366.7 | 1.84× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,880.0 | 48,900.0 | 1.82× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,240.0 | 48,800.0 | 1.79× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 45,600.0 | 80,933.3 | 1.77× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,820.0 | 35,420.0 | 1.62× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,280.0 | 34,220.0 | 1.61× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 40,140.3 | 64,394.0 | 1.60× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,320.0 | 34,200.0 | 1.60× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 144,066.7 | 229,333.3 | 1.59× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,920.0 | 34,820.0 | 1.59× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,800.0 | 34,360.0 | 1.58× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 11,087.5 | 17,475.0 | 1.58× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 10,925.0 | 17,180.0 | 1.57× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 147,580.0 | 231,640.0 | 1.57× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,060.0 | 17,315.0 | 1.57× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,900.0 | 34,280.0 | 1.57× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 148,033.3 | 230,000.0 | 1.55× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,966.7 | 236,066.7 | 1.55× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 149,266.7 | 228,133.3 | 1.53× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,340.0 | 37,160.0 | 1.53× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 151,866.7 | 231,300.0 | 1.52× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 465.0 | 708.0 | 1.52× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,580.0 | 35,900.0 | 1.52× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,660.0 | 37,420.0 | 1.52× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,440.0 | 35,540.0 | 1.52× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 152,700.0 | 231,066.7 | 1.51× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,200.0 | 36,080.0 | 1.49× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,240.0 | 31,500.0 | 1.48× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 480.0 | 710.0 | 1.48× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,960.0 | 35,420.0 | 1.48× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,360.0 | 31,420.0 | 1.47× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 12,025.0 | 17,687.5 | 1.47× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,580.0 | 31,580.0 | 1.46× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,620.0 | 31,620.0 | 1.46× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,940.0 | 32,060.0 | 1.46× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,580.0 | 31,320.0 | 1.45× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,460.0 | 35,320.0 | 1.44× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,860.0 | 31,460.0 | 1.44× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 45,066.7 | 64,800.0 | 1.44× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,920.0 | 31,500.0 | 1.44× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,100.0 | 36,000.0 | 1.43× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 45,666.7 | 65,033.3 | 1.42× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 420,297.5 | 591,466.5 | 1.41× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,580.0 | 35,780.0 | 1.40× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,600.0 | 32,960.0 | 1.40× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,140.0 | 35,000.0 | 1.39× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,736.4 | 12,118.2 | 1.39× slower |
| interp **NumPy wins** | 1,024 elements | 8,524.0 | 11,811.3 | 1.39× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,860.0 | 32,720.0 | 1.37× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 19,367.7 | 26,543.2 | 1.37× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 9,045.5 | 12,354.5 | 1.37× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 8,756.5 | 11,917.0 | 1.36× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 436,313.2 | 590,008.8 | 1.35× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,628.2 | 8,863.5 | 1.34× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,840.0 | 37,080.0 | 1.33× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,560.0 | 32,660.0 | 1.33× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,180.0 | 37,360.0 | 1.33× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,640.0 | 33,740.0 | 1.32× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,786.2 | 8,884.5 | 1.31× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 52.1 | 68.2 | 1.31× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,780.0 | 24,420.0 | 1.30× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,720.0 | 35,980.0 | 1.30× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 6,594.8 | 8,518.0 | 1.29× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,740.0 | 35,800.0 | 1.29× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,040.0 | 37,360.0 | 1.29× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 52.4 | 67.2 | 1.28× slower |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 27,977.8 | 35,806.6 | 1.28× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 6,699.7 | 8,550.8 | 1.28× slower |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 26,329.1 | 33,393.7 | 1.27× slower |
| Column-major output: logical or **NumPy wins** | 99 × 331, float64, transposed | 26,762.1 | 33,594.2 | 1.26× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,040.0 | 23,840.0 | 1.25× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,100.0 | 32,380.0 | 1.24× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 18,960.0 | 23,460.0 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,760.0 | 36,780.0 | 1.24× slower |
| Column-major output: logical or **NumPy wins** | 128 × 256, float64, transposed | 26,372.7 | 32,498.2 | 1.23× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,480.0 | 33,760.0 | 1.23× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,340.0 | 34,320.0 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,000.0 | 32,600.0 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,600.0 | 33,280.0 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,720.0 | 34,620.0 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,460.0 | 27,000.0 | 1.20× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 3,637.0 | 4,347.0 | 1.20× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 11,250.0 | 13,287.5 | 1.18× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,120.0 | 25,860.0 | 1.17× slower |
| stack: rank 2, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 | 11,475.0 | 13,400.0 | 1.17× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,740.0 | 23,000.0 | 1.17× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,120.0 | 26,620.0 | 1.15× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,240.0 | 22,100.0 | 1.15× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,340.0 | 3,835.0 | 1.15× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,300.0 | 25,460.0 | 1.14× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,980.0 | 26,200.0 | 1.14× slower |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 2 × 3 × 3 | 148,681.0 | 168,137.5 | 1.13× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 14,537.0 | 16,275.7 | 1.12× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,260.0 | 21,420.0 | 1.11× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,120.0 | 24,600.0 | 1.11× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,200.0 | 25,800.0 | 1.11× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,000.0 | 39,860.0 | 1.11× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,400.0 | 24,700.0 | 1.10× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,300.0 | 30,080.0 | 1.10× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,940.0 | 24,160.0 | 1.10× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,200.0 | 25,500.0 | 1.10× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,240.0 | 24,320.0 | 1.09× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,260.0 | 24,340.0 | 1.09× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,400.0 | 21,180.0 | 1.09× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,060.0 | 27,340.0 | 1.09× slower |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 3 × 3 | 77,767.0 | 84,830.0 | 1.09× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 9,688.0 | 10,564.5 | 1.09× slower |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 32,561.0 | 35,506.6 | 1.09× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,460.0 | 25,580.0 | 1.09× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 27,300.0 | 29,680.0 | 1.09× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 9,773.5 | 10,625.0 | 1.09× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,200.0 | 28,480.0 | 1.09× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 51,800.0 | 56,266.7 | 1.09× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,727.3 | 9,472.7 | 1.09× slower |
| bincount **NumPy wins** | 1,024 elements | 1,554.2 | 1,686.8 | 1.09× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,491.7 | 5,954.2 | 1.08× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,770.0 | 4,075.0 | 1.08× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 53,400.0 | 57,700.0 | 1.08× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,440.0 | 23,140.0 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 40,000.0 | 43,120.0 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,320.0 | 31,600.0 | 1.08× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 3 × 5 | 8,945.5 | 9,627.3 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 139,233.3 | 149,833.3 | 1.08× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,680.0 | 25,480.0 | 1.08× slower |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 31,964.2 | 34,377.9 | 1.08× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 2,096.7 | 2,254.3 | 1.08× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 51,166.7 | 55,000.0 | 1.07× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,300.0 | 23,940.0 | 1.07× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 31,391.2 | 33,637.6 | 1.07× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 35,060.0 | 37,560.0 | 1.07× slower |
| stack: rank 1, bool, inner step, axis=0 **NumPy wins** | 4,097 elements | 5,620.8 | 6,004.2 | 1.07× slower |
| stack: rank 3, int64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 53,533.3 | 57,166.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 142,200.0 | 151,733.3 | 1.07× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,640.0 | 24,140.0 | 1.07× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,790.0 | 4,030.0 | 1.06× slower |
| Column-major output: logical and **NumPy wins** | 99 × 331, float64, transposed | 30,975.1 | 32,895.7 | 1.06× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,260.0 | 23,640.0 | 1.06× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 39,040.0 | 41,460.0 | 1.06× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 39,800.0 | 42,260.0 | 1.06× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 78,040.0 | 82,760.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 142,133.3 | 150,633.3 | 1.06× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 1,355.3 | 1,436.2 | 1.06× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 2,130.2 | 2,255.8 | 1.06× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 42,340.0 | 44,820.0 | 1.06× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,389.5 | 12,031.6 | 1.06× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,459.3 | 7,879.5 | 1.06× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,040.0 | 23,280.0 | 1.06× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 2,195.1 | 2,317.8 | 1.06× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,450.0 | 14,200.0 | 1.06× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,491.2 | 8,961.5 | 1.06× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 41,080.0 | 43,240.0 | 1.05× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,928.2 | 23,064.5 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,900.0 | 29,340.0 | 1.05× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,840.0 | 24,000.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 146,700.0 | 154,033.3 | 1.05× slower |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 2 × 3 × 3 | 160,392.5 | 168,377.0 | 1.05× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 73,000.0 | 76,560.0 | 1.05× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,725.5 | 7,043.5 | 1.05× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,560.0 | 28,860.0 | 1.05× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 14,059.0 | 14,717.5 | 1.05× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 412,348.5 | 431,374.0 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 38,420.0 | 40,180.0 | 1.05× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 854,565.5 | 893,087.5 | 1.05× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,540.0 | 26,680.0 | 1.04× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,340.0 | 27,500.0 | 1.04× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,520.0 | 27,680.0 | 1.04× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 34,780.0 | 36,300.0 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 47,533.3 | 49,566.7 | 1.04× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 68,320.0 | 71,240.0 | 1.04× slower |
| unique **NumPy wins** | 1,024 elements | 12,780.0 | 13,317.5 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 47,666.7 | 49,500.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 14,200.0 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 35,420.0 | 36,680.0 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 48,900.0 | 50,566.7 | 1.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 27,820.0 | 28,740.0 | 1.03× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,220.0 | 27,080.0 | 1.03× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,100.0 | 19,700.0 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 865,075.8 | 891,842.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 51,800.0 | 53,400.0 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 863,611.7 | 889,878.0 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,600.0 | 26,360.0 | 1.03× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 652,940.0 | 671,760.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 85.0 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 26,100.0 | 26,800.0 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,440.0 | 28,140.0 | 1.03× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,800.0 | 20,300.0 | 1.03× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 75,180.0 | 77,060.0 | 1.03× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 34,820.0 | 35,680.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 49,533.3 | 50,733.3 | 1.02× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 419,839.7 | 429,255.0 | 1.02× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 79,380.0 | 81,100.0 | 1.02× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 84,980.0 | 86,800.0 | 1.02× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 37,720.0 | 38,500.0 | 1.02× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 26,300.0 | 26,840.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 230.8 | 235.3 | 1.02× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 79,360.0 | 80,860.0 | 1.02× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,900.0 | 36,560.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.0 | 83.5 | 1.02× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 851,433.5 | 866,840.2 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 83.5 | 85.0 | 1.02× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 767.0 | 780.8 | 1.02× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,420.0 | 21,800.0 | 1.02× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,000.0 | 23,400.0 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,140.0 | 26,580.0 | 1.02× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 19,128.6 | 19,442.9 | 1.02× slower |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 3 × 3 | 83,723.5 | 85,098.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.5 | 83.8 | 1.02× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 19,114.3 | 19,400.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,900.0 | 14,100.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 19,114.3 | 19,385.7 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 83,420.0 | 84,580.0 | 1.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 42,540.0 | 43,080.0 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 24,100.0 | 24,400.0 | 1.01× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 37,960.0 | 38,420.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 19,200.0 | 19,414.3 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 37,160.0 | 37,560.0 | 1.01× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 175,214.2 | 176,904.8 | 1.01× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 39,680.0 | 40,020.0 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 67,780.0 | 68,240.0 | 1.01× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 13,204.0 | 13,292.0 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 68,000.0 | 68,420.0 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 43,600.0 | 43,820.0 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,960.0 | 29,100.0 | 1.00× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,720.0 | 26,840.0 | 1.00× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,160.0 | 26,260.0 | 1.00× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 131,738.2 | 132,157.7 | 1.00× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,440.0 | 35,500.0 | 1.00× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,680.0 | 27,700.0 | 1.00× slower |
| exp | 1,024 elements | 5,234.5 | 5,233.0 | 1.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,167.6 | 3,162.1 | 1.00× faster |
| arcsin | 1,024 elements | 6,708.5 | 6,691.3 | 1.00× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,335.0 | 9,310.0 | 1.00× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 36,440.0 | 36,320.0 | 1.00× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,680.0 | 23,580.0 | 1.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 72,000.0 | 71,660.0 | 1.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,400.0 | 20,300.0 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,800.0 | 19,700.0 | 1.01× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 23,220.0 | 23,100.0 | 1.01× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 30,420.0 | 30,240.0 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 13,172.0 | 13,094.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 27,756.0 | 27,577.2 | 1.01× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 42,680.0 | 42,400.0 | 1.01× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 10,074.2 | 9,994.5 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 36,120.0 | 35,820.0 | 1.01× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 26,040.0 | 25,820.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 49.5 | 49.0 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 27,280.0 | 27,000.0 | 1.01× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 20,940.0 | 20,720.0 | 1.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,450.0 | 26,150.0 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 28,820.0 | 28,460.0 | 1.01× faster |
| Contour: minimum identical | 10,000 elements | 2,710.0 | 2,675.0 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 23,100.0 | 22,800.0 | 1.01× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,459.0 | 14,270.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 14,700.0 | 1.01× faster |
| arcsinh | 1,024 elements | 18,723.5 | 18,461.3 | 1.01× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,324.5 | 26,929.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,400.0 | 26,000.0 | 1.02× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 24,446.3 | 24,057.5 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,460.0 | 25,040.0 | 1.02× faster |
| tan | 1,024 elements | 5,916.8 | 5,802.3 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,600.0 | 19,200.0 | 1.02× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,164.0 | 7,996.7 | 1.02× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 127,270.7 | 124,660.5 | 1.02× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 27,380.0 | 26,800.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,800.0 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 41,340.0 | 40,460.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 27,120.0 | 26,507.0 | 1.02× faster |
| arccos | 1,024 elements | 6,340.9 | 6,195.7 | 1.02× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,386.5 | 12,098.0 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 10,372.5 | 10,112.3 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,530.7 | 12,207.5 | 1.03× faster |
| power | 1,024 elements | 17,201.5 | 16,728.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,400.0 | 14,000.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 10,200.0 | 1.03× faster |
| pow | 1,024 elements | 17,121.5 | 16,623.5 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 44,600.0 | 43,280.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 97.1 | 94.1 | 1.03× faster |
| arctan2 | 1,024 elements | 13,026.5 | 12,630.5 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 12,976.0 | 12,578.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 29,320.0 | 28,400.0 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 71,700.0 | 69,420.0 | 1.03× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 39,660.0 | 38,380.0 | 1.03× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 15,027.0 | 14,537.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,266.7 | 7,023.8 | 1.03× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,010.0 | 12,570.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,914.5 | 81,017.5 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 50.6 | 48.8 | 1.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,194.9 | 3,084.0 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 20,036.5 | 19,334.0 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 66,720.0 | 64,380.0 | 1.04× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,633.5 | 14,117.5 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 31,080.0 | 29,980.0 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 70,440.0 | 67,860.0 | 1.04× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 810.0 | 780.0 | 1.04× faster |
| arctan | 1,024 elements | 5,876.2 | 5,658.3 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,450.0 | 18,700.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,311.7 | 5,099.5 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,100.0 | 26,000.0 | 1.04× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 78,060.0 | 74,880.0 | 1.04× faster |
| log | 1,024 elements | 5,385.5 | 5,163.8 | 1.04× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 20,438.7 | 19,583.2 | 1.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,157.1 | 6,857.1 | 1.04× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,142.0 | 3,010.0 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,200.0 | 1.05× faster |
| log1p | 1,024 elements | 7,595.3 | 7,262.8 | 1.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,038.1 | 6,723.8 | 1.05× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 58,000.0 | 55,400.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 14,700.0 | 1.05× faster |
| sin out **Below 2.0×** | 512 elements | 2,840.0 | 2,710.0 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,110.0 | 10,600.5 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 18,300.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 6,885.7 | 6,561.9 | 1.05× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 13,642.0 | 12,992.0 | 1.05× faster |
| sinh | 1,024 elements | 8,666.5 | 8,248.2 | 1.05× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 477.7 | 454.0 | 1.05× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 38,920.0 | 36,980.0 | 1.05× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,345,380.0 | 5,074,720.0 | 1.05× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,598.5 | 13,859.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,600.0 | 14,800.0 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,296.0 | 12,602.0 | 1.06× faster |
| isclose | 128 × 128, strided int64, broadcast column | 80,662.0 | 76,427.5 | 1.06× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,366.0 | 12,664.0 | 1.06× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 58,600.0 | 55,500.0 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,010.0 | 12,310.0 | 1.06× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 37,460.0 | 35,440.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,700.0 | 13,900.0 | 1.06× faster |
| expm1 | 1,024 elements | 6,372.5 | 6,025.0 | 1.06× faster |
| log10 | 1,024 elements | 5,699.0 | 5,385.8 | 1.06× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 4,059.0 | 3,834.0 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 42,220.0 | 39,860.0 | 1.06× faster |
| log2 | 1,024 elements | 8,785.7 | 8,284.0 | 1.06× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 13,228.0 | 12,470.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 14,600.0 | 1.06× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 13,616.0 | 12,824.0 | 1.06× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,590.0 | 9,972.0 | 1.06× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 10,072.0 | 9,484.0 | 1.06× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,656.5 | 3,439.6 | 1.06× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,012.3 | 62,998.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,000.0 | 18,800.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 9,300.0 | 1.06× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 10,354.0 | 9,726.0 | 1.06× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 58,800.0 | 55,200.0 | 1.07× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 17,782.5 | 16,688.2 | 1.07× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 11,998.0 | 11,258.5 | 1.07× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 84,493.0 | 79,231.0 | 1.07× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,598.0 | 12,748.0 | 1.07× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 13,428.0 | 12,586.0 | 1.07× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 41,209.9 | 38,598.7 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 85,460.0 | 79,980.0 | 1.07× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 4,123.0 | 3,854.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,808.3 | 70,702.8 | 1.07× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,166.7 | 18,800.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 129.0 | 120.2 | 1.07× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,280.0 | 9,582.0 | 1.07× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 13,932.0 | 12,974.0 | 1.07× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 46,040.0 | 42,840.0 | 1.07× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,156.0 | 9,432.0 | 1.08× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 13,702.0 | 12,716.0 | 1.08× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,070.2 | 9,340.2 | 1.08× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 60,433.3 | 56,000.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 59,933.3 | 55,500.0 | 1.08× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,758,080.0 | 9,948,580.0 | 1.08× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 13,630.0 | 12,604.0 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 20,984.8 | 19,401.2 | 1.08× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 766.5 | 708.5 | 1.08× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 61,000.0 | 56,366.7 | 1.08× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,962.5 | 4,585.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 71,333.3 | 65,900.0 | 1.08× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 795.5 | 734.0 | 1.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,654.7 | 4,289.5 | 1.09× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,270.0 | 9,464.0 | 1.09× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,286.0 | 9,474.0 | 1.09× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 21,356.6 | 19,654.3 | 1.09× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,468.0 | 9,632.0 | 1.09× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 43,560.0 | 40,080.0 | 1.09× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 13,528.0 | 12,434.0 | 1.09× faster |
| Contour: minimum identical | 16,384 elements | 4,941.7 | 4,541.7 | 1.09× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 10,600.0 | 9,736.0 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 77,700.0 | 71,300.0 | 1.09× faster |
| Array method: transpose | 3 elements | 251.5 | 230.5 | 1.09× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 17,257.0 | 15,810.3 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 61,533.3 | 56,366.7 | 1.09× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,446.0 | 9,564.0 | 1.09× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 7,826.5 | 7,160.0 | 1.09× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,420.0 | 9,518.0 | 1.09× faster |
| Array method: tolist | 3 elements | 123.0 | 112.3 | 1.10× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 13,684.0 | 12,482.0 | 1.10× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,510.0 | 9,584.0 | 1.10× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 61,166.7 | 55,766.7 | 1.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,300.0 | 10,300.0 | 1.10× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 23,000.0 | 20,960.0 | 1.10× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,730.0 | 12,512.0 | 1.10× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,816.0 | 12,584.0 | 1.10× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 824.0 | 750.5 | 1.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,974.3 | 6,347.0 | 1.10× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 18,181.8 | 16,545.3 | 1.10× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,500.0 | 9,554.0 | 1.10× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 61,133.3 | 55,600.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 10,408.0 | 9,454.0 | 1.10× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 14,296.7 | 12,979.2 | 1.10× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,746.0 | 12,472.0 | 1.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 11,116.7 | 10,077.7 | 1.10× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 269.2 | 244.0 | 1.10× faster |
| cos | 1,024 elements | 4,068.7 | 3,685.0 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,724.6 | 4,274.2 | 1.11× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,476.0 | 9,476.0 | 1.11× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,076.7 | 18,152.5 | 1.11× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 13,780.0 | 12,446.0 | 1.11× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,678.0 | 9,634.0 | 1.11× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 13,620.0 | 12,280.0 | 1.11× faster |
| sin | 1,024 elements | 4,082.5 | 3,680.4 | 1.11× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 31,900.0 | 28,733.3 | 1.11× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 57,633.3 | 51,900.0 | 1.11× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,517,880.0 | 4,967,960.0 | 1.11× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 801.0 | 721.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,538.0 | 9,484.0 | 1.11× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 32,592.0 | 29,301.3 | 1.11× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,808.0 | 9,716.0 | 1.11× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 11,943.0 | 10,727.5 | 1.11× faster |
| hypot | 1,024 elements | 5,139.0 | 4,613.3 | 1.11× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 61,066.7 | 54,800.0 | 1.11× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 30,833.3 | 27,666.7 | 1.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,633.3 | 40,033.3 | 1.11× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 62,266.7 | 55,833.3 | 1.12× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,252,020.0 | 10,086,340.0 | 1.12× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,333.3 | 40,633.3 | 1.12× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 10,646.0 | 9,538.0 | 1.12× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 814.5 | 729.0 | 1.12× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 14,132.0 | 12,646.0 | 1.12× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 750.5 | 671.5 | 1.12× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 61,433.3 | 54,933.3 | 1.12× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 47,200.0 | 42,200.0 | 1.12× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,999.2 | 6,255.0 | 1.12× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,996.0 | 12,498.0 | 1.12× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 46,033.3 | 41,100.0 | 1.12× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 13,756.0 | 12,274.0 | 1.12× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,080.0 | 12,556.0 | 1.12× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 46,200.0 | 41,166.7 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,191.8 | 5,514.1 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 20,513.3 | 18,267.6 | 1.12× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 45,233.3 | 40,266.7 | 1.12× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 45,800.0 | 40,766.7 | 1.12× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,666.7 | 40,633.3 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 20,707.4 | 18,424.6 | 1.12× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 9,483.7 | 8,435.0 | 1.12× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 14,050.0 | 12,494.0 | 1.12× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 793.0 | 705.0 | 1.12× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 13,362.5 | 11,875.0 | 1.13× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 58,566.7 | 52,033.3 | 1.13× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 7,028.3 | 6,242.2 | 1.13× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,326.0 | 2,954.0 | 1.13× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 13,387.5 | 11,887.5 | 1.13× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 42,280.0 | 37,540.0 | 1.13× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 102,433.3 | 90,900.0 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,600.0 | 9,400.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 30,000.0 | 26,600.0 | 1.13× faster |
| sort | 64 × 64, bool, strided axis 0 | 23,952.5 | 21,235.8 | 1.13× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 827.0 | 732.5 | 1.13× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 846.5 | 749.5 | 1.13× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 757.0 | 669.0 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,395.7 | 9,185.7 | 1.13× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,956.0 | 9,680.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 199.5 | 176.2 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 21,505.9 | 18,989.5 | 1.13× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 11,026.0 | 9,734.0 | 1.13× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 30,700.0 | 27,066.7 | 1.13× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 47,200.0 | 41,600.0 | 1.13× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 142,033.3 | 125,000.0 | 1.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,260.2 | 5,509.4 | 1.14× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 11,301.5 | 9,942.8 | 1.14× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,488.0 | 9,225.0 | 1.14× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 819.5 | 720.5 | 1.14× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 2,900.0 | 1.14× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 13,037.5 | 11,450.0 | 1.14× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 31,733.3 | 27,866.7 | 1.14× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,440.0 | 1,264.0 | 1.14× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 805.0 | 706.5 | 1.14× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 58,533.3 | 51,366.7 | 1.14× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 796.0 | 698.5 | 1.14× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 102,166.7 | 89,633.3 | 1.14× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 783.5 | 687.0 | 1.14× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,366.0 | 2,950.0 | 1.14× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 39,620.0 | 34,700.0 | 1.14× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,066.7 | 28,066.7 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 72,800.0 | 63,700.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 74,266.7 | 64,966.7 | 1.14× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,519.8 | 1,329.3 | 1.14× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,382.0 | 2,956.0 | 1.14× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,423.8 | 9,966.3 | 1.15× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 13,162.5 | 11,462.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 138.0 | 120.0 | 1.15× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 807.0 | 701.5 | 1.15× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 63,566.7 | 55,200.0 | 1.15× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,106.0 | 9,644.0 | 1.15× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,738.0 | 9,314.0 | 1.15× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,533.3 | 55,033.3 | 1.15× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 813.5 | 704.5 | 1.15× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,094.7 | 6,142.8 | 1.15× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,412.5 | 4,679.2 | 1.16× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 157,258.0 | 135,845.5 | 1.16× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 28,900.0 | 24,960.0 | 1.16× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 841.0 | 723.5 | 1.16× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,991.7 | 19,754.8 | 1.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 38,800.0 | 33,333.3 | 1.16× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,270.0 | 9,680.0 | 1.16× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 11,244.0 | 9,644.0 | 1.17× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 22,466.7 | 19,266.7 | 1.17× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 760.0 | 651.5 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,851.2 | 18,723.7 | 1.17× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,333.3 | 55,966.7 | 1.17× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 805.0 | 689.5 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 35,266.7 | 30,166.7 | 1.17× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 20,863.6 | 17,828.4 | 1.17× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,039.5 | 888.2 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,826.5 | 49,406.0 | 1.17× faster |
| Arguments: tobytes order | 8 × 3, float64 | 388.5 | 331.5 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 35,400.0 | 30,166.7 | 1.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 38,933.3 | 33,166.7 | 1.17× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 890.5 | 757.5 | 1.18× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,550.0 | 1,318.0 | 1.18× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 885.0 | 752.0 | 1.18× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,838.5 | 13,458.0 | 1.18× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 604.0 | 513.0 | 1.18× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 822.0 | 698.0 | 1.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,269.5 | 9,569.2 | 1.18× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 165,166.7 | 140,200.0 | 1.18× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 5,716.7 | 4,841.7 | 1.18× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 86,600.0 | 73,333.3 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 319.5 | 270.1 | 1.18× faster |
| Array method: tolist | 1,024 elements | 14,644.0 | 12,374.0 | 1.18× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 870.0 | 732.5 | 1.19× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,654.0 | 68,702.5 | 1.19× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 20,639.2 | 17,365.3 | 1.19× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,204.0 | 9,412.0 | 1.19× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 559,480.7 | 468,358.8 | 1.19× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 812.5 | 679.5 | 1.20× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 64,033.3 | 53,400.0 | 1.20× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 21,641.4 | 18,019.1 | 1.20× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 905.0 | 753.5 | 1.20× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,959.5 | 9,114.0 | 1.20× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 40,961.6 | 34,052.3 | 1.20× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,797.2 | 8,975.2 | 1.20× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,700.0 | 8,866.7 | 1.21× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 43,590.9 | 36,118.3 | 1.21× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 21,172.7 | 17,536.4 | 1.21× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 79,200.0 | 65,500.0 | 1.21× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,184.0 | 9,246.0 | 1.21× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,566.7 | 8,733.3 | 1.21× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 49,866.7 | 41,200.0 | 1.21× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 46,340.0 | 38,260.0 | 1.21× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 64,966.7 | 53,633.3 | 1.21× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 826.5 | 682.0 | 1.21× faster |
| Arguments: bincount weights | 512 elements | 1,200.0 | 990.0 | 1.21× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 559,104.0 | 460,662.7 | 1.21× faster |
| Arguments: bincount minlength | 512 elements | 1,130.0 | 930.0 | 1.22× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,550.8 | 4,565.2 | 1.22× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 20,745.5 | 17,054.5 | 1.22× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 65,533.3 | 53,800.0 | 1.22× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 40,752.9 | 33,398.8 | 1.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,972.7 | 8,172.7 | 1.22× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,990.9 | 8,181.8 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,804.3 | 1,475.5 | 1.22× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 41,381.9 | 33,777.8 | 1.23× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 24,881.5 | 20,269.5 | 1.23× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 12,525.0 | 10,187.5 | 1.23× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 910.0 | 739.5 | 1.23× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 12,537.5 | 10,187.5 | 1.23× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 27,383.5 | 22,234.0 | 1.23× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 837.5 | 680.0 | 1.23× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,284.5 | 20,524.0 | 1.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,901,580.0 | 3,978,660.0 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 87,600.0 | 70,933.3 | 1.23× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 49,833.3 | 40,266.7 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 90,633.3 | 73,200.0 | 1.24× faster |
| logical or | 1,024 elements | 1,527.3 | 1,230.1 | 1.24× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,100.0 | 12,962.5 | 1.24× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 33,833.3 | 27,200.0 | 1.24× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 33,100.0 | 26,600.0 | 1.24× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 10,363.6 | 8,327.3 | 1.24× faster |
| Array method: reshape | 1,024 elements | 209.5 | 168.3 | 1.24× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 900.0 | 723.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,388.7 | 2,721.9 | 1.24× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 13,397.3 | 10,751.5 | 1.25× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 48,600.0 | 39,000.0 | 1.25× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 48,600.0 | 38,966.7 | 1.25× faster |
| Contour: read-only buffer | 100 × 2, float64 | 607.0 | 486.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 2,000.0 | 1.25× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,536.4 | 17,209.1 | 1.25× faster |
| Array method: transpose | 1,024 elements | 256.7 | 204.7 | 1.25× faster |
| squared length | 16,384 values, stepped bool | 7,252.0 | 5,780.2 | 1.25× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,148,840.0 | 8,086,100.0 | 1.26× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 143,033.3 | 113,933.3 | 1.26× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 10,472.7 | 8,327.3 | 1.26× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,733.3 | 64,966.7 | 1.26× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 884.5 | 701.5 | 1.26× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 145,000.0 | 115,000.0 | 1.26× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,936.5 | 4,704.5 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 88,233.3 | 69,866.7 | 1.26× faster |
| ravel multi index | 3 elements | 1,254.5 | 993.0 | 1.26× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,614.3 | 11,557.1 | 1.26× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 77,066.7 | 60,866.7 | 1.27× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 19,514.3 | 15,371.4 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.4 | 2,675.8 | 1.27× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 19,114.3 | 15,028.6 | 1.27× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,615.5 | 16,208.8 | 1.27× faster |
| Arguments: astype copy | 8 × 3, float64 | 139.5 | 109.5 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,723.6 | 2,133.8 | 1.28× faster |
| Arguments: interp boundaries | 512 elements | 3,440.0 | 2,695.0 | 1.28× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 50,933.3 | 39,900.0 | 1.28× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 49,866.7 | 39,000.0 | 1.28× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 905.0 | 707.5 | 1.28× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 14,185.7 | 11,085.7 | 1.28× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 79,100.0 | 61,633.3 | 1.28× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,736.4 | 16,927.3 | 1.28× faster |
| Arguments: empty dtype | 8 × 3, int64 | 264.0 | 205.5 | 1.28× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,096.0 | 16,409.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 137,733.3 | 106,900.0 | 1.29× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 902.5 | 699.5 | 1.29× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,861.2 | 1,441.2 | 1.29× faster |
| squared length | 16,384 values, packed bool | 830.0 | 642.2 | 1.29× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,055.0 | 2,360.0 | 1.29× faster |
| Contour: read-only buffer | 12 × 2, float64 | 605.5 | 467.0 | 1.30× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,901.0 | 3,774.2 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.2 | 134.0 | 1.30× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 16,925.0 | 13,012.5 | 1.30× faster |
| integer maximum | 1,024 elements, int64 | 801.6 | 615.4 | 1.30× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,537.5 | 12,687.5 | 1.30× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,312.5 | 10,975.0 | 1.30× faster |
| Contour: read-only buffer | 36 × 2, float64 | 612.0 | 468.0 | 1.31× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 18,666.7 | 14,266.7 | 1.31× faster |
| count nonzero | 16,384 values, packed bool | 814.7 | 622.5 | 1.31× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,807.5 | 9,778.5 | 1.31× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 92,566.7 | 70,666.7 | 1.31× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,846.0 | 2,936.0 | 1.31× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,718.0 | 1,310.0 | 1.31× faster |
| Contour: minimum identical | 4,096 elements | 1,579.2 | 1,200.0 | 1.32× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,850.0 | 1,400.8 | 1.32× faster |
| searchsorted | 1,024 elements | 15,367.5 | 11,633.8 | 1.32× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,996.5 | 9,834.0 | 1.32× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,152.4 | 5,400.0 | 1.32× faster |
| logical and | 1,024 elements | 1,525.2 | 1,151.1 | 1.32× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,842.8 | 1,389.5 | 1.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,309.5 | 5,509.5 | 1.33× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,845.8 | 1,390.2 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 496.9 | 374.2 | 1.33× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,861.0 | 1,401.2 | 1.33× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,779.5 | 1,338.0 | 1.33× faster |
| arange: integer step float dtype | 10,000 elements | 5,175.5 | 3,890.0 | 1.33× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 70,800.0 | 53,166.7 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 19,100.0 | 14,300.0 | 1.34× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 272.0 | 203.5 | 1.34× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,872.5 | 1,400.5 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,412.0 | 10,028.0 | 1.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,377.7 | 2,521.9 | 1.34× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 633.7 | 473.0 | 1.34× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,875.0 | 10,350.0 | 1.34× faster |
| arange: float stop | 10,000 elements | 5,212.0 | 3,887.5 | 1.34× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 14,737.5 | 10,987.5 | 1.34× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,748.0 | 2,792.2 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,693.2 | 1,261.0 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,339.5 | 2,480.5 | 1.35× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,483.0 | 10,006.7 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 144,933.3 | 107,466.7 | 1.35× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 639,438.7 | 473,801.3 | 1.35× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,612.5 | 8,600.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 143,866.7 | 106,533.3 | 1.35× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 22,927.3 | 16,972.7 | 1.35× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 860.5 | 636.5 | 1.35× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 509.4 | 376.6 | 1.35× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,036.4 | 17,027.3 | 1.35× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 68,200.0 | 50,366.7 | 1.35× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 878.0 | 648.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 140,366.7 | 103,500.0 | 1.36× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,966.7 | 2,924.6 | 1.36× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 11,400.0 | 8,400.0 | 1.36× faster |
| arange: descending float | 10,000 elements | 5,262.8 | 3,875.3 | 1.36× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 11,900.0 | 8,762.5 | 1.36× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 18,162.5 | 13,350.0 | 1.36× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,937.5 | 10,975.0 | 1.36× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 12,137.5 | 8,912.5 | 1.36× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,475.0 | 8,425.0 | 1.36× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 155,266.7 | 113,800.0 | 1.36× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 868.5 | 636.5 | 1.36× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 11,962.5 | 8,762.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 145,866.7 | 106,700.0 | 1.37× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,655.8 | 7,057.5 | 1.37× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 71,333.3 | 52,133.3 | 1.37× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 68,700.0 | 50,200.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 142,233.3 | 103,766.7 | 1.37× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,650.0 | 10,687.5 | 1.37× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 15,300.0 | 11,150.0 | 1.37× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 5,504.8 | 4,004.8 | 1.37× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 12,225.0 | 8,887.5 | 1.38× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 639,878.8 | 464,506.7 | 1.38× faster |
| random.rand | 1,024 elements | 7,333.0 | 5,323.0 | 1.38× faster |
| isclose | 128 × 128, strided float64, broadcast column | 71,448.2 | 51,850.0 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 147,333.3 | 106,866.7 | 1.38× faster |
| arange: integer step float dtype | 576 elements | 678.2 | 491.7 | 1.38× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,078.5 | 8,755.5 | 1.38× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 146,033.3 | 105,833.3 | 1.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,380.0 | 1,000.0 | 1.38× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,633.3 | 4,081.0 | 1.38× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,034.0 | 8,714.5 | 1.38× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 908.0 | 657.0 | 1.38× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 5,600.0 | 4,038.1 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,081.8 | 6,545.5 | 1.39× faster |
| arange: integer step | 10,000 elements | 3,750.0 | 2,702.5 | 1.39× faster |
| Array method: reshape | 3 elements | 210.5 | 151.7 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 5,585.7 | 4,019.0 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 146,366.7 | 105,300.0 | 1.39× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,045.0 | 1,470.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 48,433.3 | 34,766.7 | 1.39× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 11,912.5 | 8,537.5 | 1.40× faster |
| arange: fractional step | 10,000 elements | 5,359.5 | 3,841.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 146,833.3 | 105,200.0 | 1.40× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,900.0 | 10,675.0 | 1.40× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 147,900.0 | 105,933.3 | 1.40× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,650.0 | 10,487.5 | 1.40× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 145,533.3 | 104,166.7 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 47,700.0 | 34,133.3 | 1.40× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 33,366.7 | 23,866.7 | 1.40× faster |
| arange: float dtype | 10,000 elements | 5,215.8 | 3,725.0 | 1.40× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,761.4 | 2,680.7 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 843.8 | 601.2 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 48,100.0 | 34,233.3 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 48,200.0 | 34,300.0 | 1.41× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 10,633.3 | 7,566.7 | 1.41× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,987.5 | 10,650.0 | 1.41× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 15,850.0 | 11,250.0 | 1.41× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,642.3 | 6,843.0 | 1.41× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 793,879.0 | 563,334.3 | 1.41× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 866.5 | 614.5 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 98,500.0 | 69,833.3 | 1.41× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 623.0 | 441.3 | 1.41× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,837.5 | 10,500.0 | 1.41× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 849.5 | 601.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,566.7 | 102,966.7 | 1.41× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 15,475.0 | 10,937.5 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 100,800.0 | 71,166.7 | 1.42× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 120.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 47,133.3 | 33,266.7 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 48,100.0 | 33,933.3 | 1.42× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,700.0 | 4,016.7 | 1.42× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 871.0 | 613.5 | 1.42× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 12,782.0 | 8,999.0 | 1.42× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 9,200.0 | 6,463.6 | 1.42× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 877.0 | 615.5 | 1.42× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,818.2 | 7,590.9 | 1.43× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 33,033.3 | 23,166.7 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 49,333.3 | 34,566.7 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 48,100.0 | 33,700.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 100,366.7 | 70,300.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 48,300.0 | 33,800.0 | 1.43× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 143,419.5 | 100,260.5 | 1.43× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,043.4 | 2,826.2 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 48,300.0 | 33,733.3 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 48,700.0 | 34,000.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,200.0 | 101,233.3 | 1.43× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,954.5 | 6,236.4 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 48,633.3 | 33,833.3 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 49,400.0 | 34,366.7 | 1.44× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 98,666.7 | 68,600.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 49,733.3 | 34,566.7 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,317.2 | 1,609.0 | 1.44× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 805,083.0 | 558,382.0 | 1.44× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 65,533.3 | 45,400.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 143,300.0 | 99,266.7 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,321.0 | 1,607.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 49,833.3 | 34,500.0 | 1.44× faster |
| allclose | 128 × 128, strided float64, broadcast column | 71,138.3 | 49,094.2 | 1.45× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 65,166.7 | 44,933.3 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 100,666.7 | 69,366.7 | 1.45× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,442.0 | 11,319.0 | 1.45× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 9,445.5 | 6,500.0 | 1.45× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,800.0 | 7,427.3 | 1.45× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 895.5 | 615.0 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 144,766.7 | 99,366.7 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 101,766.7 | 69,833.3 | 1.46× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,063.6 | 7,590.9 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 98,566.7 | 67,533.3 | 1.46× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 74,585.5 | 51,060.0 | 1.46× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 654.0 | 447.2 | 1.46× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 646.3 | 441.7 | 1.46× faster |
| float64 | scalar 1,024 | 139.8 | 95.5 | 1.46× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 10,696.5 | 7,293.3 | 1.47× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,508.3 | 7,161.0 | 1.47× faster |
| float64 | scalar 3 | 140.3 | 95.5 | 1.47× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,832.2 | 7,375.5 | 1.47× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,538.0 | 9,898.0 | 1.47× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,991.7 | 4,079.2 | 1.47× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,633.3 | 3,833.3 | 1.47× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 16,025.0 | 10,875.0 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 148,233.3 | 100,533.3 | 1.47× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,945.5 | 6,063.6 | 1.48× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,125.0 | 10,250.0 | 1.48× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,262.5 | 10,337.5 | 1.48× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 100,600.0 | 68,133.3 | 1.48× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 10,833.3 | 7,333.3 | 1.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,100.0 | 6,154.5 | 1.48× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 11,436.4 | 7,727.3 | 1.48× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,909.1 | 6,018.2 | 1.48× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 6,029.2 | 4,070.8 | 1.48× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 18,566.7 | 12,533.3 | 1.48× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 16,262.5 | 10,975.0 | 1.48× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 558.6 | 376.6 | 1.48× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 9,590.9 | 6,463.6 | 1.48× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 18,800.0 | 12,666.7 | 1.48× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 9,318.2 | 6,272.7 | 1.49× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 9,466.7 | 6,366.7 | 1.49× faster |
| sqrt | 1,024 elements | 1,149.5 | 773.0 | 1.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 554.7 | 371.9 | 1.49× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,252.5 | 2,175.9 | 1.49× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,081.8 | 6,072.7 | 1.50× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,628.6 | 13,114.3 | 1.50× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,460.0 | 2,310.0 | 1.50× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,200.0 | 6,136.4 | 1.50× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 9,281.8 | 6,190.9 | 1.50× faster |
| in-place power | 1,024 elements | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,334.0 | 2,887.5 | 1.50× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,366.7 | 12,900.0 | 1.50× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,672.7 | 9,772.7 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,323.4 | 3,535.5 | 1.51× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,304.7 | 3,510.9 | 1.51× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,591.3 | 1,052.7 | 1.51× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 530.0 | 350.0 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,271.4 | 13,385.7 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,585.7 | 12,928.6 | 1.51× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,923.5 | 1,269.5 | 1.52× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 9,627.3 | 6,345.5 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 51,333.3 | 33,833.3 | 1.52× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,500.0 | 12,833.3 | 1.52× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 650.5 | 428.0 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 20,014.3 | 13,142.9 | 1.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,492,600.0 | 2,948,060.0 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,128.6 | 13,200.0 | 1.52× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 917.7 | 600.7 | 1.53× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 1,434.7 | 939.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,727.7 | 3,746.5 | 1.53× faster |
| Contour: minimum identical | 2,048 elements | 1,029.9 | 673.2 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,185.7 | 13,185.7 | 1.53× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 6,166.7 | 4,020.8 | 1.53× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 749,149.7 | 488,327.2 | 1.53× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,555.5 | 2,314.0 | 1.54× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 665.8 | 433.2 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,485.7 | 13,328.6 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 19,814.3 | 12,885.7 | 1.54× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 3,230.0 | 2,100.0 | 1.54× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,009.0 | 655.0 | 1.54× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,585.0 | 9,457.0 | 1.54× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 6,208.3 | 4,025.0 | 1.54× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,248.4 | 3,400.8 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,885.7 | 13,514.3 | 1.55× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,039.5 | 672.5 | 1.55× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,127.3 | 7,845.5 | 1.55× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,436.4 | 8,036.4 | 1.55× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,269.9 | 3,402.7 | 1.55× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 9,500.0 | 6,133.3 | 1.55× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 748,858.0 | 482,949.0 | 1.55× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,027.3 | 9,681.8 | 1.55× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,773.4 | 2,430.9 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 19,785.7 | 12,742.9 | 1.55× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,118.2 | 9,645.5 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,057.1 | 12,785.7 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,242.9 | 12,885.7 | 1.57× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,957.1 | 3,790.5 | 1.57× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,054.0 | 670.0 | 1.57× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 13,072.7 | 8,309.1 | 1.57× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 705.5 | 448.2 | 1.57× faster |
| Arguments: ravel multi index modes | 8 elements | 1,199.3 | 761.0 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 20,128.6 | 12,771.4 | 1.58× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,976.2 | 3,790.5 | 1.58× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 713.5 | 452.5 | 1.58× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,072.5 | 679.5 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 19,757.1 | 12,514.3 | 1.58× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,836.4 | 6,863.6 | 1.58× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,909.5 | 3,742.9 | 1.58× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 498.4 | 315.6 | 1.58× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 633.8 | 401.2 | 1.58× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 36,400.0 | 22,966.7 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,971.4 | 12,600.0 | 1.59× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 11,172.7 | 7,045.5 | 1.59× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 6,076.2 | 3,828.6 | 1.59× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,180.5 | 743.5 | 1.59× faster |
| count nonzero | 1,024 elements | 1,091.2 | 687.0 | 1.59× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 76,666.7 | 48,233.3 | 1.59× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 13,218.2 | 8,309.1 | 1.59× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 510.0 | 320.0 | 1.59× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,100.0 | 9,472.7 | 1.59× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,990.9 | 6,890.9 | 1.59× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,678.6 | 6,694.7 | 1.60× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,484,720.0 | 5,945,120.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 34,966.7 | 21,900.0 | 1.60× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,836.4 | 6,781.8 | 1.60× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,613.5 | 8,512.0 | 1.60× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,758.7 | 6,724.3 | 1.60× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,039.5 | 649.5 | 1.60× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 11,290.9 | 7,054.5 | 1.60× faster |
| logical not | 1,024 elements | 1,170.3 | 730.8 | 1.60× faster |
| greater equal | 1,024 elements | 698.7 | 435.8 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 76,533.3 | 47,733.3 | 1.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 3,800.0 | 1.61× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,147.0 | 8,807.5 | 1.61× faster |
| Arguments: sort axis | 512 × 3, float64 | 30,290.0 | 18,835.0 | 1.61× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,204.0 | 748.5 | 1.61× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,598.0 | 8,451.0 | 1.61× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,854.5 | 6,745.5 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,457.1 | 12,700.0 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,138.7 | 1,947.3 | 1.61× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,169.0 | 13,740.0 | 1.61× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,298.8 | 2,661.7 | 1.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 74,533.3 | 46,133.3 | 1.62× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 929.0 | 575.0 | 1.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 74,500.0 | 46,100.0 | 1.62× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,354.5 | 8,881.8 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 35,733.3 | 22,100.0 | 1.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 74,566.7 | 46,066.7 | 1.62× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 7,500.0 | 4,633.3 | 1.62× faster |
| Contour: isfinite all | 16,384 elements | 4,750.0 | 2,933.3 | 1.62× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,964.0 | 7,388.3 | 1.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 74,566.7 | 46,033.3 | 1.62× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,715.2 | 2,909.0 | 1.62× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,663.6 | 9,045.5 | 1.62× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,853.0 | 1,143.0 | 1.62× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,790.9 | 2,336.4 | 1.62× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 42,687.0 | 26,283.0 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 35,933.3 | 22,100.0 | 1.63× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,072.7 | 8,654.5 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,780.1 | 2,934.4 | 1.63× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,019.1 | 2,465.6 | 1.63× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,815.8 | 2,340.4 | 1.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 10,504.8 | 6,442.9 | 1.63× faster |
| iterable | 3 elements | 140.2 | 86.0 | 1.63× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 25,775.0 | 15,800.0 | 1.63× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 924.7 | 565.7 | 1.63× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 25,912.5 | 15,850.0 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 10,647.6 | 6,504.8 | 1.64× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,227.3 | 8,690.9 | 1.64× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,800.0 | 6,590.9 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 35,400.0 | 21,600.0 | 1.64× faster |
| logical xor | 1,024 elements | 2,067.8 | 1,261.3 | 1.64× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,080.5 | 659.0 | 1.64× faster |
| where(condition): 1d | 8 elements | 410.0 | 250.0 | 1.64× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 345,521.8 | 210,553.8 | 1.64× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 25,937.5 | 15,800.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 145.9 | 88.8 | 1.64× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,566.7 | 6,433.3 | 1.64× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 26,987.5 | 16,425.0 | 1.64× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 719.7 | 437.7 | 1.64× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,633.3 | 6,466.7 | 1.64× faster |
| Output reuse: positive **Below 2.0×** | 512 × 3, float64 | 948.8 | 576.5 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 35,933.3 | 21,833.3 | 1.65× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,775.0 | 4,716.7 | 1.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 10,466.7 | 6,347.6 | 1.65× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 35,633.3 | 21,600.0 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 35,533.3 | 21,533.3 | 1.65× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,790.9 | 6,527.3 | 1.65× faster |
| equal | 1,024 elements | 709.2 | 428.7 | 1.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 10,519.0 | 6,357.1 | 1.65× faster |
| vecdot | 1,024 elements | 1,000.8 | 604.5 | 1.66× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 22,382.5 | 13,515.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,757.1 | 4,681.0 | 1.66× faster |
| iterable | 1,024 elements | 140.7 | 84.8 | 1.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 35,266.7 | 21,233.3 | 1.66× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 12,261.0 | 7,380.3 | 1.66× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,333.3 | 11,616.7 | 1.66× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 569.2 | 342.0 | 1.66× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,709.1 | 2,227.3 | 1.67× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 939.7 | 564.3 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,134.0 | 1,881.6 | 1.67× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 11,463.6 | 6,881.8 | 1.67× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 957.5 | 574.7 | 1.67× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 11,345.5 | 6,809.1 | 1.67× faster |
| greater | 1,024 elements | 705.7 | 423.3 | 1.67× faster |
| arange: bool | 1 elements | 270.2 | 162.0 | 1.67× faster |
| Array method: ravel | 3 elements | 146.3 | 87.7 | 1.67× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 87,166.7 | 52,233.3 | 1.67× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,751.0 | 2,247.5 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,005.9 | 3,593.4 | 1.67× faster |
| fmin | 1,024 elements | 1,010.2 | 604.3 | 1.67× faster |
| less equal | 1,024 elements | 720.4 | 430.6 | 1.67× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 18,623.5 | 11,128.5 | 1.67× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,438.3 | 858.6 | 1.68× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,176.0 | 702.0 | 1.68× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,300.0 | 11,516.7 | 1.68× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 857.5 | 511.5 | 1.68× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,705.1 | 3,400.4 | 1.68× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,717.2 | 3,405.1 | 1.68× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,364.5 | 812.5 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 547.0 | 325.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,490.5 | 4,457.1 | 1.68× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,500.0 | 7,437.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,719.0 | 4,590.5 | 1.68× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 370.0 | 220.0 | 1.68× faster |
| arange: float stop | 576 elements | 745.2 | 443.0 | 1.68× faster |
| fmin.different | 1,024 elements | 962.0 | 571.8 | 1.68× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,658.3 | 4,550.0 | 1.68× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 81,466.7 | 48,400.0 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,719.0 | 4,585.7 | 1.68× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,666.7 | 49,100.0 | 1.68× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 374,800.7 | 222,609.7 | 1.68× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 35,933.3 | 21,333.3 | 1.68× faster |
| less | 1,024 elements | 713.1 | 422.9 | 1.69× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 376,699.0 | 223,345.3 | 1.69× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,750.0 | 5,187.5 | 1.69× faster |
| not equal | 1,024 elements | 717.3 | 425.3 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,642.9 | 4,528.6 | 1.69× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,050.0 | 4,762.5 | 1.69× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,354.5 | 7,309.1 | 1.69× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 420.0 | 1.69× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 918.3 | 542.5 | 1.69× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 3,743.9 | 2,210.5 | 1.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,310.8 | 2,544.6 | 1.69× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,654.5 | 7,463.6 | 1.70× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,017.0 | 4,728.3 | 1.70× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 377,958.5 | 222,823.7 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 377,589.7 | 222,524.8 | 1.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,469.2 | 2,633.8 | 1.70× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 135,436.5 | 79,775.5 | 1.70× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 127,931.5 | 75,298.8 | 1.70× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,533.3 | 5,600.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,973.0 | 3,508.6 | 1.70× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,422.7 | 835.5 | 1.70× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,473.0 | 865.0 | 1.70× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 1,007.5 | 591.5 | 1.70× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 349.2 | 205.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,273.8 | 1,921.5 | 1.70× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,609.1 | 2,118.2 | 1.70× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,587.5 | 7,387.5 | 1.70× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 35,466.7 | 20,800.0 | 1.71× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 737.5 | 432.5 | 1.71× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,300.0 | 4,862.5 | 1.71× faster |
| arange: integer step | 576 elements | 664.5 | 389.3 | 1.71× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,118.0 | 654.5 | 1.71× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,829.2 | 3,412.5 | 1.71× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 9,075.0 | 5,312.5 | 1.71× faster |
| arange: bool | 2 elements | 277.3 | 162.2 | 1.71× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,270.3 | 5,422.5 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 1,023.0 | 597.4 | 1.71× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 35,566.7 | 20,766.7 | 1.71× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 855.5 | 499.5 | 1.71× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 877.5 | 512.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 8,047.6 | 4,695.2 | 1.71× faster |
| Arguments: empty dtype | 512 × 3, int64 | 360.0 | 210.0 | 1.71× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 7,200.0 | 4,200.0 | 1.71× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,420.0 | 2,575.4 | 1.72× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,500.0 | 5,533.3 | 1.72× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 593.0 | 345.2 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,681.0 | 4,457.1 | 1.72× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 615.3 | 357.0 | 1.72× faster |
| true divide | 1,024 elements | 1,119.6 | 648.9 | 1.73× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 744.5 | 431.5 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,761.9 | 4,490.5 | 1.73× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 1,026.5 | 593.8 | 1.73× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,323.5 | 3,655.5 | 1.73× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,537.0 | 888.0 | 1.73× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,023.0 | 591.0 | 1.73× faster |
| integer power | 3 elements, int64 | 399.3 | 230.6 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 449.0 | 259.3 | 1.73× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 7,054.5 | 4,072.7 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 554.3 | 319.8 | 1.73× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 603.3 | 348.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,866.7 | 4,533.3 | 1.74× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,151.5 | 663.5 | 1.74× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,750.0 | 3,312.5 | 1.74× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 575.0 | 331.2 | 1.74× faster |
| Contour: bound column add | 1,000 × 2, float64 | 948.5 | 546.0 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 35,266.7 | 20,300.0 | 1.74× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 903.5 | 520.0 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,460.0 | 840.0 | 1.74× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 7,127.3 | 4,100.0 | 1.74× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 548.8 | 315.5 | 1.74× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,298.5 | 746.5 | 1.74× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 7,075.0 | 4,066.7 | 1.74× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,938.5 | 3,408.5 | 1.74× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 36,200.0 | 20,766.7 | 1.74× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,838.1 | 4,495.2 | 1.74× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,763.6 | 7,318.2 | 1.74× faster |
| nvarray | 3 elements | 187.5 | 107.5 | 1.75× faster |
| arange: fractional step | 576 elements | 764.2 | 437.8 | 1.75× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,295.2 | 1,314.3 | 1.75× faster |
| integer pow | 3 elements, int64 | 403.5 | 230.9 | 1.75× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,812.0 | 10,194.0 | 1.75× faster |
| Column-major output: less | 15 × 9, float64, transposed | 550.7 | 314.7 | 1.75× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 552.5 | 315.8 | 1.75× faster |
| arange | 1,024 elements | 726.4 | 415.1 | 1.75× faster |
| random.uniform | 1,024 elements | 9,524.0 | 5,440.7 | 1.75× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 493.3 | 281.8 | 1.75× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 875.5 | 500.0 | 1.75× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,593.2 | 1,481.0 | 1.75× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 17,392.5 | 9,931.7 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 545.3 | 310.9 | 1.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 35,566.7 | 20,266.7 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 8,585.7 | 4,885.7 | 1.76× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 547.7 | 311.5 | 1.76× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 575.7 | 327.3 | 1.76× faster |
| divide | 1,024 elements | 996.1 | 566.0 | 1.76× faster |
| Arguments: argsort axis | 512 × 3, float64 | 36,340.0 | 20,640.0 | 1.76× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 730.2 | 414.7 | 1.76× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 858.5 | 487.5 | 1.76× faster |
| integer absolute | 1,024 elements, int64 | 1,065.8 | 605.1 | 1.76× faster |
| arange: descending float | 576 elements | 760.8 | 431.7 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,670.8 | 1,515.4 | 1.76× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 553.0 | 313.7 | 1.76× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,292.0 | 733.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,252.3 | 1,844.1 | 1.76× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 850.0 | 1.76× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 448.2 | 254.0 | 1.76× faster |
| squared length | 128 values, stepped bool | 347.3 | 196.7 | 1.76× faster |
| fmax | 1,024 elements | 977.0 | 553.5 | 1.77× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,716.7 | 11,166.7 | 1.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,444.6 | 2,516.9 | 1.77× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,150.0 | 10,267.5 | 1.77× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,809.1 | 7,245.5 | 1.77× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 551.7 | 312.0 | 1.77× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 760.0 | 429.8 | 1.77× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,293.0 | 730.5 | 1.77× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,498.8 | 2,541.4 | 1.77× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,684.2 | 951.3 | 1.77× faster |
| sin out **Below 2.0×** | 8 elements | 425.0 | 240.0 | 1.77× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,535.2 | 2,559.4 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 8,181.0 | 4,614.3 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 8,004.8 | 4,514.3 | 1.77× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,216.7 | 10,833.3 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,904.8 | 4,452.4 | 1.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 220,740.0 | 124,320.0 | 1.78× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 780.5 | 439.5 | 1.78× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,205.5 | 678.5 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 8,119.0 | 4,566.7 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,458.2 | 820.0 | 1.78× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 559.8 | 314.7 | 1.78× faster |
| zeros | 1,024 elements | 306.1 | 172.1 | 1.78× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,395.5 | 4,718.5 | 1.78× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,466.7 | 3,633.3 | 1.78× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 942.5 | 529.5 | 1.78× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 876.5 | 492.0 | 1.78× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,581.1 | 2,570.2 | 1.78× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 559.0 | 313.5 | 1.78× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 9,075.0 | 5,087.5 | 1.78× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,690.8 | 1,507.7 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,644.1 | 3,162.5 | 1.78× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 1,011.5 | 566.2 | 1.79× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 669.0 | 374.0 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,699.6 | 2,067.6 | 1.79× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,611.0 | 3,691.5 | 1.79× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,083.2 | 3,396.5 | 1.79× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,544.1 | 2,536.7 | 1.79× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 8,600.0 | 4,800.0 | 1.79× faster |
| Array method: prod | 1,024 elements | 2,109.7 | 1,177.5 | 1.79× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 540.3 | 301.5 | 1.79× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 541.8 | 302.3 | 1.79× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 39,482.0 | 22,025.5 | 1.79× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,751.2 | 2,647.7 | 1.79× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 7,058.3 | 3,933.3 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 885.0 | 493.0 | 1.80× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 541.3 | 301.5 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 603.3 | 336.0 | 1.80× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,000.0 | 2,783.3 | 1.80× faster |
| Contour: isfinite all | 10,000 elements | 3,315.0 | 1,845.0 | 1.80× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,142.0 | 635.5 | 1.80× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,425.0 | 6,912.5 | 1.80× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,768.0 | 2,652.3 | 1.80× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 789.5 | 439.0 | 1.80× faster |
| linalg.det | 32 × 32 | 10,351.5 | 5,755.4 | 1.80× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 3,000.0 | 1.80× faster |
| in-place true divide | 1,024 elements | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 906.5 | 503.5 | 1.80× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 12,390.9 | 6,881.8 | 1.80× faster |
| zeros | 3 elements | 179.8 | 99.6 | 1.81× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 821.0 | 454.5 | 1.81× faster |
| power | 3 elements | 455.6 | 252.1 | 1.81× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,900.0 | 6,581.8 | 1.81× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 774.0 | 428.0 | 1.81× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,508.3 | 3,045.8 | 1.81× faster |
| pow | 3 elements | 456.1 | 251.9 | 1.81× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,140.0 | 629.3 | 1.81× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,504.2 | 3,037.5 | 1.81× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 9,175.0 | 5,062.5 | 1.81× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,157.8 | 3,395.7 | 1.81× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 7,800.0 | 4,300.0 | 1.81× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,381.2 | 2,414.5 | 1.81× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 565.7 | 311.8 | 1.81× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 12,309.1 | 6,781.8 | 1.82× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,266.4 | 697.7 | 1.82× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 230,900.0 | 127,200.0 | 1.82× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 70,512.2 | 38,836.7 | 1.82× faster |
| empty | 3 elements | 186.6 | 102.7 | 1.82× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 289,060.0 | 159,100.0 | 1.82× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,650.5 | 907.7 | 1.82× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,836.4 | 6,509.1 | 1.82× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 581.5 | 319.8 | 1.82× faster |
| Arguments: unique equal nan | 512 elements | 14,835.0 | 8,155.0 | 1.82× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 784.5 | 431.0 | 1.82× faster |
| Column-major output: less | 16 × 8, float64, transposed | 551.0 | 302.5 | 1.82× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,807.8 | 6,482.3 | 1.82× faster |
| Column-major output: add | 16 × 8, float64, transposed | 579.2 | 317.7 | 1.82× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 5,408.3 | 2,966.7 | 1.82× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 55,566.7 | 30,466.7 | 1.82× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,034.7 | 12,080.5 | 1.82× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,181.5 | 647.0 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 407.8 | 223.3 | 1.83× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 7,141.7 | 3,908.3 | 1.83× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 4,966.7 | 2,716.7 | 1.83× faster |
| determinant | 32 × 32 | 10,406.0 | 5,688.8 | 1.83× faster |
| integer not equal | 1,024 elements, int64 | 781.4 | 427.0 | 1.83× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 844.0 | 461.0 | 1.83× faster |
| in-place power | 3 elements | 550.0 | 300.0 | 1.83× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 555.0 | 302.5 | 1.83× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 5,475.0 | 2,983.3 | 1.84× faster |
| arcsinh | 3 elements | 484.5 | 264.0 | 1.84× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 55,800.0 | 30,400.0 | 1.84× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 868.5 | 473.0 | 1.84× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 840.5 | 457.5 | 1.84× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 55,833.3 | 30,366.7 | 1.84× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 564.5 | 307.0 | 1.84× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,297.0 | 3,423.7 | 1.84× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 5,612.5 | 3,050.0 | 1.84× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,537.5 | 6,812.5 | 1.84× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 774.0 | 420.0 | 1.84× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,356.2 | 2,363.7 | 1.84× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 736.5 | 399.5 | 1.84× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 286,280.0 | 155,260.0 | 1.84× faster |
| integer equal | 1,024 elements, int64 | 760.1 | 411.9 | 1.85× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 5,616.7 | 3,041.7 | 1.85× faster |
| take | 1,024 elements | 4,632.2 | 2,507.0 | 1.85× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 288,580.0 | 156,180.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,273.4 | 689.1 | 1.85× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 422,466.8 | 228,447.2 | 1.85× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,550.4 | 838.3 | 1.85× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 464.3 | 250.5 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 557.0 | 300.5 | 1.85× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 927.0 | 500.0 | 1.85× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 725.0 | 391.0 | 1.85× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 56,400.0 | 30,400.0 | 1.86× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 285,300.0 | 153,740.0 | 1.86× faster |
| dot | 1,024 elements | 825.9 | 445.0 | 1.86× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 523.0 | 281.7 | 1.86× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 6,900.8 | 3,716.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,555.5 | 837.1 | 1.86× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 5,545.8 | 2,983.3 | 1.86× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,609.0 | 2,478.9 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 972.0 | 522.8 | 1.86× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,179.2 | 1,170.8 | 1.86× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 569.3 | 305.7 | 1.86× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 421,776.5 | 226,437.2 | 1.86× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 546.5 | 293.3 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,845.0 | 2,062.2 | 1.86× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,662.5 | 3,033.3 | 1.87× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 640.0 | 342.2 | 1.87× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,992.0 | 1,599.5 | 1.87× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 567.8 | 303.5 | 1.87× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 874.5 | 467.0 | 1.87× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 568.2 | 303.2 | 1.87× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 7,250.0 | 3,866.7 | 1.87× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 569.5 | 303.5 | 1.88× faster |
| integer less | 1,024 elements, int64 | 786.7 | 419.2 | 1.88× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 570.5 | 304.0 | 1.88× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,683.6 | 3,027.7 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,295.3 | 689.8 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 1,055.0 | 561.2 | 1.88× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 768.5 | 408.5 | 1.88× faster |
| log1p | 3 elements | 404.5 | 214.8 | 1.88× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,583.3 | 4,025.0 | 1.88× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 535.3 | 283.5 | 1.89× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,333.3 | 6,000.0 | 1.89× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,270.0 | 2,260.0 | 1.89× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,400.0 | 6,033.3 | 1.89× faster |
| integer greater | 1,024 elements, int64 | 802.1 | 424.4 | 1.89× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 808.5 | 427.5 | 1.89× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 576.0 | 304.5 | 1.89× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,766.7 | 3,575.0 | 1.89× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 813.0 | 429.5 | 1.89× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 466,818.0 | 246,592.0 | 1.89× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 1,087.0 | 574.0 | 1.89× faster |
| isfinite | 3 elements | 424.0 | 223.7 | 1.89× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,116.7 | 2,700.0 | 1.90× faster |
| arctan | 3 elements | 435.5 | 229.8 | 1.90× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 464,390.0 | 244,888.0 | 1.90× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,250.0 | 2,237.5 | 1.90× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 894.0 | 470.5 | 1.90× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 619.5 | 326.0 | 1.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 10,661.9 | 5,609.5 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,293.8 | 680.5 | 1.90× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 664.2 | 349.3 | 1.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 74,366.7 | 39,100.0 | 1.90× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,812.5 | 3,054.2 | 1.90× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,720.8 | 3,004.2 | 1.90× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,716.7 | 3,525.0 | 1.91× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 78,757.0 | 41,258.3 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,839.8 | 1,487.5 | 1.91× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 959,860.0 | 502,480.0 | 1.91× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 74,633.3 | 39,033.3 | 1.91× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 10,490.5 | 5,485.7 | 1.91× faster |
| sinh | 3 elements | 447.2 | 233.8 | 1.91× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 737.3 | 385.2 | 1.91× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 876.5 | 458.0 | 1.91× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,750.0 | 3,525.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 15,014.3 | 7,828.6 | 1.92× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,863.6 | 7,227.3 | 1.92× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,908.3 | 3,600.0 | 1.92× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 475,206.8 | 247,523.8 | 1.92× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,363.5 | 1,751.5 | 1.92× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 592.0 | 308.3 | 1.92× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 462,267.8 | 240,662.5 | 1.92× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,683.3 | 4,000.0 | 1.92× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,123.5 | 584.3 | 1.92× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,190.5 | 6,858.0 | 1.92× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,137.5 | 2,150.0 | 1.92× faster |
| nvarray | 1,024 elements | 319.1 | 165.7 | 1.93× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 474,538.5 | 246,376.2 | 1.93× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 14,254.5 | 7,400.0 | 1.93× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 510.5 | 265.0 | 1.93× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.3 | 254.3 | 1.93× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,350.0 | 700.0 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,289.8 | 668.7 | 1.93× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,050.0 | 2,616.7 | 1.93× faster |
| Array method: astype | 3 elements | 371.7 | 192.4 | 1.93× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 14,227.3 | 7,363.6 | 1.93× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 516.0 | 267.0 | 1.93× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 584.5 | 302.3 | 1.93× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,383.1 | 2,266.2 | 1.93× faster |
| integer greater equal | 1,024 elements, int64 | 827.7 | 427.7 | 1.94× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,027.3 | 7,245.5 | 1.94× faster |
| arcsin | 3 elements | 443.0 | 228.7 | 1.94× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,366.7 | 3,287.5 | 1.94× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 4,280.0 | 2,210.0 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 572.5 | 295.5 | 1.94× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 481.5 | 248.5 | 1.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,622.0 | 13,222.0 | 1.94× faster |
| expm1 | 3 elements | 444.2 | 229.2 | 1.94× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 833.5 | 430.0 | 1.94× faster |
| sqrt out **Below 2.0×** | 512 elements | 950.0 | 490.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,869.5 | 1,994.9 | 1.94× faster |
| log | 3 elements | 426.3 | 219.7 | 1.94× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 531.0 | 273.8 | 1.94× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 949.5 | 489.5 | 1.94× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 15,185.7 | 7,828.6 | 1.94× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 1,039.7 | 535.8 | 1.94× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 130,466.7 | 67,200.0 | 1.94× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 756.5 | 389.5 | 1.94× faster |
| log2 | 3 elements | 436.3 | 224.5 | 1.94× faster |
| log10 | 3 elements | 428.5 | 220.5 | 1.94× faster |
| exp | 3 elements | 455.3 | 234.2 | 1.94× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 563.0 | 289.5 | 1.94× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 565.5 | 290.7 | 1.94× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 904.5 | 465.0 | 1.95× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 593.5 | 305.0 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 925.5 | 475.5 | 1.95× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 712.5 | 366.0 | 1.95× faster |
| integer less equal | 1,024 elements, int64 | 831.5 | 427.0 | 1.95× faster |
| isscalar | 3 elements | 686.0 | 352.3 | 1.95× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 556.5 | 285.8 | 1.95× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 968,560.0 | 497,140.0 | 1.95× faster |
| Arguments: empty like shape | 8 × 3, float64 | 421.0 | 216.0 | 1.95× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 700.0 | 359.0 | 1.95× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,404.0 | 5,335.0 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 908.0 | 465.5 | 1.95× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,010.5 | 518.0 | 1.95× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,433.3 | 2,783.3 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 15,314.3 | 7,842.9 | 1.95× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,005.1 | 2,561.3 | 1.95× faster |
| arange: float dtype | 576 elements | 693.8 | 355.0 | 1.95× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,423.1 | 2,263.1 | 1.95× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 716.5 | 366.5 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 553.8 | 283.3 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,543.5 | 1,811.7 | 1.96× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 134,133.3 | 68,566.7 | 1.96× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 782.5 | 400.0 | 1.96× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 15,128.6 | 7,728.6 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,316.0 | 3,735.2 | 1.96× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 513.2 | 261.5 | 1.96× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 979.5 | 499.0 | 1.96× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,021.1 | 2,557.8 | 1.96× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,487.5 | 3,304.2 | 1.96× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 26,337.5 | 13,412.5 | 1.96× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 15,457.1 | 7,871.4 | 1.96× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,100.0 | 2,087.5 | 1.96× faster |
| signbit | 1,024 elements | 698.3 | 355.3 | 1.97× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 15,142.9 | 7,700.0 | 1.97× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,728.0 | 4,436.0 | 1.97× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,158.3 | 3,129.2 | 1.97× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,987.5 | 2,025.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,869.9 | 1,964.5 | 1.97× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 698.5 | 354.5 | 1.97× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,011.7 | 2,541.8 | 1.97× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 6,204.2 | 3,145.8 | 1.97× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 20,300.0 | 10,283.3 | 1.97× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 15,371.4 | 7,785.7 | 1.97× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,922.2 | 3,506.0 | 1.97× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,400.0 | 2,733.3 | 1.98× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,991.0 | 2,017.6 | 1.98× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 50,583.0 | 25,568.0 | 1.98× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 43,764.0 | 22,109.5 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 451.0 | 227.7 | 1.98× faster |
| isscalar | 1,024 elements | 676.5 | 341.5 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 15,714.3 | 7,928.6 | 1.98× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 22,585.5 | 11,393.5 | 1.98× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,879.5 | 3,469.5 | 1.98× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,124.5 | 3,085.0 | 1.99× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 793.5 | 399.5 | 1.99× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 562.2 | 283.0 | 1.99× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 566.7 | 285.2 | 1.99× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,790.0 | 6,940.0 | 1.99× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,433.3 | 10,283.3 | 1.99× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,070.8 | 3,054.2 | 1.99× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 830.0 | 417.5 | 1.99× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 8,030.2 | 4,038.8 | 1.99× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 433,121.0 | 217,809.3 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,871.1 | 1,443.4 | 1.99× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 785,402.2 | 394,792.0 | 1.99× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 794.0 | 399.0 | 1.99× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 135,800.0 | 68,166.7 | 1.99× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 814.5 | 408.5 | 1.99× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 26,750.0 | 13,412.5 | 1.99× faster |
| integer operator.power | 3 elements, int64 | 446.1 | 223.7 | 1.99× faster |
| size | 3 elements | 260.0 | 130.2 | 2.00× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 832.5 | 417.0 | 2.00× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 993.5 | 497.5 | 2.00× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 7,010.5 | 3,509.0 | 2.00× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,412,175.0 | 706,679.5 | 2.00× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 50,880.0 | 25,460.0 | 2.00× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,036.7 | 2,019.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,100.0 | 2.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 780.0 | 390.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,167.8 | 4,081.5 | 2.00× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 3, float64 | 816.5 | 408.0 | 2.00× faster |
| where | 1,024 elements | 2,306.1 | 1,152.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,030.9 | 2,013.3 | 2.00× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,401,945.3 | 700,058.5 | 2.00× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,230.0 | 2,610.0 | 2.00× faster |
| size | 1,024 elements | 261.5 | 130.5 | 2.00× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,279.2 | 3,133.3 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,338.7 | 668.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 948.2 | 473.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,307.8 | 652.3 | 2.00× faster |
| integer operator.not equal | 1,024 elements, int64 | 841.0 | 419.4 | 2.01× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,839.7 | 3,410.2 | 2.01× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 627.0 | 312.5 | 2.01× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 785,032.2 | 391,205.5 | 2.01× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,409.5 | 1,200.0 | 2.01× faster |
| count nonzero | 3 elements | 347.5 | 173.0 | 2.01× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 975.0 | 485.0 | 2.01× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,404,587.0 | 698,676.5 | 2.01× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,650.0 | 820.0 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 921.7 | 458.0 | 2.01× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,104.5 | 3,032.0 | 2.01× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,035.2 | 2,003.9 | 2.01× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 20,716.7 | 10,283.3 | 2.01× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 135,000.0 | 67,000.0 | 2.01× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 480.5 | 237.7 | 2.02× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 5, float64 | 808.5 | 400.0 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,869.1 | 2,407.0 | 2.02× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 846.0 | 418.0 | 2.02× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 779.5 | 385.0 | 2.02× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 3, float64 | 810.0 | 400.0 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,073.4 | 2,009.8 | 2.03× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 628.5 | 310.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,109.8 | 2,026.6 | 2.03× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 34,787.5 | 17,150.0 | 2.03× faster |
| Column-major output: add | 15 × 9, float64, transposed | 632.2 | 311.5 | 2.03× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,500.0 | 10,100.0 | 2.03× faster |
| Column-major output: square | 15 × 9, float64, transposed | 595.5 | 293.3 | 2.03× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 7,000.0 | 3,445.5 | 2.03× faster |
| Output reuse: sin | 8 × 3, float64 | 463.8 | 228.0 | 2.03× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 893.0 | 439.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,900.0 | 2.03× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,050.0 | 4,937.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,800.0 | 2.04× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,345.8 | 3,116.7 | 2.04× faster |
| Contour: same column | 10,000 × 2, float64 | 245.0 | 120.0 | 2.04× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 3, float64 | 829.0 | 406.0 | 2.04× faster |
| Arguments: astype dtype | 8 × 3, float64 | 381.0 | 186.5 | 2.04× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,213.0 | 4,019.8 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 985.5 | 482.2 | 2.04× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,390.9 | 3,127.3 | 2.04× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,729.2 | 3,291.7 | 2.04× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,365.5 | 667.5 | 2.05× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 378.5 | 185.0 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 969.0 | 473.5 | 2.05× faster |
| Column-major output: square | 16 × 8, float64, transposed | 543.5 | 265.5 | 2.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,572.7 | 3,209.1 | 2.05× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 974.5 | 475.5 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,279.7 | 2,086.3 | 2.05× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 657.5 | 320.5 | 2.05× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 873.5 | 425.5 | 2.05× faster |
| where(condition): 2d | 512 × 2 | 6,170.0 | 3,005.0 | 2.05× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 5, float64 | 847.5 | 412.5 | 2.05× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,458.3 | 3,141.7 | 2.06× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 774.5 | 376.5 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,433.2 | 2,154.7 | 2.06× faster |
| Arguments: bincount minlength | 8 elements | 530.3 | 257.5 | 2.06× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 806.5 | 391.5 | 2.06× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,141.7 | 1,525.0 | 2.06× faster |
| remainder | 3 elements | 447.6 | 217.1 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,380.1 | 3,578.5 | 2.06× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,704.2 | 3,250.0 | 2.06× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 53,733.3 | 26,000.0 | 2.07× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,179.2 | 1,054.2 | 2.07× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 1,006.0 | 486.5 | 2.07× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 640.0 | 309.5 | 2.07× faster |
| Output reuse: floor | 512 × 3, float64 | 826.0 | 399.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 2,900.0 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,039.8 | 1,469.1 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,109.4 | 1,985.2 | 2.07× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,308.3 | 3,045.8 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,800.0 | 2.07× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,967.2 | 949.5 | 2.07× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 998.0 | 481.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,650.4 | 2,719.9 | 2.08× faster |
| empty | 1,024 elements | 241.0 | 116.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,403.1 | 2,118.7 | 2.08× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 856.5 | 412.0 | 2.08× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,103.5 | 1,971.9 | 2.08× faster |
| Output reuse: cos | 8 × 3, float64 | 501.3 | 240.8 | 2.08× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,000.0 | 4,800.0 | 2.08× faster |
| minimum | 1,024 elements | 790.0 | 378.7 | 2.09× faster |
| Output reuse: assign int to bool | 10,000 elements | 593.5 | 284.5 | 2.09× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,391.7 | 3,062.5 | 2.09× faster |
| 2D power with broadcast output | 8 × 3, float64/float64, contiguous | 1,344.1 | 643.8 | 2.09× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,071.9 | 1,949.1 | 2.09× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 815.0 | 390.0 | 2.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 36,075.0 | 17,262.5 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,145.7 | 1,505.1 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 993.0 | 475.0 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,391,328.0 | 665,112.5 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,400.0 | 6,405.0 | 2.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,849.6 | 2,316.0 | 2.09× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,045.6 | 1,931.6 | 2.09× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 140,900.0 | 67,266.7 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,590.6 | 2,189.5 | 2.10× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 872.5 | 416.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,516.8 | 3,583.6 | 2.10× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,820.0 | 5,635.0 | 2.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 935.5 | 445.5 | 2.10× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 536.7 | 255.5 | 2.10× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 923.5 | 439.5 | 2.10× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 7,036.4 | 3,345.5 | 2.10× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,100.0 | 2,900.0 | 2.10× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 887.0 | 421.5 | 2.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 948.5 | 450.5 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,299.2 | 616.4 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,283.2 | 2,030.9 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 997.7 | 472.2 | 2.11× faster |
| integer operator.equal | 1,024 elements, int64 | 845.5 | 400.1 | 2.11× faster |
| integer operator.less | 1,024 elements, int64 | 865.5 | 409.3 | 2.11× faster |
| arctan2 | 3 elements | 464.6 | 219.6 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,075.8 | 1,926.6 | 2.12× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 522.7 | 247.0 | 2.12× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,399.3 | 661.0 | 2.12× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 572.7 | 270.3 | 2.12× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,018.5 | 480.5 | 2.12× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 839.0 | 395.5 | 2.12× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 836.0 | 394.0 | 2.12× faster |
| maximum | 1,024 elements | 818.0 | 385.4 | 2.12× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 597.8 | 281.5 | 2.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,287.0 | 3,430.8 | 2.12× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 576.2 | 271.2 | 2.12× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 893.5 | 420.5 | 2.12× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,116.7 | 1,466.7 | 2.13× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,443.0 | 3,502.5 | 2.13× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 583.5 | 274.5 | 2.13× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,190.0 | 1,500.0 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.7 | 470.5 | 2.13× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,301.8 | 2,962.4 | 2.13× faster |
| square | 3 elements | 418.7 | 196.7 | 2.13× faster |
| Contour: same column | 1,000 × 2, float64 | 230.0 | 108.0 | 2.13× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 607.0 | 284.8 | 2.13× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 115,933.3 | 54,366.7 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,473.0 | 2,564.1 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,172.7 | 1,954.7 | 2.13× faster |
| integer operator.greater | 1,024 elements, int64 | 873.7 | 409.2 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,248.8 | 584.8 | 2.14× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 854.5 | 400.0 | 2.14× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 27,861.5 | 13,037.0 | 2.14× faster |
| positive | 1,024 elements | 811.3 | 379.5 | 2.14× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,540.0 | 720.0 | 2.14× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 602.8 | 281.7 | 2.14× faster |
| Contour: same column | 40 × 2, float64 | 230.0 | 107.5 | 2.14× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 53,000.0 | 24,766.7 | 2.14× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 27,914.0 | 13,038.5 | 2.14× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 53,400.0 | 24,933.3 | 2.14× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,324.8 | 3,885.0 | 2.14× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 53,200.0 | 24,800.0 | 2.15× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,300.0 | 4,800.0 | 2.15× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 128,966.7 | 60,066.7 | 2.15× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 1,010.0 | 470.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,775.8 | 2,221.9 | 2.15× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 127,033.3 | 59,033.3 | 2.15× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,104.2 | 3,300.0 | 2.15× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 898.0 | 417.0 | 2.15× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,129.2 | 3,308.3 | 2.15× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,837.5 | 4,562.5 | 2.16× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,641.5 | 3,543.8 | 2.16× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 603.3 | 279.8 | 2.16× faster |
| squared length | 1,024 elements | 866.2 | 401.5 | 2.16× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,368.4 | 2,024.6 | 2.16× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,600.0 | 3,518.5 | 2.16× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 115,700.0 | 53,533.3 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 889.9 | 411.5 | 2.16× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 150,400.0 | 69,533.3 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 884.5 | 408.8 | 2.16× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 149,866.7 | 69,266.7 | 2.16× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 10,062.5 | 4,650.0 | 2.16× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 129,066.7 | 59,633.3 | 2.16× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,671.5 | 772.0 | 2.17× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 616.2 | 284.5 | 2.17× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 1,000.0 | 461.5 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,798.8 | 1,753.1 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,793.7 | 1,747.3 | 2.17× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,600.0 | 3,500.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,814.8 | 1,755.9 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.2 | 482.8 | 2.17× faster |
| integer remainder | 3 elements, int64 | 419.2 | 192.8 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,783.2 | 1,739.1 | 2.18× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 769.5 | 353.5 | 2.18× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 801.5 | 368.0 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 1,119.6 | 513.8 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 630.9 | 289.5 | 2.18× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 546.3 | 250.5 | 2.18× faster |
| Output reuse: assign float to bool | 10,000 elements | 600.5 | 275.2 | 2.18× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,702,740.0 | 1,696,600.0 | 2.18× faster |
| around.decimals | 1,024 elements | 4,299.8 | 1,969.5 | 2.18× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,212.5 | 4,675.0 | 2.18× faster |
| Column-major output: add | 15 × 9, int64, transposed | 676.5 | 309.5 | 2.19× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,695,200.0 | 1,690,440.0 | 2.19× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 5, float64 | 1,968.5 | 900.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,975.4 | 1,816.8 | 2.19× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 618.7 | 282.8 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,839.5 | 1,754.3 | 2.19× faster |
| Column-major output: add | 16 × 8, int64, transposed | 671.5 | 306.8 | 2.19× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 891.0 | 406.5 | 2.19× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,732,420.0 | 1,702,740.0 | 2.19× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 913.0 | 416.5 | 2.19× faster |
| Output reuse: assign bool to bool | 10,000 elements | 610.5 | 278.5 | 2.19× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 115,966.7 | 52,900.0 | 2.19× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,116.0 | 509.0 | 2.19× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 647.0 | 295.0 | 2.19× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 846.0 | 385.5 | 2.19× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 9,962.5 | 4,537.5 | 2.20× faster |
| Array method: astype | 1,024 elements | 1,000.1 | 455.5 | 2.20× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 115,800.0 | 52,733.3 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,163.5 | 529.5 | 2.20× faster |
| integer mod | 3 elements, int64 | 420.7 | 191.5 | 2.20× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 672.0 | 305.7 | 2.20× faster |
| Contour: isfinite all | 4,096 elements | 2,193.8 | 997.9 | 2.20× faster |
| empty like | 3 elements | 298.0 | 135.5 | 2.20× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: bincount weights | 8 elements | 572.5 | 260.0 | 2.20× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,212.5 | 4,637.5 | 2.20× faster |
| squared length | 128 values, packed bool | 277.5 | 126.0 | 2.20× faster |
| cumprod | 1,024 elements | 4,864.3 | 2,208.5 | 2.20× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,714,420.0 | 1,685,820.0 | 2.20× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,141.7 | 1,425.0 | 2.20× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,454.5 | 3,375.7 | 2.21× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 527,440.0 | 238,760.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,234.0 | 558.6 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 421.8 | 190.9 | 2.21× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 707.0 | 320.0 | 2.21× faster |
| cos | 3 elements | 375.6 | 170.0 | 2.21× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 6,779.2 | 3,066.7 | 2.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 592.5 | 268.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,998.0 | 1,807.4 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,916.4 | 1,769.1 | 2.21× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 857.5 | 387.0 | 2.22× faster |
| floor | 1,024 elements | 707.8 | 319.1 | 2.22× faster |
| sin | 3 elements | 378.1 | 170.4 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 478.2 | 215.5 | 2.22× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,333.3 | 3,304.2 | 2.22× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,860.3 | 5,343.7 | 2.22× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,346.5 | 3,307.3 | 2.22× faster |
| tan | 3 elements | 381.2 | 171.6 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 569.5 | 256.3 | 2.22× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 723.8 | 325.5 | 2.22× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 617.3 | 277.5 | 2.22× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 584.3 | 262.5 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,526.6 | 2,482.8 | 2.23× faster |
| arccos | 3 elements | 392.6 | 176.3 | 2.23× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 519,165.0 | 233,158.0 | 2.23× faster |
| inner | 1,024 elements | 1,070.8 | 480.8 | 2.23× faster |
| bincount | 3 elements | 451.3 | 202.5 | 2.23× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,345.8 | 3,295.8 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 568.0 | 254.7 | 2.23× faster |
| Output reuse: square | 512 × 3, float64 | 803.5 | 360.3 | 2.23× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 690.7 | 309.5 | 2.23× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,730.5 | 11,076.0 | 2.23× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,305.0 | 20,290.0 | 2.23× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,425.0 | 1,533.3 | 2.23× faster |
| sqrt out | 8 elements | 380.0 | 170.0 | 2.24× faster |
| copysign | 3 elements | 470.7 | 210.5 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,312.9 | 2,375.4 | 2.24× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,433.3 | 4,663.3 | 2.24× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 6,912.5 | 3,087.5 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,756.6 | 2,124.2 | 2.24× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 548.5 | 244.8 | 2.24× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 836.5 | 373.0 | 2.24× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 847.0 | 377.5 | 2.24× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 419,158.0 | 186,764.7 | 2.24× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,857.1 | 2,609.5 | 2.24× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,732.0 | 770.7 | 2.25× faster |
| round.decimals | 1,024 elements | 4,277.3 | 1,903.3 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,955.9 | 1,758.6 | 2.25× faster |
| ravel multi index | 1,024 elements | 6,392.0 | 2,841.3 | 2.25× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 450.0 | 200.0 | 2.25× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 6,023.8 | 2,676.2 | 2.25× faster |
| frombuffer.writable | 3 elements | 294.5 | 130.8 | 2.25× faster |
| trunc | 3 elements | 438.2 | 194.5 | 2.25× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 1,003.0 | 445.0 | 2.25× faster |
| fabs | 3 elements | 414.0 | 183.5 | 2.26× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,141.7 | 1,391.7 | 2.26× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 878.5 | 389.0 | 2.26× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 798.5 | 353.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 2,300.0 | 2.26× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 855.0 | 377.5 | 2.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,506.6 | 2,427.3 | 2.27× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,338.5 | 3,671.8 | 2.27× faster |
| mod | 3 elements | 448.0 | 197.1 | 2.27× faster |
| Arguments: empty like shape | 512 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 530,220.0 | 233,220.0 | 2.27× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 881.0 | 387.5 | 2.27× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 583.8 | 256.7 | 2.27× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 574.8 | 252.8 | 2.27× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 425,722.3 | 187,083.5 | 2.28× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 412.0 | 180.7 | 2.28× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 421,220.5 | 184,397.0 | 2.28× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 862.5 | 377.0 | 2.29× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 421,286.7 | 183,931.7 | 2.29× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 461.0 | 201.3 | 2.29× faster |
| Output reuse: assign bool to bool | 576 elements | 500.0 | 218.2 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,968.0 | 2,166.8 | 2.29× faster |
| frombuffer | 1,024 elements | 303.2 | 132.2 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,946.1 | 2,157.0 | 2.29× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 46,089.0 | 20,095.0 | 2.29× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,201.2 | 523.2 | 2.30× faster |
| floor divide | 3 elements | 446.6 | 194.5 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,566.4 | 2,421.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 912.3 | 396.5 | 2.30× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,220.8 | 3,137.5 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,228.9 | 533.2 | 2.30× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 8,466.7 | 3,670.0 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 668.7 | 289.8 | 2.31× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 39,862.5 | 17,275.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,068.0 | 1,762.9 | 2.31× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,654.5 | 1,581.8 | 2.31× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,699.2 | 11,982.8 | 2.31× faster |
| where(condition): 1d | 512 elements | 1,885.0 | 815.0 | 2.31× faster |
| interp.unordered | 1,024 elements | 39,859.0 | 17,230.0 | 2.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 13,187.5 | 5,700.0 | 2.31× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 6,014.3 | 2,595.2 | 2.32× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 9,993.5 | 4,311.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 115,833.3 | 49,933.3 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,067.2 | 1,753.1 | 2.32× faster |
| rint | 3 elements | 461.0 | 198.5 | 2.32× faster |
| isnan | 3 elements | 406.0 | 174.7 | 2.32× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 110,133.3 | 47,400.0 | 2.32× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,546.5 | 3,245.7 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 659.4 | 283.6 | 2.33× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 417.5 | 179.5 | 2.33× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,416.5 | 3,185.5 | 2.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 13,287.5 | 5,700.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 490.0 | 210.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 2,100.0 | 2.33× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,287.5 | 3,120.8 | 2.34× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,264.5 | 541.5 | 2.34× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,308.3 | 1,416.7 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 926.0 | 396.5 | 2.34× faster |
| prod | 1,024 elements | 2,377.5 | 1,018.0 | 2.34× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 927.5 | 397.0 | 2.34× faster |
| minimum | 512 × 1, float64 | 677.0 | 289.5 | 2.34× faster |
| mean: empty rows | 10,000 elements | 14,443.2 | 6,173.0 | 2.34× faster |
| fmin | 3 elements | 505.0 | 215.8 | 2.34× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 2,050.0 | 2.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,859.4 | 2,075.0 | 2.34× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 9,000.8 | 3,842.7 | 2.34× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,069.1 | 456.3 | 2.34× faster |
| Output reuse: concatenate | 8 × 3, float64 | 901.7 | 384.8 | 2.34× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 6,061.9 | 2,585.7 | 2.34× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 7,695.5 | 3,281.5 | 2.35× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,120.0 | 1,330.0 | 2.35× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 939.5 | 400.0 | 2.35× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,672.7 | 1,563.6 | 2.35× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,150.3 | 3,469.8 | 2.35× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 111,600.0 | 47,500.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 936.5 | 398.5 | 2.35× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 39,662.5 | 16,862.5 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,807.8 | 2,043.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,650.0 | 2,400.0 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,761.3 | 2,020.7 | 2.36× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,140.0 | 7,692.5 | 2.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 13,412.5 | 5,687.5 | 2.36× faster |
| signbit | 3 elements | 432.5 | 183.3 | 2.36× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 6,271.4 | 2,657.1 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 938.3 | 397.5 | 2.36× faster |
| fmax | 3 elements | 505.7 | 214.3 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 429,722.0 | 181,974.0 | 2.36× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,532.6 | 3,612.6 | 2.36× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 450,862.0 | 190,750.0 | 2.36× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 467.5 | 197.7 | 2.36× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 6,261.9 | 2,647.6 | 2.37× faster |
| Contour: fill rows | 40 × 2, float64 | 747.5 | 316.0 | 2.37× faster |
| isinf | 3 elements | 408.0 | 172.3 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,732.8 | 731.5 | 2.37× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 49,400.0 | 20,833.3 | 2.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,200.0 | 21,166.7 | 2.37× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,508,980.0 | 1,057,720.0 | 2.37× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,442.3 | 3,558.8 | 2.37× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 452,918.0 | 190,860.0 | 2.37× faster |
| frombuffer.writable | 1,024 elements | 311.5 | 131.3 | 2.37× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 800.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.37× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 6,176.2 | 2,600.0 | 2.38× faster |
| hypot | 3 elements | 409.6 | 172.4 | 2.38× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 434,952.0 | 182,948.0 | 2.38× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,431.7 | 1,022.8 | 2.38× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 745.8 | 313.5 | 2.38× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,241.9 | 3,462.7 | 2.38× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 49,666.7 | 20,866.7 | 2.38× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,000.0 | 6,300.0 | 2.38× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 6,452.4 | 2,709.5 | 2.38× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,560,960.0 | 1,074,860.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,350.0 | 2.38× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 13,737.5 | 5,762.5 | 2.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 13,125.0 | 5,500.0 | 2.39× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,084.3 | 24,745.7 | 2.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,890.5 | 2,466.7 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,256.6 | 526.2 | 2.39× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,200.0 | 7,200.0 | 2.39× faster |
| Array protocol: pickle | 3 int64 elements | 5,098.7 | 2,134.2 | 2.39× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,550.2 | 9,016.5 | 2.39× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 468,080.0 | 195,840.0 | 2.39× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 111,633.3 | 46,700.0 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.5 | 452.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 6,152.4 | 2,571.4 | 2.39× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,410.4 | 1,425.0 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 13,225.0 | 5,525.0 | 2.39× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 7,846.5 | 3,278.0 | 2.39× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,499.2 | 3,549.8 | 2.39× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 476.5 | 199.0 | 2.39× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 6,204.8 | 2,590.5 | 2.40× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 6,538.1 | 2,728.6 | 2.40× faster |
| Output reuse: isinf | 512 × 3, float64 | 696.7 | 290.7 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,199.2 | 2,168.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,445.3 | 1,436.3 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 48,400.0 | 20,166.7 | 2.40× faster |
| count nonzero | 128 values, packed bool | 292.5 | 121.8 | 2.40× faster |
| Output reuse: isfinite | 512 × 3, float64 | 714.2 | 297.3 | 2.40× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 19,936.4 | 8,290.9 | 2.40× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,005.3 | 1,664.9 | 2.41× faster |
| Array method: flatten | 3 elements | 282.8 | 117.5 | 2.41× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,343.7 | 1,389.6 | 2.41× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 643.0 | 267.0 | 2.41× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,065,680.0 | 856,820.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,461.3 | 1,850.4 | 2.41× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 473,580.0 | 196,200.0 | 2.41× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,694.5 | 10,230.5 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,285.0 | 1,360.0 | 2.42× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 19,900.0 | 8,236.4 | 2.42× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 667.0 | 276.0 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,339.8 | 554.3 | 2.42× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,945.0 | 2,873.0 | 2.42× faster |
| ndim | 3 elements | 220.0 | 91.0 | 2.42× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,518.0 | 1,041.0 | 2.42× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,978.0 | 1,230.0 | 2.42× faster |
| Output reuse: add | 1,024 elements, packed float64 | 677.5 | 279.8 | 2.42× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,778.3 | 6,512.3 | 2.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 6,461.9 | 2,666.7 | 2.42× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,388.0 | 572.5 | 2.42× faster |
| unravel index | 3 elements | 1,007.5 | 415.5 | 2.42× faster |
| Output reuse: assign float to bool | 576 elements | 505.0 | 208.3 | 2.42× faster |
| ndim | 1,024 elements | 219.5 | 90.5 | 2.43× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 6,076.2 | 2,504.8 | 2.43× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 21,300.0 | 8,772.7 | 2.43× faster |
| Output reuse: isnan | 512 × 3, float64 | 666.5 | 274.5 | 2.43× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,647,360.0 | 678,040.0 | 2.43× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,124.6 | 1,696.5 | 2.43× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 24,872.0 | 10,225.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,457.4 | 1,420.7 | 2.43× faster |
| Output reuse: assign int to bool | 576 elements | 505.0 | 207.5 | 2.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 13,600.0 | 5,587.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 6,185.0 | 2,540.0 | 2.44× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,821.6 | 2,794.7 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,849.6 | 1,985.9 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,756.2 | 718.8 | 2.44× faster |
| integer positive | 1,024 elements, int64 | 928.8 | 380.0 | 2.44× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 397,956.5 | 162,743.0 | 2.45× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,482.3 | 3,467.9 | 2.45× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,060,200.0 | 1,250,900.0 | 2.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,330.5 | 543.8 | 2.45× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 9,337.7 | 3,815.6 | 2.45× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,120.8 | 1,683.3 | 2.45× faster |
| operator.matmul | 1,024 elements | 1,032.0 | 421.5 | 2.45× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,855.0 | 1,166.0 | 2.45× faster |
| Output reuse: square | 8 × 3, float64 | 399.7 | 163.3 | 2.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 13,412.5 | 5,475.0 | 2.45× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 620.0 | 2.45× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 62,218.0 | 25,365.0 | 2.45× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 6,147.6 | 2,504.8 | 2.45× faster |
| Array method: copy | 3 elements | 264.1 | 107.5 | 2.46× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,418.7 | 1,391.7 | 2.46× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,710.9 | 3,545.7 | 2.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 75,700.0 | 30,800.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,884.8 | 1,987.1 | 2.46× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 9,521.8 | 3,873.2 | 2.46× faster |
| frombuffer | 3 elements | 322.8 | 131.3 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 710.9 | 289.1 | 2.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 72,166.7 | 29,333.3 | 2.46× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,049.1 | 1,645.6 | 2.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 73,766.7 | 29,966.7 | 2.46× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,193.5 | 2,921.5 | 2.46× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 75,233.3 | 30,533.3 | 2.46× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,129.5 | 458.2 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,403.9 | 2,192.2 | 2.47× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 62,508.5 | 25,347.5 | 2.47× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 989.3 | 401.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,898.8 | 1,985.2 | 2.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,650.0 | 3,100.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,788.0 | 723.5 | 2.47× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 385,420.0 | 155,920.0 | 2.47× faster |
| Output reuse: assign bool to float | 576 elements | 555.7 | 224.8 | 2.47× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,312.5 | 530.8 | 2.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,100.0 | 2.48× faster |
| matmul | 1,024 elements | 1,096.4 | 442.7 | 2.48× faster |
| radians | 3 elements | 375.1 | 151.4 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| rad2deg | 3 elements | 374.6 | 151.0 | 2.48× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 396,880.7 | 159,858.0 | 2.48× faster |
| degrees | 3 elements | 375.9 | 151.4 | 2.48× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,440.0 | 580.0 | 2.48× faster |
| add | 3 elements | 408.1 | 164.2 | 2.49× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,576.5 | 1,036.5 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 933.2 | 375.3 | 2.49× faster |
| Arguments: full array fill | 8 × 3, float64 | 763.0 | 306.5 | 2.49× faster |
| reshape | 1,024 elements | 731.5 | 293.7 | 2.49× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 404,878.0 | 162,484.7 | 2.49× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,537.0 | 616.7 | 2.49× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 40,633.3 | 16,300.0 | 2.49× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,200.0 | 7,300.0 | 2.49× faster |
| 2D vector negation | pre-existing rows | 428.4 | 171.8 | 2.49× faster |
| deg2rad | 3 elements | 375.5 | 150.6 | 2.49× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 420,546.0 | 168,602.0 | 2.49× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 71,933.3 | 28,833.3 | 2.49× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,101,220.0 | 1,243,060.0 | 2.49× faster |
| nonzero | 3 elements | 626.5 | 251.0 | 2.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 73,800.0 | 29,566.7 | 2.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 6,495.2 | 2,600.0 | 2.50× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,773.8 | 3,511.4 | 2.50× faster |
| Output reuse: logical and: rank 2, same shape, right | 2,048 × 3, bool | 590.0 | 236.0 | 2.50× faster |
| Contour: readonly view | 1,000 × 2, float64 | 287.5 | 115.0 | 2.50× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,095.8 | 1,637.5 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,280.5 | 511.7 | 2.50× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 420,516.7 | 168,015.3 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,972.3 | 1,984.4 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 636.7 | 253.9 | 2.51× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,087.7 | 1,629.8 | 2.51× faster |
| Contour: readonly view | 12 × 2, float64 | 288.5 | 115.0 | 2.51× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,011,240.0 | 402,760.0 | 2.51× faster |
| Contour: readonly view | 36 × 2, float64 | 289.0 | 115.0 | 2.51× faster |
| Contour: readonly view | 100 × 2, float64 | 289.0 | 115.0 | 2.51× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,134,200.0 | 1,247,000.0 | 2.51× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 421,944.0 | 167,840.0 | 2.51× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,789.5 | 3,495.9 | 2.51× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,731.0 | 3,470.6 | 2.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,800.0 | 3,100.0 | 2.52× faster |
| squeeze | 1 × 16 × 64 | 403.7 | 160.2 | 2.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 21,354.5 | 8,472.7 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,150.0 | 7,200.0 | 2.52× faster |
| Output reuse: logical or: rank 2, same shape, right | 2,048 × 3, bool | 590.0 | 234.0 | 2.52× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,105,120.0 | 1,230,140.0 | 2.52× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,629.0 | 3,018.5 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 627.3 | 248.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 898.8 | 355.3 | 2.53× faster |
| Output reuse: logical or: rank 2, same shape, left | 2,048 × 3, bool | 592.0 | 234.0 | 2.53× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,203.5 | 1,661.4 | 2.53× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 39,933.3 | 15,766.7 | 2.53× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 21,736.4 | 8,581.8 | 2.53× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,254.5 | 8,763.6 | 2.54× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,479,800.0 | 1,369,560.0 | 2.54× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 421,527.3 | 165,723.5 | 2.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 74,966.7 | 29,466.7 | 2.54× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,890.5 | 3,493.3 | 2.54× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,247,480.0 | 1,275,640.0 | 2.55× faster |
| transpose | 16 × 64 | 421.5 | 165.5 | 2.55× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 384,200.0 | 150,780.0 | 2.55× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,970.2 | 2,735.0 | 2.55× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 502,420.0 | 197,060.0 | 2.55× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,801.1 | 3,451.5 | 2.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| integer true divide | 1,024 elements, int64 | 2,561.9 | 1,004.1 | 2.55× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 900.0 | 2.56× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,720.0 | 13,192.5 | 2.56× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 128,966.7 | 50,433.3 | 2.56× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 900.2 | 352.0 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 741.4 | 289.8 | 2.56× faster |
| integer divide | 1,024 elements, int64 | 2,571.8 | 1,005.1 | 2.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,744.5 | 681.7 | 2.56× faster |
| Output reuse: logical and: rank 2, same shape, separate | 2,048 × 3, bool | 604.0 | 236.0 | 2.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 140,033.3 | 54,700.0 | 2.56× faster |
| array | 3 elements | 384.8 | 150.2 | 2.56× faster |
| isinf | 1,024 elements | 710.5 | 277.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,672.9 | 652.1 | 2.57× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,843.9 | 1,498.2 | 2.57× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,884.2 | 3,462.7 | 2.57× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 402,818.0 | 156,952.0 | 2.57× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 154,600.0 | 60,100.0 | 2.57× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 158,633.3 | 61,666.7 | 2.57× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,267,720.0 | 1,270,140.0 | 2.57× faster |
| Output reuse: trunc | 512 × 3, float64 | 802.2 | 311.7 | 2.57× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 9,265.5 | 3,594.5 | 2.58× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,857.9 | 1,496.5 | 2.58× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,158.3 | 1,612.5 | 2.58× faster |
| Output reuse: logical and: rank 2, same shape, left | 2,048 × 3, bool | 604.0 | 234.0 | 2.58× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 157,733.3 | 61,100.0 | 2.58× faster |
| transpose | 1 × 3 | 417.8 | 161.7 | 2.58× faster |
| isfinite | 1,024 elements | 742.0 | 287.3 | 2.58× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 158,733.3 | 61,433.3 | 2.58× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 35,727.0 | 13,817.2 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 737.5 | 285.2 | 2.59× faster |
| Output reuse: assign int to float | 576 elements | 577.5 | 223.3 | 2.59× faster |
| Arguments: fromiter count | 8 Python integers | 806.0 | 311.5 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,264.1 | 487.9 | 2.59× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,805.3 | 1,468.4 | 2.59× faster |
| isnan | 1,024 elements | 677.5 | 261.3 | 2.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,871.9 | 721.1 | 2.60× faster |
| Array method: readonly_view | 1,024 elements | 262.3 | 101.0 | 2.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,629.7 | 1,011.8 | 2.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 12,915.5 | 4,969.0 | 2.60× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 419,998.0 | 161,288.0 | 2.60× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,447.5 | 555.8 | 2.60× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 128,900.0 | 49,466.7 | 2.61× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,608.7 | 2,535.8 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,291.0 | 495.3 | 2.61× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 33,711.0 | 12,932.5 | 2.61× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,223.7 | 2,770.5 | 2.61× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 458,968.5 | 175,804.5 | 2.61× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,573.0 | 602.5 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,294.9 | 495.7 | 2.61× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,552.6 | 1,742.1 | 2.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 75,100.0 | 28,733.3 | 2.61× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,352.4 | 900.0 | 2.61× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,781.0 | 2,976.2 | 2.61× faster |
| Array method: readonly_view | 3 elements | 268.0 | 102.5 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,280.1 | 489.5 | 2.62× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,300.0 | 2.62× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,494.5 | 571.0 | 2.62× faster |
| integer operator.remainder | 3 elements, int64 | 471.5 | 180.1 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 75,300.0 | 28,766.7 | 2.62× faster |
| true divide | 3 elements | 425.0 | 162.3 | 2.62× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,400.8 | 916.5 | 2.62× faster |
| empty like | 1,024 elements | 344.5 | 131.5 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,651.2 | 2,538.7 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 75,400.0 | 28,766.7 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 75,066.7 | 28,633.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 75,766.7 | 28,900.0 | 2.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 26,775.0 | 10,212.5 | 2.62× faster |
| concatenate | 3 elements | 718.0 | 273.8 | 2.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 27,087.5 | 10,325.0 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 426.5 | 162.5 | 2.62× faster |
| Output reuse: assign int to int | 576 elements | 572.2 | 218.0 | 2.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 75,166.7 | 28,633.3 | 2.63× faster |
| integer positive | 3 elements, int64 | 377.6 | 143.8 | 2.63× faster |
| trunc | 1,024 elements | 829.3 | 315.2 | 2.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,315.0 | 1,260.0 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,265.6 | 480.9 | 2.63× faster |
| fmin.different | 3 elements | 468.5 | 178.0 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,707.8 | 2,548.4 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,029.3 | 391.0 | 2.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,456.9 | 1,692.3 | 2.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 75,566.7 | 28,633.3 | 2.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 26,662.5 | 10,100.0 | 2.64× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,057.9 | 1,536.8 | 2.64× faster |
| Output reuse: logical or: rank 2, same shape, separate | 2,048 × 3, bool | 618.0 | 234.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,588.7 | 1,358.6 | 2.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 76,466.7 | 28,933.3 | 2.64× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,061.5 | 4,563.5 | 2.64× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 26,800.0 | 10,137.5 | 2.64× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,870.0 | 2,220.0 | 2.64× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,319.2 | 4,279.3 | 2.65× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 326.6 | 123.4 | 2.65× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,154.4 | 1,570.2 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,427.3 | 1,295.3 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,794.5 | 677.7 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,462.9 | 1,307.4 | 2.65× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,413.0 | 910.5 | 2.65× faster |
| divide | 3 elements | 399.6 | 150.7 | 2.65× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,368.4 | 1,647.4 | 2.65× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 880.3 | 331.7 | 2.65× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 9,331.5 | 3,516.5 | 2.65× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 26,937.5 | 10,150.0 | 2.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 141,666.7 | 53,333.3 | 2.66× faster |
| interp.periodic | 1,024 elements | 51,897.3 | 19,523.0 | 2.66× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,477.2 | 1,684.2 | 2.66× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,403.5 | 1,656.1 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,206.6 | 1,581.2 | 2.66× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,194.7 | 1,575.4 | 2.66× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 213,707,683.3 | 80,254,333.3 | 2.66× faster |
| reshape | 3 elements | 736.8 | 276.5 | 2.66× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 69,199.7 | 25,962.8 | 2.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 27,325.0 | 10,250.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,475.5 | 1,678.8 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| in-place multiply | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 587,772.0 | 220,400.5 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,023.0 | 383.6 | 2.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 27,250.0 | 10,212.5 | 2.67× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,594.7 | 1,719.3 | 2.67× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 589,715.0 | 220,621.0 | 2.67× faster |
| sqrt | 3 elements | 371.0 | 138.8 | 2.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,064.0 | 4,887.0 | 2.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 27,100.0 | 10,137.5 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,030.1 | 385.2 | 2.67× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 590,963.7 | 220,944.7 | 2.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,540.0 | 1,696.9 | 2.68× faster |
| integer add | 3 elements, int64 | 399.4 | 149.3 | 2.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 590,457.7 | 220,502.7 | 2.68× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 759.5 | 283.5 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,032.4 | 385.2 | 2.68× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,361.9 | 881.0 | 2.68× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 628.0 | 234.0 | 2.68× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,158.3 | 804.2 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 318.8 | 118.7 | 2.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 4,670.8 | 1,740.0 | 2.68× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,439.5 | 908.5 | 2.69× faster |
| fromiter | 3 elements | 700.3 | 260.7 | 2.69× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 672,978.8 | 250,590.5 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,315.6 | 489.8 | 2.69× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 77,300.0 | 28,766.7 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.8 | 388.3 | 2.69× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,904.8 | 2,568.3 | 2.69× faster |
| floor | 3 elements | 383.4 | 142.6 | 2.69× faster |
| logical and | 3 elements | 411.3 | 152.9 | 2.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,553.8 | 1,692.3 | 2.69× faster |
| integer maximum | 3 elements, int64 | 419.7 | 155.9 | 2.69× faster |
| atleast 1d | 1,024 elements | 284.0 | 105.3 | 2.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 461.5 | 171.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 1,778.1 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 458,445.3 | 169,703.0 | 2.70× faster |
| integer abs | 3 elements, int64 | 379.2 | 140.3 | 2.70× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,607.7 | 1,704.6 | 2.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 4,715.4 | 1,743.1 | 2.71× faster |
| bitwise and | 3 elements | 405.4 | 149.9 | 2.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| multiply | 3 elements | 414.4 | 153.1 | 2.71× faster |
| logical or | 3 elements | 412.1 | 152.3 | 2.71× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,533.3 | 1,675.0 | 2.71× faster |
| left shift | 3 elements | 403.4 | 149.0 | 2.71× faster |
| Output reuse: rint | 512 × 3, float64 | 791.2 | 292.2 | 2.71× faster |
| atleast 1d | 3 elements | 285.0 | 105.3 | 2.71× faster |
| integer absolute | 3 elements, int64 | 379.0 | 139.9 | 2.71× faster |
| integer subtract | 3 elements, int64 | 402.7 | 148.6 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,364.1 | 503.1 | 2.71× faster |
| logical xor | 3 elements | 409.0 | 150.8 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,320.7 | 486.7 | 2.71× faster |
| maximum | 3 elements | 416.9 | 153.6 | 2.71× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,142.1 | 1,526.3 | 2.71× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 131,266.7 | 48,366.7 | 2.71× faster |
| bitwise xor | 3 elements | 405.9 | 149.5 | 2.71× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,412.5 | 1,625.0 | 2.72× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,229.2 | 820.8 | 2.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,904.0 | 1,068.7 | 2.72× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 636.0 | 234.0 | 2.72× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 49,200.0 | 18,100.0 | 2.72× faster |
| right shift | 3 elements | 408.1 | 150.1 | 2.72× faster |
| concatenate | 1,024 elements | 1,222.5 | 449.5 | 2.72× faster |
| positive | 3 elements | 381.5 | 140.2 | 2.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,045.7 | 384.4 | 2.72× faster |
| Output reuse: ceil | 512 × 3, float64 | 793.3 | 291.5 | 2.72× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 518,420.0 | 190,500.0 | 2.72× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,409.2 | 1,620.0 | 2.72× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,254.0 | 2,664.0 | 2.72× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,560.0 | 940.0 | 2.72× faster |
| Output reuse: assign bool to int | 576 elements | 598.0 | 219.5 | 2.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 48,766.7 | 17,900.0 | 2.72× faster |
| rint | 1,024 elements | 830.5 | 304.7 | 2.73× faster |
| Output reuse: negative | 512 × 3, float64 | 819.7 | 300.8 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,809.8 | 1,764.5 | 2.73× faster |
| integer minimum | 3 elements, int64 | 422.0 | 154.4 | 2.73× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 9,157.5 | 3,351.5 | 2.73× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,467.5 | 903.0 | 2.73× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 12,508.0 | 4,577.0 | 2.73× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 9,933.2 | 3,634.6 | 2.73× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 49,466.7 | 18,100.0 | 2.73× faster |
| 3D vector absolute value | pre-existing rows | 400.1 | 146.4 | 2.73× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 456,327.5 | 166,943.7 | 2.73× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 666,113.8 | 243,669.0 | 2.73× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,511.5 | 918.5 | 2.73× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,518.5 | 921.0 | 2.73× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 145,566.7 | 53,200.0 | 2.74× faster |
| bitwise invert | 3 elements | 375.5 | 137.2 | 2.74× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,195.8 | 1,533.3 | 2.74× faster |
| ceil | 3 elements | 385.0 | 140.6 | 2.74× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,327.3 | 2,676.0 | 2.74× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 37,512.5 | 13,700.0 | 2.74× faster |
| integer negative | 3 elements, int64 | 384.6 | 140.5 | 2.74× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,546.2 | 564.6 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.0 | 434.4 | 2.74× faster |
| Output reuse: assign float to float | 576 elements | 587.5 | 214.2 | 2.74× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 142,066.7 | 51,766.7 | 2.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 11,109.5 | 4,047.6 | 2.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 310.9 | 113.3 | 2.74× faster |
| atleast 2d | 3 elements | 512.2 | 186.5 | 2.75× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 11,095.2 | 4,038.1 | 2.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 143,366.7 | 52,166.7 | 2.75× faster |
| bitwise not | 3 elements | 378.4 | 137.6 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,340.2 | 487.5 | 2.75× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 48,400.0 | 17,600.0 | 2.75× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,200.0 | 2.75× faster |
| integer multiply | 3 elements, int64 | 408.0 | 148.3 | 2.75× faster |
| Output reuse: sign | 512 × 3, float64 | 1,561.8 | 567.7 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 331.3 | 120.3 | 2.75× faster |
| shape | 3 elements | 243.0 | 88.2 | 2.75× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 650.0 | 236.0 | 2.75× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,460.0 | 530.0 | 2.75× faster |
| Output reuse: abs | 512 × 3, float64 | 789.3 | 286.5 | 2.75× faster |
| Output reuse: radians | 8 × 3, float64 | 416.0 | 151.0 | 2.75× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,175.5 | 2,604.5 | 2.76× faster |
| nonzero | 1,024 elements | 4,617.2 | 1,675.7 | 2.76× faster |
| invert | 3 elements | 378.4 | 137.3 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,354.3 | 491.4 | 2.76× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,784.5 | 2,823.0 | 2.76× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,775.4 | 1,006.2 | 2.76× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,139,480.0 | 1,137,200.0 | 2.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,413.7 | 1,598.0 | 2.76× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 9,141.5 | 3,309.5 | 2.76× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 9,997.7 | 3,619.0 | 2.76× faster |
| shape | 1,024 elements | 243.3 | 88.0 | 2.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,465.7 | 530.2 | 2.76× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,915.0 | 1,054.0 | 2.77× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,777.2 | 1,726.3 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 401.0 | 144.9 | 2.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,252.8 | 2,619.3 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,125.4 | 1,850.8 | 2.77× faster |
| subtract | 1,024 elements | 785.6 | 283.6 | 2.77× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,940.0 | 700.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,206.6 | 1,517.6 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,280.1 | 461.7 | 2.77× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,501.0 | 4,147.0 | 2.77× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,749.5 | 22,985.2 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,324.6 | 477.3 | 2.77× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 146,766.7 | 52,866.7 | 2.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 329.7 | 118.7 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.1 | 410.2 | 2.78× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 1,404.0 | 505.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 4,713.8 | 1,696.9 | 2.78× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 145,433.3 | 52,333.3 | 2.78× faster |
| Output reuse: positive | 8 × 3, float64 | 397.5 | 142.7 | 2.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 11,233.3 | 4,033.3 | 2.79× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,549.1 | 1,633.3 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: isfinite | 8 × 3, float64 | 426.5 | 153.0 | 2.79× faster |
| arange | 3 elements | 403.2 | 144.6 | 2.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,304.8 | 4,052.4 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.8 | 681.3 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,293.0 | 463.3 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 11,219.0 | 4,019.0 | 2.79× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: logical not | 8 × 3, float64 | 406.3 | 145.5 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,135.5 | 406.6 | 2.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 11,304.8 | 4,047.6 | 2.79× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,915,320.0 | 685,720.0 | 2.79× faster |
| Output reuse: assign float to int | 576 elements | 615.3 | 220.3 | 2.79× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 10,110.1 | 3,619.2 | 2.79× faster |
| atleast 2d | 1,024 elements | 518.2 | 185.5 | 2.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 27,137.5 | 9,712.5 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,827.7 | 1,727.0 | 2.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 27,187.5 | 9,725.0 | 2.80× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,147,740.0 | 1,125,500.0 | 2.80× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,257.0 | 2,237.0 | 2.80× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 323.4 | 115.6 | 2.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,656.9 | 1,663.1 | 2.80× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,485.0 | 530.0 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,759.8 | 1,697.7 | 2.80× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,053.8 | 1,801.5 | 2.81× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,480.0 | 4,447.5 | 2.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 461.7 | 164.5 | 2.81× faster |
| minimum | 3 elements | 428.8 | 152.7 | 2.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 26,712.5 | 9,512.5 | 2.81× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,493.0 | 531.5 | 2.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.8 | 424.2 | 2.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 11,628.6 | 4,138.1 | 2.81× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,394.7 | 2,631.2 | 2.81× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,724.5 | 4,881.0 | 2.81× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,144.5 | 407.0 | 2.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 26,750.0 | 9,512.5 | 2.81× faster |
| Output reuse: degrees | 8 × 3, float64 | 442.3 | 157.2 | 2.81× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,687.7 | 1,666.7 | 2.81× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,344.3 | 2,609.8 | 2.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,404.8 | 4,052.4 | 2.81× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 11,633.3 | 4,133.3 | 2.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,371.4 | 4,038.1 | 2.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,194.9 | 424.2 | 2.82× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,764.0 | 1,336.0 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.3 | 403.1 | 2.82× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,638.1 | 4,128.6 | 2.82× faster |
| bitwise or | 3 elements | 418.6 | 148.5 | 2.82× faster |
| sign | 3 elements | 384.1 | 136.2 | 2.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 4,803.1 | 1,703.1 | 2.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 417.5 | 148.0 | 2.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 4,995.4 | 1,770.8 | 2.82× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 10,015.4 | 3,548.7 | 2.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,451.6 | 1,576.6 | 2.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 401.8 | 142.2 | 2.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 511,020.0 | 180,920.0 | 2.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 27,725.0 | 9,812.5 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,298.0 | 459.4 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,982.5 | 701.5 | 2.83× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,012.8 | 3,542.3 | 2.83× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 145,033.3 | 51,300.0 | 2.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,016.9 | 1,773.8 | 2.83× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 139,633.3 | 49,333.3 | 2.83× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,005.0 | 3,181.0 | 2.83× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 37,512.5 | 13,250.0 | 2.83× faster |
| Array protocol: contains | 1,024 int64 elements | 2,125.5 | 750.7 | 2.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 26,337.5 | 9,300.0 | 2.83× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 52,306.5 | 18,463.5 | 2.83× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,453.1 | 1,218.7 | 2.83× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,200.0 | 2.83× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 52,291.5 | 18,446.5 | 2.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 27,675.0 | 9,762.5 | 2.83× faster |
| Array method: flatten | 1,024 elements | 502.2 | 177.1 | 2.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 26,975.0 | 9,512.5 | 2.84× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,292.7 | 2,570.5 | 2.84× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,376.0 | 3,655.8 | 2.84× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 874.2 | 308.0 | 2.84× faster |
| Array method: copy | 1,024 elements | 502.3 | 176.9 | 2.84× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 13,763.0 | 4,848.0 | 2.84× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 11,181.0 | 3,938.1 | 2.84× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.6 | 402.3 | 2.84× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 37,062.5 | 13,050.0 | 2.84× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,506.8 | 2,643.0 | 2.84× faster |
| square | 1,024 elements | 820.3 | 288.8 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 4,815.4 | 1,693.8 | 2.84× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,324,180.0 | 465,680.0 | 2.84× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,516.7 | 1,587.5 | 2.85× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 9,998.3 | 3,512.6 | 2.85× faster |
| operator.floordiv | 3 elements | 505.7 | 177.6 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,315.2 | 461.7 | 2.85× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,336.5 | 2,574.5 | 2.85× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,765.0 | 2,724.0 | 2.85× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 78,680.0 | 27,600.0 | 2.85× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,195,440.0 | 1,120,880.0 | 2.85× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,400.7 | 3,647.8 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,145.3 | 401.6 | 2.85× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,179,900.0 | 1,114,780.0 | 2.85× faster |
| Output reuse: divide: rank 3, same shape, separate | 1,000 × 100 × 3, float64 | 142,022.0 | 49,768.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,439.5 | 504.3 | 2.85× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,036.9 | 1,764.6 | 2.85× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 11,481.0 | 4,019.0 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,448.8 | 1,557.0 | 2.86× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 37,612.5 | 13,162.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,353.1 | 473.4 | 2.86× faster |
| logical not | 3 elements | 391.9 | 137.1 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,338.7 | 468.4 | 2.86× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,488.5 | 520.8 | 2.86× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 746,900.0 | 261,240.0 | 2.86× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,151.6 | 402.7 | 2.86× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 19,781.8 | 6,918.2 | 2.86× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,884.0 | 1,008.0 | 2.86× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,016,020.0 | 1,403,540.0 | 2.86× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 9,991.7 | 3,491.7 | 2.86× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,091.5 | 3,177.0 | 2.86× faster |
| divmod | 3 elements | 1,084.5 | 378.9 | 2.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 4,853.8 | 1,695.4 | 2.86× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,480.0 | 4,009.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,318.0 | 460.2 | 2.86× faster |
| 3D vector negation | pre-existing rows | 432.6 | 151.0 | 2.87× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,054.5 | 7,345.5 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,422.3 | 1,193.8 | 2.87× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 4,070.0 | 1,418.0 | 2.87× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,292,980.0 | 450,180.0 | 2.87× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 11,785.7 | 4,095.2 | 2.88× faster |
| 2D vector unary plus | pre-existing rows | 417.7 | 145.1 | 2.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 426.8 | 148.3 | 2.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 428.3 | 148.8 | 2.88× faster |
| absolute | 3 elements | 392.7 | 136.4 | 2.88× faster |
| abs | 3 elements | 395.0 | 137.1 | 2.88× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,163.0 | 403.5 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,160.9 | 402.3 | 2.89× faster |
| 3D vector unary plus | pre-existing rows | 417.0 | 144.5 | 2.89× faster |
| ceil | 1,024 elements | 715.9 | 248.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,314.1 | 454.7 | 2.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,750.0 | 9,600.0 | 2.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,294.1 | 447.7 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 1,400.0 | 2.89× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,430.3 | 3,605.5 | 2.89× faster |
| column stack | 1,024 elements | 3,307.0 | 1,143.0 | 2.89× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 6,400.0 | 2,210.0 | 2.90× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,713.8 | 936.9 | 2.90× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 10,612.0 | 3,657.5 | 2.90× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,521.1 | 1,557.9 | 2.90× faster |
| Output reuse: invert | 8 × 3, int64 | 409.2 | 141.0 | 2.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,737.5 | 598.5 | 2.90× faster |
| 3D vector subtraction | pre-existing rows | 486.2 | 167.5 | 2.90× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,487.7 | 1,543.9 | 2.91× faster |
| normalize | 1,024 elements | 3,105.4 | 1,068.2 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,173.4 | 1,435.2 | 2.91× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 20,681.8 | 7,109.1 | 2.91× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 41,736.3 | 14,339.8 | 2.91× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,326.0 | 3,199.2 | 2.92× faster |
| Arguments: array dtype | 512 × 3, int64 | 128,945.0 | 44,230.0 | 2.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 409.7 | 140.5 | 2.92× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,542.9 | 6,700.0 | 2.92× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,452.0 | 3,582.2 | 2.92× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,533.3 | 3,952.4 | 2.92× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,620.8 | 1,583.3 | 2.92× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 4,006.0 | 1,372.0 | 2.92× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,345.5 | 7,309.1 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,020.3 | 349.2 | 2.92× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,063.6 | 7,209.1 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,044.5 | 357.4 | 2.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,457.1 | 7,000.0 | 2.92× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,309.5 | 448.0 | 2.92× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,748.5 | 1,623.7 | 2.92× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,055.9 | 360.9 | 2.93× faster |
| 3D vector component-wise division | pre-existing rows | 480.3 | 164.0 | 2.93× faster |
| subtract | 3 elements | 450.4 | 153.7 | 2.93× faster |
| Output reuse: abs | 8 × 3, float64 | 388.2 | 132.5 | 2.93× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,181.3 | 403.1 | 2.93× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,622.8 | 1,577.2 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,338.3 | 456.3 | 2.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,000.0 | 6,814.3 | 2.94× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,214.3 | 6,885.7 | 2.94× faster |
| negative | 3 elements | 398.3 | 135.6 | 2.94× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 49,448.0 | 16,832.3 | 2.94× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,580.5 | 9,722.0 | 2.94× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,901.8 | 1,666.7 | 2.94× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 80,370.0 | 27,314.0 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,484.0 | 1,523.4 | 2.94× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,819.0 | 4,014.3 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,189.8 | 403.9 | 2.95× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 13,800.0 | 4,683.3 | 2.95× faster |
| Output reuse: negative | 8 × 3, float64 | 416.3 | 141.2 | 2.95× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,281,020.0 | 434,560.0 | 2.95× faster |
| Contour: isfinite all | 2,048 elements | 1,753.6 | 594.8 | 2.95× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,955.0 | 3,713.8 | 2.95× faster |
| Output reuse: sign | 8 × 3, float64 | 427.8 | 145.0 | 2.95× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 363.3 | 2.95× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,290.2 | 436.7 | 2.95× faster |
| 2D vector component-wise division | pre-existing rows | 487.2 | 164.8 | 2.96× faster |
| add | 1,024 elements | 854.0 | 288.9 | 2.96× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,216.7 | 4,466.7 | 2.96× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,768,220.0 | 597,380.0 | 2.96× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 84,505.0 | 28,522.3 | 2.96× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,000.0 | 1,686.0 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,357.8 | 457.8 | 2.97× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,813,360.0 | 611,040.0 | 2.97× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,753.4 | 2,275.3 | 2.97× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,536.5 | 517.3 | 2.97× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,889.5 | 1,645.6 | 2.97× faster |
| Array method: prod | 3 elements | 793.0 | 266.7 | 2.97× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 167,180.2 | 56,232.0 | 2.97× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,294.5 | 1,107.4 | 2.97× faster |
| integer negative | 1,024 elements, int64 | 661.5 | 222.3 | 2.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.5 | 357.0 | 2.98× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 94,899.0 | 31,884.7 | 2.98× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,166.5 | 4,753.7 | 2.98× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 20,100.0 | 6,742.9 | 2.98× faster |
| 2D vector subtraction | pre-existing rows | 495.3 | 166.0 | 2.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,342.3 | 2,458.7 | 2.99× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,943.2 | 1,320.5 | 2.99× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,300.0 | 4,450.0 | 2.99× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,750.0 | 4,600.0 | 2.99× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 188,526.0 | 63,057.3 | 2.99× faster |
| flatnonzero | 1,024 elements | 5,175.3 | 1,728.7 | 2.99× faster |
| Output reuse: rint | 8 × 3, float64 | 393.0 | 131.3 | 2.99× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 20,371.4 | 6,800.0 | 3.00× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,500.0 | 6,842.9 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,042.2 | 347.7 | 3.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 400.0 | 3.00× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 13,700.0 | 4,566.7 | 3.00× faster |
| multiply | 1,024 elements | 799.1 | 266.4 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,287.9 | 428.9 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,039.5 | 346.1 | 3.00× faster |
| result type | 3 elements | 232.7 | 77.5 | 3.00× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,308,480.0 | 435,540.0 | 3.00× faster |
| result type | 1,024 elements | 233.0 | 77.5 | 3.01× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,627.2 | 7,191.0 | 3.01× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 33,475.0 | 11,125.0 | 3.01× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,368.0 | 454.6 | 3.01× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 87,248.0 | 28,984.2 | 3.01× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 139.5 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,708.6 | 1,563.3 | 3.01× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,713,120.0 | 1,231,680.0 | 3.01× faster |
| round.decimals | 3 elements | 2,886.2 | 956.2 | 3.02× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,185.7 | 6,685.7 | 3.02× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,325,200.0 | 438,800.0 | 3.02× faster |
| integer not equal | 3 elements, int64 | 404.4 | 133.7 | 3.02× faster |
| less equal | 3 elements | 410.9 | 135.8 | 3.02× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,619.0 | 2,519.0 | 3.02× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,516.7 | 4,466.7 | 3.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,201.2 | 1,057.8 | 3.03× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,356,120.0 | 777,820.0 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,294.9 | 427.3 | 3.03× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,140.0 | 1,036.0 | 3.03× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 14,267.0 | 4,707.0 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,036.3 | 341.8 | 3.03× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,708.5 | 9,466.0 | 3.03× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,090.6 | 359.4 | 3.03× faster |
| integer greater | 3 elements, int64 | 414.3 | 136.5 | 3.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,796.1 | 1,579.7 | 3.04× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,745.0 | 2,877.5 | 3.04× faster |
| Array method: sum | 1,024 elements | 935.4 | 307.6 | 3.04× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,104.0 | 1,020.0 | 3.04× faster |
| Output reuse: divide: rank 2, same shape, separate | 100,000 × 3, float64 | 142,074.0 | 46,680.0 | 3.04× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 111,366.7 | 36,566.7 | 3.05× faster |
| integer equal | 3 elements, int64 | 407.3 | 133.7 | 3.05× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,244.0 | 407.5 | 3.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,458.2 | 477.3 | 3.05× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,706.2 | 558.3 | 3.06× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 112,566.7 | 36,833.3 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,253.9 | 1,718.4 | 3.06× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,781.0 | 2,542.9 | 3.06× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,829,020.0 | 1,251,060.0 | 3.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.8 | 394.5 | 3.07× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 33,350.0 | 10,875.0 | 3.07× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,931.7 | 956.0 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,375.8 | 448.4 | 3.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 403.5 | 131.5 | 3.07× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,781.0 | 2,533.3 | 3.07× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 184,002.7 | 59,903.0 | 3.07× faster |
| flip | 1,024 elements | 479.5 | 156.0 | 3.07× faster |
| equal | 3 elements | 417.8 | 135.9 | 3.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,660.0 | 8,670.0 | 3.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 411.5 | 133.7 | 3.08× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,926.0 | 1,276.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,060.5 | 344.5 | 3.08× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,225.0 | 3,320.0 | 3.08× faster |
| flip | 3 elements | 480.0 | 155.7 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,100.0 | 3,600.0 | 3.08× faster |
| linalg.norm | 1,024 elements | 1,617.5 | 524.5 | 3.08× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 10,643.0 | 3,451.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,800.0 | 3,500.0 | 3.09× faster |
| divmod | 1,024 elements | 13,513.0 | 4,378.8 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.8 | 1,555.1 | 3.09× faster |
| integer less equal | 3 elements, int64 | 421.0 | 136.4 | 3.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 807.5 | 261.5 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,339.1 | 433.6 | 3.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.3 | 348.8 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,052.7 | 1,311.3 | 3.09× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,270.3 | 410.9 | 3.09× faster |
| around.decimals | 3 elements | 2,963.8 | 958.8 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,362.5 | 440.6 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.8 | 414.8 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,173.0 | 379.3 | 3.09× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,881.0 | 2,547.6 | 3.09× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 86,320.0 | 27,878.0 | 3.10× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,823.8 | 2,523.8 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.4 | 346.9 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,046.9 | 337.5 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,064.1 | 343.0 | 3.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,100.0 | 9,700.0 | 3.10× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,703.1 | 870.8 | 3.10× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,653.0 | 1,176.8 | 3.10× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,866.2 | 923.1 | 3.11× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,575.4 | 829.2 | 3.11× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,208.5 | 389.0 | 3.11× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,126.0 | 1,006.0 | 3.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,159.0 | 372.7 | 3.11× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,532.3 | 813.8 | 3.11× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,077.3 | 1,310.2 | 3.11× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 8,166.7 | 2,623.8 | 3.11× faster |
| fliplr | 1,024 elements | 417.3 | 134.0 | 3.11× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 173,554.3 | 55,726.2 | 3.11× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.6 | 374.2 | 3.11× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 860,233.3 | 276,000.0 | 3.12× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,166.4 | 374.2 | 3.12× faster |
| greater equal | 3 elements | 422.1 | 135.4 | 3.12× faster |
| greater | 3 elements | 422.6 | 135.6 | 3.12× faster |
| diagonal | 32 × 32 | 735.0 | 235.5 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,699.2 | 1,184.4 | 3.12× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,378,620.0 | 761,520.0 | 3.12× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 748.7 | 239.5 | 3.13× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,171.9 | 374.2 | 3.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,167.2 | 372.7 | 3.13× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,172.7 | 2,609.1 | 3.13× faster |
| unique: return index | 512 elements | 15,355.0 | 4,900.0 | 3.13× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 851,566.7 | 271,666.7 | 3.13× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,864.5 | 1,232.8 | 3.13× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,966,180.0 | 1,265,040.0 | 3.14× faster |
| Array protocol: reversed | 1,024 int64 elements | 28,790.5 | 9,179.8 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,730.9 | 1,507.8 | 3.14× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 116,833.3 | 37,233.3 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,388.7 | 442.2 | 3.14× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 15,873.6 | 5,053.3 | 3.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,510.0 | 8,120.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,709.4 | 1,180.1 | 3.14× faster |
| integer greater equal | 3 elements, int64 | 426.4 | 135.6 | 3.14× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 10,714.0 | 3,407.0 | 3.14× faster |
| diagonal | 1 × 3 | 732.0 | 232.5 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,094.9 | 347.7 | 3.15× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,177.3 | 373.4 | 3.15× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,027.3 | 2,545.5 | 3.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,178.9 | 373.8 | 3.15× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 7,800.0 | 3.15× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,732.3 | 866.2 | 3.15× faster |
| Output reuse: divide: rank 1, same shape, separate | 300,000, float64 | 144,600.0 | 45,838.0 | 3.15× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 8,176.2 | 2,590.5 | 3.16× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,200.0 | 380.0 | 3.16× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,633.8 | 833.8 | 3.16× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 7,900.0 | 2,500.0 | 3.16× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 15,630.3 | 4,945.5 | 3.16× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,949,000.0 | 1,249,360.0 | 3.16× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,776.9 | 878.5 | 3.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,190.0 | 8,280.0 | 3.16× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,647.9 | 520.8 | 3.16× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.8 | 395.3 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,182.4 | 1,005.5 | 3.17× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,612.7 | 1,141.0 | 3.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,200.0 | 3.17× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 118,633.3 | 37,333.3 | 3.18× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,547.7 | 486.2 | 3.18× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,457.0 | 457.4 | 3.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 839.7 | 263.6 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 583.7 | 183.2 | 3.19× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,887.7 | 906.2 | 3.19× faster |
| less | 3 elements | 432.0 | 135.5 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,350.0 | 423.4 | 3.19× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,024,220.0 | 634,780.0 | 3.19× faster |
| squared distance | 1,024 elements | 1,845.2 | 577.9 | 3.19× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,712.3 | 849.2 | 3.19× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,644.6 | 827.7 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,323.0 | 414.1 | 3.20× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 928,480.0 | 290,560.0 | 3.20× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 932,760.0 | 291,740.0 | 3.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,419.5 | 443.8 | 3.20× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 575,160.0 | 179,780.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,047.7 | 327.3 | 3.20× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,130,840.0 | 1,289,980.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,093.8 | 341.4 | 3.20× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 16,037.5 | 5,004.3 | 3.20× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,308.0 | 408.0 | 3.21× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 10,285.5 | 3,207.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,178.9 | 1,302.7 | 3.21× faster |
| Arguments: take clip | 512 × 3, float64 | 6,400.0 | 1,995.0 | 3.21× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 118,700.0 | 37,000.0 | 3.21× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.3 | 408.6 | 3.21× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,613.8 | 813.8 | 3.21× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 581,980.0 | 181,200.0 | 3.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 651.3 | 202.7 | 3.21× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,082.8 | 336.7 | 3.22× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 57,748.0 | 17,944.0 | 3.22× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 709.4 | 220.3 | 3.22× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 786.0 | 244.0 | 3.22× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 118,666.7 | 36,833.3 | 3.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,325.8 | 410.9 | 3.23× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,240.2 | 693.8 | 3.23× faster |
| Column-major output: square | 99 × 331, float64, transposed | 10,011.1 | 3,099.9 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.3 | 326.2 | 3.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,321.5 | 408.6 | 3.23× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,831.0 | 2,420.2 | 3.24× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,797.3 | 864.5 | 3.24× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,309.3 | 713.4 | 3.24× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 858,633.3 | 264,766.7 | 3.24× faster |
| fliplr | 3 elements | 419.2 | 129.3 | 3.24× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 11,917.0 | 3,672.0 | 3.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,464.5 | 450.4 | 3.25× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 152,869.7 | 47,005.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.7 | 324.2 | 3.25× faster |
| clip | 1,024 elements | 2,690.7 | 826.8 | 3.25× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 20,127.3 | 6,181.8 | 3.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,214.8 | 1,601.2 | 3.26× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,861.5 | 878.5 | 3.26× faster |
| Array protocol: iter | 1,024 int64 elements | 28,770.0 | 8,829.8 | 3.26× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,979.0 | 9,193.5 | 3.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,472.7 | 451.6 | 3.26× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 14,350.0 | 4,400.0 | 3.26× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,372.2 | 420.6 | 3.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.9 | 409.4 | 3.26× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 33,099.2 | 10,142.5 | 3.26× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 594.0 | 182.0 | 3.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,275.4 | 390.6 | 3.26× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,866.0 | 3,325.0 | 3.27× faster |
| integer less | 3 elements, int64 | 407.4 | 124.6 | 3.27× faster |
| 3D vector addition | pre-existing rows | 474.3 | 145.1 | 3.27× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,800.0 | 1,162.5 | 3.27× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,336.4 | 5,609.1 | 3.27× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 152,217.0 | 46,535.3 | 3.27× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,519,040.0 | 770,100.0 | 3.27× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 893,100.0 | 273,020.0 | 3.27× faster |
| 2D vector addition | pre-existing rows | 471.9 | 144.2 | 3.27× faster |
| integer operator.invert | 3 elements, int64 | 405.1 | 123.7 | 3.27× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 16,209.0 | 4,949.0 | 3.28× faster |
| negative | 1,024 elements | 679.1 | 207.1 | 3.28× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,649.2 | 807.7 | 3.28× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,650.8 | 807.7 | 3.28× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 854,766.7 | 260,400.0 | 3.28× faster |
| Arguments: interp boundaries | 8 elements | 1,794.0 | 546.5 | 3.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 20,745.5 | 6,318.2 | 3.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,270.3 | 386.7 | 3.28× faster |
| logical and: int64 / int scalar | 10,000 elements | 16,736.0 | 5,094.8 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 683.5 | 208.0 | 3.29× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 10,479.5 | 3,189.0 | 3.29× faster |
| logical and: int64 / float scalar first | 10,000 elements | 16,203.5 | 4,930.5 | 3.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,545.3 | 469.9 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,418.0 | 430.9 | 3.29× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,409.1 | 5,590.9 | 3.29× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,889.5 | 1,180.7 | 3.29× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 16,048.2 | 4,871.5 | 3.29× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 823,080.0 | 249,820.0 | 3.29× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 169,634.5 | 51,440.8 | 3.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.8 | 386.7 | 3.30× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,160.0 | 2,170.0 | 3.30× faster |
| not equal | 3 elements | 449.6 | 136.2 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,268.4 | 1,293.4 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,059.8 | 321.1 | 3.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,941.5 | 3,315.0 | 3.30× faster |
| logical and: int64 / float scalar | 10,000 elements | 16,379.5 | 4,958.3 | 3.30× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,566.8 | 474.0 | 3.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.6 | 428.1 | 3.31× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 41,233.3 | 12,466.7 | 3.31× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 16,379.2 | 4,951.3 | 3.31× faster |
| integer operator.multiply | 3 elements, int64 | 446.9 | 135.0 | 3.31× faster |
| integer operator.subtract | 3 elements, int64 | 452.2 | 136.5 | 3.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 634,799.3 | 191,364.7 | 3.32× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,180.3 | 355.7 | 3.32× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,210.3 | 666.0 | 3.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 414.8 | 3.32× faster |
| operator.left shift | 3 elements | 448.4 | 135.1 | 3.32× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,277.5 | 986.7 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,342.2 | 403.9 | 3.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,480.0 | 1,950.0 | 3.32× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 649,391.0 | 195,369.3 | 3.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 637,361.8 | 191,655.8 | 3.33× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 41,033.3 | 12,333.3 | 3.33× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,980.0 | 895.4 | 3.33× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,537.5 | 1,062.5 | 3.33× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,022,640.0 | 307,100.0 | 3.33× faster |
| integer operator.absolute | 3 elements, int64 | 407.9 | 122.4 | 3.33× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,254,320.0 | 1,576,800.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,700.0 | 1,709.5 | 3.33× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,758.3 | 527.1 | 3.34× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,576.2 | 1,671.4 | 3.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,062.5 | 3,314.3 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 3,024.6 | 906.2 | 3.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,197.3 | 358.6 | 3.34× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,291.1 | 3,680.6 | 3.34× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 4,035.7 | 1,208.5 | 3.34× faster |
| integer operator.positive | 3 elements, int64 | 408.1 | 122.2 | 3.34× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,964.2 | 3,281.7 | 3.34× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 9,717.7 | 2,906.6 | 3.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,384.8 | 414.1 | 3.34× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 14,716.7 | 4,400.0 | 3.34× faster |
| integer operator.add | 3 elements, int64 | 448.7 | 134.1 | 3.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 3,193.8 | 953.8 | 3.35× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,275.0 | 2,470.0 | 3.35× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 16,276.7 | 4,857.5 | 3.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,190.0 | 1,250.0 | 3.35× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,150.0 | 343.0 | 3.35× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 9,823.5 | 2,929.7 | 3.35× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,454.6 | 732.0 | 3.35× faster |
| absolute | 1,024 elements | 718.0 | 214.1 | 3.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,058.6 | 315.6 | 3.35× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,256.6 | 374.6 | 3.35× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 41,833.3 | 12,466.7 | 3.36× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,140.0 | 8,385.0 | 3.36× faster |
| logical and: int64 / int scalar first | 10,000 elements | 16,642.2 | 4,957.3 | 3.36× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 3,238.5 | 964.6 | 3.36× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,600.0 | 1,666.7 | 3.36× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,779.7 | 1,719.7 | 3.36× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,077.3 | 320.0 | 3.37× faster |
| squeeze | 1 × 3 | 404.0 | 120.0 | 3.37× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,676.2 | 1,685.7 | 3.37× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,772.7 | 2,600.0 | 3.37× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 392.3 | 116.3 | 3.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.1 | 382.0 | 3.37× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,377.0 | 2,185.3 | 3.38× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,771.4 | 1,709.5 | 3.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.0 | 379.7 | 3.38× faster |
| diag | 3 elements | 1,198.5 | 354.8 | 3.38× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,287,620.0 | 1,564,700.0 | 3.38× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 996,160.0 | 294,660.0 | 3.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 460.2 | 136.1 | 3.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.9 | 378.1 | 3.38× faster |
| Arguments: diag offset | 512 × 3, float64 | 1,150.0 | 340.0 | 3.38× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,763.6 | 2,590.9 | 3.38× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 41,833.3 | 12,366.7 | 3.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.8 | 381.2 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,150.0 | 3,000.0 | 3.38× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,736.4 | 2,581.8 | 3.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.1 | 319.1 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 707.5 | 209.0 | 3.39× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,411.3 | 416.8 | 3.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,590.0 | 1,060.0 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,087.5 | 321.1 | 3.39× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,070.3 | 316.0 | 3.39× faster |
| Array method: min | 1,024 elements | 893.7 | 263.8 | 3.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.8 | 381.3 | 3.39× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,078.1 | 318.0 | 3.39× faster |
| frombuffer.offset | 3 elements | 624.0 | 184.0 | 3.39× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 41,866.7 | 12,333.3 | 3.39× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 19,045.5 | 5,609.1 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 355.5 | 3.40× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,308.2 | 974.0 | 3.40× faster |
| Output reuse: divide | 99 × 331, float64, column-major input and output | 17,262.9 | 5,078.4 | 3.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,000.0 | 3.40× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,747.6 | 1,690.5 | 3.40× faster |
| abs | 1,024 elements | 714.5 | 210.1 | 3.40× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 22,371.0 | 6,577.5 | 3.40× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 131,760.0 | 38,738.0 | 3.40× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,170.0 | 1,520.0 | 3.40× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,363.0 | 8,926.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.6 | 350.0 | 3.40× faster |
| array equal | 1,024 elements | 2,176.5 | 639.8 | 3.40× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,671.4 | 1,666.7 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 354.7 | 3.40× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 6,961.4 | 2,045.6 | 3.40× faster |
| operator.xor | 3 elements | 452.5 | 132.9 | 3.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,457.8 | 428.1 | 3.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.0 | 379.7 | 3.41× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,632,820.0 | 772,600.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,400.0 | 3,050.0 | 3.41× faster |
| integer divmod | 3 elements, int64 | 1,228.1 | 360.0 | 3.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,168.0 | 1,221.1 | 3.41× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,189.0 | 348.2 | 3.41× faster |
| integer operator.negative | 1,024 elements, int64 | 719.4 | 210.7 | 3.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,012.9 | 1,174.6 | 3.42× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 622.0 | 182.0 | 3.42× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,827.3 | 2,581.8 | 3.42× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 726.6 | 212.5 | 3.42× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,205.1 | 352.3 | 3.42× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 136,912.0 | 40,024.0 | 3.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,396.9 | 408.2 | 3.42× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,956.6 | 2,909.0 | 3.42× faster |
| Arguments: repeat counts | 512 × 3, float64 | 6,950.0 | 2,030.0 | 3.42× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 19,272.7 | 5,627.3 | 3.42× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,049,160.0 | 306,260.0 | 3.43× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,116.0 | 909.0 | 3.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,612.5 | 470.3 | 3.43× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 42,400.0 | 12,366.7 | 3.43× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,114.0 | 908.0 | 3.43× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 21,081.8 | 6,145.5 | 3.43× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,819.3 | 6,651.8 | 3.43× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 22,818.2 | 6,648.0 | 3.43× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,563.1 | 455.4 | 3.43× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 43,366.7 | 12,633.3 | 3.43× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 646,136.8 | 188,162.7 | 3.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,079.0 | 3,226.2 | 3.43× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,277.2 | 2,117.5 | 3.44× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,270.1 | 659.8 | 3.44× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,719.0 | 1,661.9 | 3.44× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 42,566.7 | 12,366.7 | 3.44× faster |
| eye | 2 × 2 | 1,116.2 | 324.0 | 3.45× faster |
| diag | 32 elements | 1,627.2 | 472.2 | 3.45× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 32,700.0 | 9,487.5 | 3.45× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,057,440.0 | 306,780.0 | 3.45× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,101.3 | 3,220.3 | 3.45× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,417.5 | 701.0 | 3.45× faster |
| Output reuse: take | 512 × 3, float64 | 6,226.5 | 1,805.2 | 3.45× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 19,727.3 | 5,718.2 | 3.45× faster |
| trace | 32 × 32 | 1,336.2 | 387.3 | 3.45× faster |
| operator.divmod | 3 elements | 1,339.8 | 388.2 | 3.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,548.8 | 448.4 | 3.45× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,087.5 | 314.8 | 3.45× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,715.8 | 3,681.1 | 3.45× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 863,460.0 | 249,960.0 | 3.45× faster |
| Output reuse: divide: rank 1, same shape, left | 300,000, float64 | 130,658.0 | 37,820.0 | 3.45× faster |
| integer operator.negative | 3 elements, int64 | 426.1 | 123.3 | 3.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 470.8 | 136.2 | 3.46× faster |
| Arguments: take clip | 8 × 3, float64 | 1,196.8 | 346.2 | 3.46× faster |
| operator.right shift | 3 elements | 462.1 | 133.7 | 3.46× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,059,560.0 | 306,260.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,332.8 | 963.3 | 3.46× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,621.3 | 2,202.3 | 3.46× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,491.7 | 1,008.8 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 18,881.8 | 5,454.5 | 3.46× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,085.9 | 313.3 | 3.47× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 624.0 | 180.0 | 3.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,170.0 | 2,355.0 | 3.47× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,050.0 | 879.0 | 3.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,252.0 | 1,225.4 | 3.47× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 25,690.9 | 7,400.0 | 3.47× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,300.0 | 950.0 | 3.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,321.9 | 380.5 | 3.47× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.6 | 362.1 | 3.48× faster |
| Arguments: diag offset | 8 × 3, float64 | 1,144.0 | 329.0 | 3.48× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,420.0 | 1,270.0 | 3.48× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,056.0 | 878.0 | 3.48× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,547.7 | 444.6 | 3.48× faster |
| Arguments: full like array fill | 8 × 3, float64 | 983.5 | 282.5 | 3.48× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,502.7 | 431.2 | 3.48× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,075,240.0 | 308,460.0 | 3.49× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 33,095.0 | 9,493.5 | 3.49× faster |
| right shift | 1,024 elements | 2,012.5 | 577.2 | 3.49× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 580,553.0 | 166,361.3 | 3.49× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 36,075.0 | 10,337.5 | 3.49× faster |
| left shift | 1,024 elements | 1,574.3 | 451.1 | 3.49× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 577,846.0 | 165,549.5 | 3.49× faster |
| bool | scalar 1,024 | 309.0 | 88.5 | 3.49× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 838.0 | 240.0 | 3.49× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 852.0 | 244.0 | 3.49× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,056,580.0 | 302,500.0 | 3.49× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,583.2 | 2,170.3 | 3.49× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 759.4 | 217.2 | 3.50× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 23,033.3 | 6,587.3 | 3.50× faster |
| Output reuse: add | 512 × 3, float64 | 1,087.8 | 311.0 | 3.50× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,224.4 | 2,922.4 | 3.50× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,159.8 | 617.0 | 3.50× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 25,872.7 | 7,390.9 | 3.50× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 580,676.5 | 165,835.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.7 | 407.8 | 3.51× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 25,854.5 | 7,372.7 | 3.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,117.7 | 318.5 | 3.51× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 12,846.1 | 3,660.3 | 3.51× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,806.3 | 514.6 | 3.51× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 75,374.5 | 21,471.8 | 3.51× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,070,620.0 | 304,880.0 | 3.51× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 35,700.0 | 10,162.5 | 3.51× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,481.8 | 990.9 | 3.51× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 580,053.5 | 165,071.0 | 3.51× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 891,748.0 | 253,650.0 | 3.52× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,140.0 | 3,168.5 | 3.52× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,438.7 | 409.0 | 3.52× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 65,637.0 | 18,652.0 | 3.52× faster |
| Output reuse: divide: rank 3, same shape, right | 1,000 × 100 × 3, float64 | 130,776.0 | 37,158.0 | 3.52× faster |
| 2D vector cross product | pre-existing rows | 468.1 | 132.9 | 3.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,277.3 | 362.5 | 3.52× faster |
| Arguments: repeat counts | 8 × 3, float64 | 1,071.5 | 304.0 | 3.52× faster |
| Output reuse: divide: rank 2, same shape, right | 100,000 × 3, float64 | 130,746.0 | 37,050.0 | 3.53× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,081,300.0 | 306,360.0 | 3.53× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,181.8 | 2,600.0 | 3.53× faster |
| trace | 1 × 3 | 1,339.5 | 379.0 | 3.53× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 25,272.7 | 7,145.5 | 3.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.0 | 369.5 | 3.54× faster |
| Output reuse: divide: rank 3, same shape, left | 1,000 × 100 × 3, float64 | 134,280.0 | 37,956.0 | 3.54× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,504.5 | 990.0 | 3.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,596.5 | 450.8 | 3.54× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 37,237.5 | 10,512.5 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,413.0 | 1,527.8 | 3.54× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 65,822.5 | 18,569.5 | 3.54× faster |
| Array method: max | 1,024 elements | 914.0 | 257.8 | 3.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Column-major output: add | 99 × 331, float64, transposed | 12,767.9 | 3,599.4 | 3.55× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 134,792.0 | 37,984.0 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,281.6 | 360.9 | 3.55× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 1,001,020.0 | 281,880.0 | 3.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.2 | 342.2 | 3.56× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,154.5 | 2,572.7 | 3.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,366.8 | 946.1 | 3.56× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,190.9 | 2,581.8 | 3.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,581.2 | 1,848.0 | 3.56× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 48,915.0 | 13,734.0 | 3.56× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,164,133.3 | 888,366.7 | 3.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,267.6 | 355.5 | 3.57× faster |
| random.randint | 1,024 elements | 12,624.7 | 3,540.2 | 3.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,416.0 | 396.9 | 3.57× faster |
| Output reuse: divide: rank 1, same shape, right | 300,000, float64 | 131,870.0 | 36,948.0 | 3.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,814.8 | 3,868.8 | 3.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.1 | 360.9 | 3.57× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 36,300.0 | 10,162.5 | 3.57× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,086.0 | 3,102.3 | 3.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,720.0 | 1,600.0 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,459.5 | 1,526.5 | 3.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,650.0 | 1,300.0 | 3.58× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,079.5 | 20,141.5 | 3.58× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 36,012.5 | 10,062.5 | 3.58× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 743.7 | 207.8 | 3.58× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 71,985.5 | 20,111.0 | 3.58× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 163,780.0 | 45,740.0 | 3.58× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 760.9 | 212.5 | 3.58× faster |
| Output reuse: prod | 512 × 3, float64 | 6,498.3 | 1,814.0 | 3.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,528.5 | 426.6 | 3.58× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,980.5 | 8,640.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,261.3 | 351.6 | 3.59× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,390.5 | 944.0 | 3.59× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 848.0 | 236.0 | 3.59× faster |
| cumsum | 1,024 elements | 3,770.3 | 1,049.2 | 3.59× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,486.7 | 970.3 | 3.59× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 37,750.0 | 10,500.0 | 3.60× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,117.8 | 2,814.0 | 3.60× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 764.1 | 212.5 | 3.60× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 61,263.2 | 17,036.2 | 3.60× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,452.5 | 1,515.8 | 3.60× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,220.3 | 894.0 | 3.60× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 37,375.0 | 10,375.0 | 3.60× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,590.8 | 996.7 | 3.60× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,210.3 | 613.4 | 3.60× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 62,063.5 | 17,210.3 | 3.61× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 886,687.5 | 245,738.3 | 3.61× faster |
| Output reuse: divide: rank 2, same shape, left | 100,000 × 3, float64 | 133,814.0 | 37,068.0 | 3.61× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,222.7 | 615.5 | 3.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,447.7 | 1,230.8 | 3.61× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,937.5 | 812.5 | 3.62× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,309.1 | 2,572.7 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,323.8 | 365.6 | 3.62× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 10,344.1 | 2,856.1 | 3.62× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,506.2 | 415.6 | 3.62× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 10,824.5 | 2,986.5 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.63× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 2,141.5 | 590.8 | 3.63× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 892,430.8 | 246,149.3 | 3.63× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,655.5 | 1,008.0 | 3.63× faster |
| sort | 3 elements, non-monotonic | 1,022.0 | 281.7 | 3.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.5 | 380.5 | 3.63× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,248.5 | 619.6 | 3.63× faster |
| random.rand | 3 elements | 740.5 | 204.0 | 3.63× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,309.3 | 636.1 | 3.63× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 657,900.0 | 181,200.0 | 3.63× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.3 | 352.7 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,459.4 | 952.3 | 3.63× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 164,530.3 | 45,276.5 | 3.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,513.3 | 416.4 | 3.63× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,124.0 | 2,784.0 | 3.64× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 37,737.5 | 10,375.0 | 3.64× faster |
| Array method: all | 1,024 elements | 2,089.0 | 574.1 | 3.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,441.4 | 396.1 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 75,266.7 | 20,666.7 | 3.64× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,622.8 | 994.7 | 3.64× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 915,740.0 | 251,420.0 | 3.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 73,466.7 | 20,166.7 | 3.64× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 10,768.0 | 2,955.0 | 3.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 75,333.3 | 20,666.7 | 3.65× faster |
| operator.right shift | 1,024 elements | 2,004.7 | 549.3 | 3.65× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,972.9 | 814.6 | 3.65× faster |
| bool | scalar 3 | 324.0 | 88.8 | 3.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,578.1 | 432.0 | 3.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 75,766.7 | 20,733.3 | 3.65× faster |
| operator.divmod | 1,024 elements | 9,061.5 | 2,478.8 | 3.66× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,956.3 | 808.3 | 3.66× faster |
| Output reuse: any | 512 × 3, float64 | 8,918.7 | 2,438.5 | 3.66× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,000.0 | 1,640.0 | 3.66× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,020.8 | 825.0 | 3.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,821.1 | 768.4 | 3.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.2 | 326.6 | 3.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.4 | 328.5 | 3.68× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 26,538.5 | 7,217.9 | 3.68× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 3,463.0 | 941.5 | 3.68× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,065.6 | 3,279.3 | 3.68× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 146,969.5 | 39,901.7 | 3.68× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,355.7 | 368.0 | 3.68× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 59,820,650.0 | 16,238,983.3 | 3.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,565.6 | 4,496.9 | 3.68× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 8,029.8 | 2,178.9 | 3.69× faster |
| ix | 1,024 elements | 2,258.4 | 612.6 | 3.69× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 3,095.8 | 839.6 | 3.69× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 3,510.5 | 952.0 | 3.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,698.0 | 1,002.7 | 3.69× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,952.1 | 800.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,540.2 | 4,477.3 | 3.69× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,087.5 | 835.4 | 3.70× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,475.4 | 940.4 | 3.70× faster |
| broadcast arrays | 3 elements | 1,290.3 | 348.7 | 3.70× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,594.0 | 4,755.0 | 3.70× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,381.4 | 373.2 | 3.70× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,820,640.0 | 1,572,320.0 | 3.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.5 | 325.0 | 3.70× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 61,758.3 | 16,675.0 | 3.70× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 160,738.5 | 43,386.0 | 3.70× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 3,524.5 | 951.0 | 3.71× faster |
| Contour: column slice add | 40 × 2, float64 | 1,038.0 | 280.0 | 3.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,205.1 | 325.0 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,340.6 | 900.8 | 3.71× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 9,717.2 | 2,618.9 | 3.71× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,619.3 | 975.4 | 3.71× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,706.3 | 3,424.0 | 3.71× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,418.7 | 2,807.5 | 3.71× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,240.2 | 603.1 | 3.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,411.3 | 379.7 | 3.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,765.6 | 475.0 | 3.72× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 3,012.5 | 810.4 | 3.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,580.1 | 425.0 | 3.72× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,890,700.0 | 1,584,220.0 | 3.72× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,154.0 | 2,730.5 | 3.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,431.6 | 1,191.0 | 3.72× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,178.3 | 2,733.0 | 3.72× faster |
| eye | 32 × 32 | 1,583.8 | 425.3 | 3.72× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 12,228.6 | 3,283.4 | 3.72× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 6,780.0 | 1,820.0 | 3.73× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 35,369.0 | 9,494.0 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,393.0 | 1,178.9 | 3.73× faster |
| operator.left shift | 1,024 elements | 1,622.8 | 435.2 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,422.3 | 5,743.8 | 3.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,550.8 | 1,220.0 | 3.73× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 12,253.3 | 3,284.8 | 3.73× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 12,967.8 | 3,476.2 | 3.73× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 11,094.8 | 2,972.2 | 3.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.8 | 348.4 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,406.6 | 912.5 | 3.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,209.0 | 1,126.6 | 3.74× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,208,533.3 | 858,666.7 | 3.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,363.7 | 900.0 | 3.74× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 9,846.6 | 2,630.3 | 3.74× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.4 | 332.0 | 3.74× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,361.3 | 5,704.3 | 3.74× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,910.0 | 510.0 | 3.75× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,303.7 | 348.0 | 3.75× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,987.7 | 2,131.6 | 3.75× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,150.9 | 840.4 | 3.75× faster |
| argmax | 1,024 elements | 1,405.2 | 374.8 | 3.75× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,517.7 | 3,337.2 | 3.75× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,409.3 | 642.3 | 3.75× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 25,012.2 | 6,667.7 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,422.7 | 911.3 | 3.76× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,155.0 | 840.0 | 3.76× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,268.4 | 870.2 | 3.76× faster |
| ix | 3 elements | 2,277.6 | 606.2 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,403.5 | 905.5 | 3.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 378.9 | 3.76× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 423,666.7 | 112,466.7 | 3.77× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,430.9 | 379.7 | 3.77× faster |
| integer operator.not equal | 3 elements, int64 | 459.0 | 121.8 | 3.77× faster |
| broadcast arrays | 1,024 elements | 1,284.5 | 340.8 | 3.77× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,811.5 | 10,288.5 | 3.77× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 12,378.0 | 3,281.0 | 3.77× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 54,820.0 | 14,520.0 | 3.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,171.1 | 310.2 | 3.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,115.2 | 295.3 | 3.78× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 35,854.0 | 9,490.5 | 3.78× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 9,886.6 | 2,614.6 | 3.78× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 4,921.5 | 1,301.5 | 3.78× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 4,975.4 | 1,315.4 | 3.78× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,871.9 | 2,607.5 | 3.79× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 4,820.5 | 1,273.0 | 3.79× faster |
| ptp | 1,024 elements | 2,944.7 | 777.3 | 3.79× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,788.0 | 10,237.0 | 3.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,670.8 | 1,232.3 | 3.79× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,416.0 | 3,274.5 | 3.79× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 3,612.5 | 952.5 | 3.79× faster |
| Output reuse: subtract | 99 × 331, float64, column-major input and output | 13,712.6 | 3,615.2 | 3.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,295.3 | 341.4 | 3.79× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 888.0 | 234.0 | 3.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,961.7 | 5,785.9 | 3.80× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 9,791.0 | 2,578.7 | 3.80× faster |
| integer operator.greater | 3 elements, int64 | 458.6 | 120.8 | 3.80× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,268.7 | 334.0 | 3.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,996.1 | 5,789.1 | 3.80× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,937.5 | 1,036.3 | 3.80× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 920.0 | 242.0 | 3.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,140.6 | 300.0 | 3.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 4,752.3 | 1,249.2 | 3.80× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 421,333.3 | 110,600.0 | 3.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 607,804.7 | 159,478.0 | 3.81× faster |
| integer operator.equal | 3 elements, int64 | 461.8 | 121.2 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,401.6 | 892.2 | 3.81× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 21,610.0 | 5,668.0 | 3.81× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 10,405.0 | 2,728.5 | 3.81× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,627.3 | 426.6 | 3.82× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 153,495.5 | 40,187.5 | 3.82× faster |
| integer operator.less | 3 elements, int64 | 457.2 | 119.6 | 3.82× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,795.4 | 1,253.8 | 3.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,639.1 | 428.1 | 3.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 4,715.4 | 1,230.8 | 3.83× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 423,900.0 | 110,533.3 | 3.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,451.6 | 899.6 | 3.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,454.3 | 378.9 | 3.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,501.6 | 911.7 | 3.84× faster |
| integer divmod | 1,024 elements, int64 | 8,956.8 | 2,331.2 | 3.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,690.0 | 700.0 | 3.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,447.7 | 896.5 | 3.85× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,181.8 | 827.3 | 3.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,080.0 | 3,656.8 | 3.85× faster |
| unique: return counts | 512 elements | 12,875.0 | 3,340.0 | 3.85× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 604,796.5 | 156,885.2 | 3.86× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 608,760.3 | 157,794.3 | 3.86× faster |
| rollaxis | 16 × 64 | 749.7 | 194.2 | 3.86× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,975.2 | 2,583.5 | 3.86× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,101.0 | 803.0 | 3.86× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,129,300.0 | 292,380.0 | 3.86× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 381,882.0 | 98,746.0 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,058.1 | 273.3 | 3.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,477.0 | 380.9 | 3.88× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 306,766.5 | 79,016.5 | 3.88× faster |
| array equiv | 1,024 elements | 2,529.0 | 650.8 | 3.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,148.8 | 295.3 | 3.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,900.0 | 6,400.0 | 3.89× faster |
| rollaxis | 1 × 3 | 750.3 | 192.5 | 3.90× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 386,126.0 | 99,028.0 | 3.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,489.8 | 382.0 | 3.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 607,066.5 | 155,567.3 | 3.90× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,173,200.0 | 300,600.0 | 3.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,500.0 | 7,300.0 | 3.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,452.0 | 883.2 | 3.91× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 884,148.0 | 226,121.7 | 3.91× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,985.0 | 763.0 | 3.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,230.1 | 314.1 | 3.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 884,064.2 | 225,694.0 | 3.92× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,303.5 | 6,965.0 | 3.92× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 14,307.1 | 3,649.7 | 3.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,972.3 | 1,521.5 | 3.93× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,007.0 | 766.0 | 3.93× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 152,750.7 | 38,898.5 | 3.93× faster |
| integer operator.greater equal | 3 elements, int64 | 475.0 | 120.9 | 3.93× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,525,400.0 | 897,000.0 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,607.8 | 1,171.1 | 3.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,350.0 | 7,200.0 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,107.3 | 281.1 | 3.94× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,673.2 | 1,694.0 | 3.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,961.5 | 1,513.2 | 3.94× faster |
| integer add | 1,024 elements, int64 | 1,060.3 | 269.0 | 3.94× faster |
| copy | 3 elements | 590.2 | 149.7 | 3.94× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,574.3 | 906.0 | 3.95× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,147.0 | 797.0 | 3.95× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 807,540.0 | 204,320.0 | 3.95× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,417.3 | 864.2 | 3.95× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,777.0 | 449.0 | 3.96× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,887.0 | 728.0 | 3.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,950.0 | 7,300.0 | 3.97× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 10,035.0 | 2,530.0 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,078.5 | 271.8 | 3.97× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 10,267.8 | 2,586.5 | 3.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,400.0 | 7,400.0 | 3.97× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,346.8 | 1,597.2 | 3.97× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,369.1 | 5,375.8 | 3.98× faster |
| Arguments: unravel index order | 512 coordinates, F order | 12,690.0 | 3,190.0 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,047.5 | 263.1 | 3.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,750.0 | 2,700.0 | 3.98× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,724.8 | 3,446.5 | 3.98× faster |
| integer subtract | 1,024 elements, int64 | 1,074.5 | 269.8 | 3.98× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 14,305.6 | 3,591.8 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,085.5 | 272.4 | 3.98× faster |
| Output reuse: divide | 8 × 3, float64 | 639.8 | 160.5 | 3.99× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,802.0 | 5,468.7 | 3.99× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,035.0 | 761.0 | 3.99× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 34,300.0 | 8,600.0 | 3.99× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,880.0 | 721.0 | 3.99× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,379.5 | 1,596.5 | 4.00× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 26,801.8 | 6,705.2 | 4.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,063.3 | 1,016.4 | 4.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,479.5 | 1,620.0 | 4.00× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,790.0 | 447.5 | 4.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 250.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,671.9 | 917.2 | 4.00× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,748.0 | 436.5 | 4.00× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,948.0 | 736.0 | 4.01× faster |
| integer operator.less equal | 3 elements, int64 | 481.7 | 120.2 | 4.01× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,912.0 | 726.0 | 4.01× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,888.0 | 720.0 | 4.01× faster |
| intp | scalar 3 | 364.5 | 90.8 | 4.02× faster |
| Output reuse: minimum | 8 × 3, float64 | 668.5 | 166.2 | 4.02× faster |
| Contour: assign row | 40 × 2, float64 | 285.5 | 71.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,074.7 | 266.9 | 4.03× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,296.5 | 322.0 | 4.03× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,704.5 | 423.2 | 4.03× faster |
| where | 3 elements | 1,114.3 | 276.6 | 4.03× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.0 | 326.6 | 4.03× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,055.0 | 261.8 | 4.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,200.0 | 6,500.0 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,059.9 | 262.8 | 4.03× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,116.0 | 772.0 | 4.04× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,650.0 | 6,100.0 | 4.04× faster |
| Output reuse: all | 512 × 3, float64 | 9,470.7 | 2,341.5 | 4.04× faster |
| Output reuse: sum | 512 × 3, float64 | 7,330.3 | 1,810.2 | 4.05× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,849.0 | 456.5 | 4.05× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,974.0 | 734.0 | 4.05× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,305.5 | 3,283.5 | 4.05× faster |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | 226,460.0 | 55,880.0 | 4.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,324.2 | 326.6 | 4.06× faster |
| Output reuse: take | 8 × 3, float64 | 1,851.8 | 456.5 | 4.06× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 21,938.0 | 5,404.0 | 4.06× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 29,416.5 | 7,241.0 | 4.06× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,825.0 | 940.5 | 4.07× faster |
| Output reuse: add | 8 × 3, float64 | 645.0 | 158.5 | 4.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,850.0 | 6,350.0 | 4.07× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 55,658.7 | 13,638.5 | 4.08× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 26,887.5 | 6,587.5 | 4.08× faster |
| int64 | scalar 1,024 | 359.2 | 88.0 | 4.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,651.2 | 1,384.0 | 4.08× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,299.0 | 318.0 | 4.08× faster |
| int64 | scalar 3 | 357.5 | 87.5 | 4.09× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,058.1 | 258.9 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,054.7 | 257.9 | 4.09× faster |
| Array protocol: iter | 3 int64 elements | 581.5 | 142.1 | 4.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 22,169.5 | 5,412.5 | 4.10× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,494.7 | 1,097.0 | 4.10× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 2,141.0 | 522.5 | 4.10× faster |
| intp | scalar 1,024 | 368.0 | 89.8 | 4.10× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,854.5 | 452.0 | 4.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 11,000.0 | 2,681.0 | 4.10× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 2,166.0 | 527.5 | 4.11× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 6,940.4 | 1,686.0 | 4.12× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 22,134.0 | 5,376.0 | 4.12× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,591,900.0 | 871,980.0 | 4.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,546.7 | 2,560.2 | 4.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.2 | 321.9 | 4.12× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 11,066.7 | 2,685.7 | 4.12× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 560,160.0 | 135,820.0 | 4.12× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 34,233.3 | 8,300.0 | 4.12× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.13× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 75,166.7 | 18,200.0 | 4.13× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,529.2 | 2,549.2 | 4.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,373.5 | 2,510.8 | 4.13× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 2,161.0 | 523.0 | 4.13× faster |
| sign | 1,024 elements | 1,517.7 | 367.3 | 4.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 75,133.3 | 18,166.7 | 4.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,054.5 | 254.5 | 4.14× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 771,218.0 | 186,110.0 | 4.14× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 420,866.7 | 101,533.3 | 4.15× faster |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | 228,900.0 | 55,220.0 | 4.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,280.1 | 791.0 | 4.15× faster |
| Arguments: searchsorted right | 512 elements | 1,120.0 | 270.0 | 4.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 11,142.9 | 2,685.7 | 4.15× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 75,666.7 | 18,233.3 | 4.15× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 75,700.0 | 18,233.3 | 4.15× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,390.5 | 1,538.5 | 4.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| argwhere | 1,024 elements | 7,752.3 | 1,866.2 | 4.15× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,103.4 | 265.6 | 4.16× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,330.0 | 320.0 | 4.16× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,052.3 | 5,063.3 | 4.16× faster |
| Output reuse: multiply | 8 × 3, float64 | 644.5 | 155.0 | 4.16× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 25,937.5 | 6,237.5 | 4.16× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 812,648.0 | 195,310.0 | 4.16× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,700.0 | 1,610.0 | 4.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,099.6 | 984.8 | 4.16× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 178,373.0 | 42,844.3 | 4.16× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,450.0 | 3,230.0 | 4.16× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,122.9 | 269.6 | 4.16× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,266.7 | 8,466.7 | 4.17× faster |
| bitwise xor | 1,024 elements | 1,088.1 | 261.2 | 4.17× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 367,776.0 | 88,286.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,750.0 | 420.0 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,049.6 | 5,050.4 | 4.17× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 367,520.0 | 88,070.0 | 4.17× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,098.2 | 263.0 | 4.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.5 | 320.3 | 4.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,771.4 | 2,819.0 | 4.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 753.7 | 180.5 | 4.18× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 34,698.7 | 8,309.0 | 4.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,650.0 | 5,900.0 | 4.18× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,799.0 | 430.5 | 4.18× faster |
| distance | 1,024 elements | 3,012.8 | 720.9 | 4.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 11,742.9 | 2,804.8 | 4.19× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 11,390.5 | 2,719.0 | 4.19× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 22,482.0 | 5,366.0 | 4.19× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,964.8 | 1,423.5 | 4.19× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,573,840.0 | 613,880.0 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,076.6 | 256.8 | 4.19× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 11,261.9 | 2,685.7 | 4.19× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 33,875.0 | 8,075.0 | 4.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 681.7 | 162.5 | 4.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 684.2 | 163.0 | 4.20× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 7,173.7 | 1,708.8 | 4.20× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 500.0 | 4.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 500.0 | 4.20× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,584,960.0 | 615,000.0 | 4.20× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 654,366.0 | 155,566.0 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,099.6 | 261.3 | 4.21× faster |
| Contour: multiply row | 31 × 3, float64 | 1,305.0 | 310.0 | 4.21× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 369,416.0 | 87,742.0 | 4.21× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,398.2 | 806.5 | 4.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 1,600.0 | 4.22× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 11,504.8 | 2,723.8 | 4.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,543.5 | 3,205.0 | 4.23× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,058.8 | 1,433.2 | 4.23× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 1,032,880.0 | 244,240.0 | 4.23× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 711,630.0 | 168,198.0 | 4.23× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,061.5 | 250.9 | 4.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,597.5 | 2,503.8 | 4.23× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 35,725.0 | 8,437.5 | 4.23× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,006.8 | 6,142.2 | 4.23× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,430.0 | 810.0 | 4.23× faster |
| array equal | 3 elements | 1,543.0 | 364.3 | 4.24× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 2,188.5 | 516.5 | 4.24× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 36,300.0 | 8,566.7 | 4.24× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,302,160.0 | 543,260.0 | 4.24× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,413,600.0 | 805,500.0 | 4.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,597.0 | 2,500.5 | 4.24× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,631.0 | 620.5 | 4.24× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,571.5 | 370.5 | 4.24× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,471.7 | 818.5 | 4.24× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,057.5 | 249.2 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,153.5 | 271.9 | 4.24× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 1,030,598.0 | 242,668.0 | 4.25× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 13,990.5 | 3,294.0 | 4.25× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,733.0 | 408.0 | 4.25× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 224,790.5 | 52,912.0 | 4.25× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 2,550.0 | 600.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,213.3 | 285.2 | 4.25× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,847.5 | 3,251.5 | 4.26× faster |
| diff | 3 elements | 2,110.5 | 495.5 | 4.26× faster |
| Arguments: full dtype | 8 × 3, int64 | 1,075.8 | 252.5 | 4.26× faster |
| Contour: multiply row | 32 × 3, float64 | 1,347.0 | 316.0 | 4.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 715.2 | 167.7 | 4.26× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 1,025,976.0 | 240,534.0 | 4.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,339.8 | 314.1 | 4.27× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 1,031,024.0 | 241,592.0 | 4.27× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 36,466.7 | 8,533.3 | 4.27× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 609,427.2 | 142,513.7 | 4.28× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 364,278.8 | 85,174.3 | 4.28× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,121.1 | 1,664.9 | 4.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,729.8 | 1,807.0 | 4.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,363.7 | 318.8 | 4.28× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 1,025,610.0 | 239,716.0 | 4.28× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,694.5 | 396.0 | 4.28× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 26,750.0 | 6,250.0 | 4.28× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 365,871.0 | 85,466.8 | 4.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.0 | 1,600.0 | 4.28× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 33,937.5 | 7,925.0 | 4.28× faster |
| vecdot | 3 elements | 892.0 | 208.2 | 4.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 617,362.8 | 144,073.0 | 4.29× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 2,117.0 | 493.5 | 4.29× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 333,086.5 | 77,636.7 | 4.29× faster |
| bitwise or | 1,024 elements | 1,127.7 | 262.7 | 4.29× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 366,786.5 | 85,408.0 | 4.29× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 333,682.5 | 77,676.8 | 4.30× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,241.0 | 1,220.0 | 4.30× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 1,023,974.0 | 238,358.0 | 4.30× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 34,212.5 | 7,962.5 | 4.30× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 335,559.7 | 78,063.3 | 4.30× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 2,147.5 | 499.5 | 4.30× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,159.0 | 269.5 | 4.30× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 27,150.0 | 6,312.5 | 4.30× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,605.2 | 373.2 | 4.30× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 334,051.5 | 77,622.0 | 4.30× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 368,667.5 | 85,585.2 | 4.31× faster |
| Output reuse: round | 512 × 3, float64 | 1,829.2 | 424.5 | 4.31× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 14,219.5 | 3,299.0 | 4.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 181,720.0 | 42,120.0 | 4.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,750.0 | 1,100.0 | 4.32× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,701.5 | 394.0 | 4.32× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 27,187.5 | 6,287.5 | 4.32× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,311,020.0 | 533,840.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,150.0 | 265.6 | 4.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 26,750.0 | 6,175.0 | 4.33× faster |
| identity | 2 × 2 | 1,605.0 | 370.3 | 4.33× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,814,220.0 | 418,340.0 | 4.34× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,068.0 | 1,398.2 | 4.34× faster |
| Arguments: searchsorted right | 8 elements | 1,061.2 | 244.5 | 4.34× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,520.0 | 350.0 | 4.34× faster |
| Array method: sum | 3 elements | 648.4 | 149.2 | 4.35× faster |
| bitwise and | 1,024 elements | 1,120.8 | 257.8 | 4.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,000.0 | 460.0 | 4.35× faster |
| Contour: multiply row | 36 × 2, float64 | 1,385.0 | 318.5 | 4.35× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 16,036.5 | 3,687.0 | 4.35× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,494,700.0 | 1,262,760.0 | 4.35× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,675.5 | 2,452.7 | 4.35× faster |
| Contour: multiply row | 47 × 2, float64 | 1,395.0 | 320.5 | 4.35× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,554.5 | 1,276.0 | 4.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 26,887.5 | 6,175.0 | 4.35× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,189.2 | 2,568.3 | 4.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,127.5 | 258.8 | 4.36× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 542,240.0 | 124,320.0 | 4.36× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 11,428.7 | 2,619.3 | 4.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,573.8 | 818.0 | 4.37× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 10,035.5 | 2,295.3 | 4.37× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,865.0 | 2,483.7 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,600.0 | 4.37× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 34,950.0 | 7,987.5 | 4.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,281.0 | 521.3 | 4.38× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,538,300.0 | 1,265,500.0 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,290.0 | 980.0 | 4.38× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,712.8 | 2,444.8 | 4.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,149.6 | 262.1 | 4.39× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,926.2 | 79,703.2 | 4.39× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 350,710.5 | 79,794.5 | 4.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,000.0 | 455.0 | 4.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,720.0 | 2,438.5 | 4.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,000.0 | 2,500.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,800.0 | 2,000.0 | 4.40× faster |
| copy | 1,024 elements | 963.0 | 218.7 | 4.40× faster |
| Output reuse: floor divide | 8 × 3, float64 | 988.5 | 224.3 | 4.41× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,094,917.0 | 248,309.2 | 4.41× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,824.5 | 2,454.8 | 4.41× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 34,175.0 | 7,750.0 | 4.41× faster |
| Contour: multiply row | 48 × 2, float64 | 1,367.5 | 310.0 | 4.41× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,161.7 | 263.3 | 4.41× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,030.8 | 1,366.5 | 4.41× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,942.3 | 1,346.3 | 4.41× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,504.0 | 1,245.0 | 4.42× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,760.0 | 398.0 | 4.42× faster |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | 227,920.0 | 51,420.0 | 4.43× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,668.4 | 601.8 | 4.43× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 36,200.0 | 8,162.5 | 4.43× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,666.7 | 8,266.7 | 4.44× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 8,057.9 | 1,815.8 | 4.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,134.8 | 255.5 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,163.7 | 261.7 | 4.45× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 168,631.2 | 37,910.2 | 4.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,247.3 | 505.0 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,238.3 | 278.1 | 4.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,190.0 | 940.0 | 4.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,582.4 | 803.5 | 4.46× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 351,204.3 | 78,771.0 | 4.46× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,120.5 | 251.2 | 4.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 27,987.5 | 6,275.0 | 4.46× faster |
| ptp | 3 elements | 2,302.0 | 515.7 | 4.46× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,246.8 | 1,399.5 | 4.46× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,298.2 | 1,858.2 | 4.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,350.0 | 750.0 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,159.0 | 259.4 | 4.47× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 34,266.7 | 7,666.7 | 4.47× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 350,536.0 | 78,395.0 | 4.47× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 34,433.3 | 7,700.0 | 4.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,500.0 | 1,900.0 | 4.47× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 36,100.0 | 8,066.7 | 4.48× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,110.0 | 248.0 | 4.48× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,091,814.8 | 243,899.5 | 4.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,200.0 | 2,500.0 | 4.48× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,545.0 | 2,130.0 | 4.48× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 24,200.0 | 5,400.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,222.3 | 272.7 | 4.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,900.0 | 5,100.0 | 4.49× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,577.3 | 2,354.7 | 4.49× faster |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | 232,240.0 | 51,660.0 | 4.50× faster |
| argmin | 1,024 elements | 1,361.8 | 302.8 | 4.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,083.5 | 1,350.7 | 4.50× faster |
| Contour: multiply row | 40 × 2, float64 | 1,403.5 | 311.5 | 4.51× faster |
| Output reuse: subtract | 8 × 3, float64 | 695.5 | 154.3 | 4.51× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,065.5 | 2,674.0 | 4.51× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,150.0 | 6,000.0 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,184.4 | 261.7 | 4.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,577.0 | 789.8 | 4.53× faster |
| coplanar: integer points | 10,000 elements | 117,431.5 | 25,875.0 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,246.5 | 274.6 | 4.54× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,767.0 | 389.0 | 4.54× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,271.0 | 720.0 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,306.6 | 287.5 | 4.54× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 34,400.0 | 7,566.7 | 4.55× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 144,370.0 | 31,730.0 | 4.55× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,647.4 | 1,680.7 | 4.55× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 21,850.0 | 4,800.0 | 4.55× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 34,700.0 | 7,600.0 | 4.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,591.5 | 567.5 | 4.57× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,272.5 | 1,811.2 | 4.57× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 171,617.8 | 37,545.7 | 4.57× faster |
| repeat | 3 elements | 1,036.2 | 226.5 | 4.58× faster |
| copysign | 1,024 elements | 3,062.0 | 669.3 | 4.58× faster |
| flatnonzero | 3 elements | 1,285.0 | 280.7 | 4.58× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,420.0 | 310.0 | 4.58× faster |
| Output reuse: invert | 512 × 3, int64 | 1,293.2 | 282.2 | 4.58× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 34,066.7 | 7,433.3 | 4.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,430.0 | 530.0 | 4.58× faster |
| Arguments: ones dtype | 8 × 3, int64 | 1,061.5 | 231.2 | 4.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 686.5 | 149.5 | 4.59× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,050.0 | 664.0 | 4.59× faster |
| interp | 3 elements | 1,144.0 | 249.0 | 4.59× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,252.5 | 272.5 | 4.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 569,980.0 | 123,840.0 | 4.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,167.0 | 904.7 | 4.61× faster |
| integer operator.add | 1,024 elements, int64 | 1,127.0 | 244.4 | 4.61× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,034.8 | 658.0 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,189.5 | 257.8 | 4.61× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,055.0 | 662.0 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,164.5 | 1,118.5 | 4.62× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 36,033.3 | 7,800.0 | 4.62× faster |
| identity | 32 × 32 | 2,141.3 | 463.3 | 4.62× faster |
| bitwise invert | 1,024 elements | 1,015.6 | 219.3 | 4.63× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,136.0 | 677.0 | 4.63× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 841.6 | 181.5 | 4.64× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,200.0 | 1,120.8 | 4.64× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,860.0 | 2,340.0 | 4.64× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,183.3 | 1,116.7 | 4.64× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 7,128.1 | 1,533.3 | 4.65× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,216.0 | 1,336.7 | 4.65× faster |
| Array method: min | 3 elements | 657.9 | 141.4 | 4.65× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,630.0 | 350.0 | 4.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,240.0 | 910.0 | 4.66× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,164.0 | 679.0 | 4.66× faster |
| Output reuse: mean | 512 × 3, float64 | 10,384.5 | 2,228.3 | 4.66× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,287.0 | 705.0 | 4.66× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,556.1 | 1,619.3 | 4.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| bitwise not | 1,024 elements | 1,020.4 | 218.5 | 4.67× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,137.5 | 1,100.0 | 4.67× faster |
| integer remainder | 1,024 elements, int64 | 7,843.8 | 1,678.7 | 4.67× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,351.0 | 1,358.5 | 4.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,448.5 | 309.7 | 4.68× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,431.7 | 520.0 | 4.68× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,254.0 | 695.0 | 4.68× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,145.6 | 1,524.6 | 4.69× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,221.8 | 1,753.2 | 4.69× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 3,256.0 | 694.0 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,990.0 | 850.0 | 4.69× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,166.7 | 1,100.0 | 4.70× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,418.5 | 302.0 | 4.70× faster |
| Contour: add row in-place | 31 × 3, float64 | 1,219.5 | 259.5 | 4.70× faster |
| interp.unordered | 3 elements | 1,142.0 | 243.0 | 4.70× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,405.3 | 1,575.4 | 4.70× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,230.0 | 687.0 | 4.70× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 3,189.0 | 678.0 | 4.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,700.0 | 2,700.0 | 4.70× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,371.5 | 1,779.5 | 4.70× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,967.7 | 1,692.9 | 4.71× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,141.0 | 667.0 | 4.71× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,269.3 | 1,330.5 | 4.71× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,539.8 | 539.0 | 4.71× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 17,750.0 | 3,766.7 | 4.71× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,568.4 | 1,605.3 | 4.71× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,214.0 | 1,529.8 | 4.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,332.0 | 282.0 | 4.72× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,412.5 | 1,145.8 | 4.72× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,126,920.0 | 1,084,420.0 | 4.73× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 890,302.0 | 188,295.3 | 4.73× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,428.0 | 302.0 | 4.73× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 17,983.3 | 3,800.0 | 4.73× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 97,966.7 | 20,700.0 | 4.73× faster |
| Output reuse: greater equal | 8 × 3, float64 | 705.3 | 149.0 | 4.73× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,150.0 | 3,833.3 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 861.7 | 182.0 | 4.73× faster |
| unravel index | 1,024 elements | 16,007.0 | 3,378.3 | 4.74× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 98,300.0 | 20,733.3 | 4.74× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,850.0 | 390.0 | 4.74× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,127,020.0 | 1,080,700.0 | 4.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,300.0 | 4,700.0 | 4.74× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,935,320.0 | 407,800.0 | 4.75× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,348.0 | 1,337.0 | 4.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,115.0 | 2,130.0 | 4.75× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,362.5 | 1,129.2 | 4.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,694.5 | 2,670.5 | 4.75× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,000.0 | 3,783.3 | 4.76× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,857.9 | 1,650.9 | 4.76× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,508.8 | 1,577.2 | 4.76× faster |
| Output reuse: equal | 8 × 3, float64 | 703.8 | 147.8 | 4.76× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 482,100.0 | 101,020.0 | 4.77× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,165.0 | 663.0 | 4.77× faster |
| column stack | 3 elements | 1,916.0 | 400.7 | 4.78× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 885,679.3 | 185,214.0 | 4.78× faster |
| hstack | 1,024 elements | 2,517.7 | 526.5 | 4.78× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 473,340.0 | 98,960.0 | 4.78× faster |
| invert | 1,024 elements | 1,018.3 | 212.8 | 4.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,486.8 | 519.5 | 4.79× faster |
| Array method: max | 3 elements | 670.7 | 140.1 | 4.79× faster |
| argsort | 3 elements, non-monotonic | 1,314.8 | 274.5 | 4.79× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 3,182.0 | 664.0 | 4.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 879.8 | 183.5 | 4.79× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,287.0 | 685.0 | 4.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,219.4 | 254.1 | 4.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 750.0 | 4.80× faster |
| around | 1,024 elements | 1,747.3 | 364.0 | 4.80× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,217.5 | 1,503.5 | 4.80× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,261.4 | 1,512.3 | 4.80× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,509.0 | 314.2 | 4.80× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 486,700.0 | 101,340.0 | 4.80× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,329.2 | 1,108.3 | 4.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,860.0 | 2,050.0 | 4.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,780.0 | 370.0 | 4.81× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 883,669.8 | 183,490.2 | 4.82× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,751.5 | 7,215.5 | 4.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,200.0 | 4,600.0 | 4.83× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,218.7 | 666.0 | 4.83× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 489,000.0 | 101,180.0 | 4.83× faster |
| Output reuse: right shift | 8 × 3, int64 | 795.7 | 164.5 | 4.84× faster |
| full | 3 elements | 788.5 | 163.0 | 4.84× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 98,366.7 | 20,333.3 | 4.84× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,208.0 | 663.0 | 4.84× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,770.2 | 1,605.3 | 4.84× faster |
| 2D vector addition | existing row, tuple as left operand | 869.6 | 179.5 | 4.84× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 98,333.3 | 20,300.0 | 4.84× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,450.4 | 4,633.6 | 4.85× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,427.0 | 294.5 | 4.85× faster |
| integer mod | 1,024 elements, int64 | 8,104.3 | 1,672.1 | 4.85× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,224.0 | 252.5 | 4.85× faster |
| moveaxis | 1 × 3 | 2,368.5 | 488.3 | 4.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,800.0 | 4,700.0 | 4.85× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 884,200.3 | 182,239.0 | 4.85× faster |
| vstack | 1,024 elements | 2,844.7 | 586.3 | 4.85× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 98,700.0 | 20,333.3 | 4.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,700.0 | 350.0 | 4.86× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 98,500.0 | 20,266.7 | 4.86× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,237.5 | 254.5 | 4.86× faster |
| operator.xor | 1,024 elements | 1,216.9 | 249.8 | 4.87× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 155,370.5 | 31,881.5 | 4.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 3D vector addition | existing row, tuple as left operand | 891.8 | 182.8 | 4.88× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 156,088.7 | 31,996.7 | 4.88× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 98,766.7 | 20,233.3 | 4.88× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 348,508.0 | 71,366.0 | 4.88× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,300.0 | 1,290.0 | 4.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,420.0 | 905.0 | 4.88× faster |
| round | 1,024 elements | 1,474.8 | 301.9 | 4.88× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,546.0 | 521.0 | 4.89× faster |
| Output reuse: left shift | 8 × 3, int64 | 772.5 | 158.0 | 4.89× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 13,055.5 | 2,668.5 | 4.89× faster |
| array equiv | 3 elements | 1,863.3 | 380.8 | 4.89× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,314.0 | 677.0 | 4.90× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 37,533.3 | 7,666.7 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 838.6 | 171.2 | 4.90× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,543.0 | 519.0 | 4.90× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,745.6 | 1,580.7 | 4.90× faster |
| Output reuse: not equal | 8 × 3, float64 | 727.7 | 148.5 | 4.90× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,300.0 | 3,733.3 | 4.90× faster |
| full like | 3 elements | 1,045.5 | 213.2 | 4.90× faster |
| Arguments: std correction | 512 × 3, float64 | 28,585.0 | 5,830.0 | 4.90× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,116.0 | 431.5 | 4.90× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,364.9 | 1,501.8 | 4.90× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,978.3 | 1,626.5 | 4.91× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,696,520.0 | 549,440.0 | 4.91× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,262.0 | 257.0 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,050.0 | 2,250.0 | 4.91× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 13,105.5 | 2,668.5 | 4.91× faster |
| Output reuse: greater | 8 × 3, float64 | 709.7 | 144.5 | 4.91× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,425.0 | 1,104.2 | 4.91× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,307.5 | 266.0 | 4.92× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,105.2 | 1,241.2 | 4.92× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 160,151.3 | 32,559.5 | 4.92× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,454.4 | 1,514.0 | 4.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,090.0 | 830.0 | 4.93× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,775.0 | 360.0 | 4.93× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 17,916.7 | 3,633.3 | 4.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 793.0 | 160.7 | 4.93× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,502.8 | 710.0 | 4.93× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,183.3 | 3,683.3 | 4.94× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,147.4 | 1,447.4 | 4.94× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 17,783.3 | 3,600.0 | 4.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,750.0 | 4,600.0 | 4.95× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 37,600.0 | 7,600.0 | 4.95× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,999.3 | 1,615.0 | 4.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,900.0 | 2,200.0 | 4.95× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,808.3 | 566.7 | 4.96× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,069.0 | 1,224.0 | 4.96× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,464.8 | 295.3 | 4.96× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 345,648.0 | 69,638.0 | 4.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,800.0 | 6,000.0 | 4.97× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,350.0 | 4,500.0 | 4.97× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,364.3 | 677.0 | 4.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,001.8 | 1,207.5 | 4.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,030.0 | 810.0 | 4.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,460.0 | 695.0 | 4.98× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,538.0 | 710.5 | 4.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 594,693.2 | 119,382.5 | 4.98× faster |
| Output reuse: stack | 512 × 3, float64 | 7,397.5 | 1,484.8 | 4.98× faster |
| Output reuse: less | 8 × 3, float64 | 711.5 | 142.7 | 4.98× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 490,374.2 | 98,240.7 | 4.99× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,228.1 | 1,447.4 | 4.99× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,857.9 | 1,571.9 | 5.00× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,708,840.0 | 541,860.0 | 5.00× faster |
| in-place subtract | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place multiply | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| in-place add | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place floor divide | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 351,586.0 | 70,292.0 | 5.00× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,084.0 | 1,216.0 | 5.00× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,209.1 | 241.5 | 5.01× faster |
| Output reuse: std | 512 × 3, float64 | 30,144.0 | 6,020.0 | 5.01× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,984.0 | 1,195.0 | 5.01× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,841.7 | 566.7 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 881.6 | 175.6 | 5.02× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,409.0 | 678.2 | 5.03× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 596,844.7 | 118,719.2 | 5.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 804.8 | 160.0 | 5.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 618,553.0 | 122,958.7 | 5.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,593.5 | 2,105.8 | 5.03× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 37,400.0 | 7,433.3 | 5.03× faster |
| 2D vector addition | existing row, tuple as right operand | 842.7 | 167.5 | 5.03× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 142,894.0 | 28,398.0 | 5.03× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,575.7 | 313.0 | 5.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,450.0 | 5.03× faster |
| around | 3 elements | 1,266.8 | 251.5 | 5.04× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,360.0 | 1,262.0 | 5.04× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,403.5 | 4,445.0 | 5.04× faster |
| moveaxis | 16 × 64 | 2,442.3 | 484.5 | 5.04× faster |
| diff | 1,024 elements | 3,003.2 | 595.8 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 24,977.7 | 4,954.7 | 5.04× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,780.7 | 1,542.1 | 5.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 587,740.5 | 116,465.5 | 5.05× faster |
| 2D vector subtraction | existing row, tuple as right operand | 854.2 | 169.2 | 5.05× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,213.8 | 2,815.5 | 5.05× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 144,088.0 | 28,538.0 | 5.05× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 805.5 | 159.3 | 5.06× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,447.4 | 1,470.2 | 5.07× faster |
| integer floor divide | 1,024 elements, int64 | 7,909.1 | 1,560.1 | 5.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,860.0 | 3,720.0 | 5.07× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 38,033.3 | 7,500.0 | 5.07× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,070.3 | 1,591.2 | 5.07× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 45,501.5 | 8,968.5 | 5.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,139.5 | 815.2 | 5.08× faster |
| operator.floordiv | 1,024 elements | 7,820.5 | 1,539.5 | 5.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,200.0 | 2,400.0 | 5.08× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,995.0 | 5,900.0 | 5.08× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,069.5 | 1,192.0 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 903.6 | 177.4 | 5.09× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,195.3 | 3,177.0 | 5.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,473.8 | 289.1 | 5.10× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 346,250.8 | 67,814.3 | 5.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,682.8 | 1,111.7 | 5.11× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,214.0 | 628.5 | 5.11× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,713.3 | 726.0 | 5.11× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 97,866.7 | 19,133.3 | 5.11× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 4,008.3 | 782.7 | 5.12× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,435.0 | 475.5 | 5.12× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 23,870.0 | 4,660.0 | 5.12× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,605.0 | 313.3 | 5.12× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,129.5 | 1,584.5 | 5.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 892.8 | 173.9 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,508.2 | 293.8 | 5.13× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,415.0 | 665.0 | 5.14× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,964.7 | 1,550.5 | 5.14× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,157.0 | 1,976.3 | 5.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,850.0 | 2,500.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 892,208.0 | 173,115.2 | 5.15× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,102.8 | 1,571.2 | 5.16× faster |
| Arguments: isclose atol | 512 × 3, float64 | 20,535.0 | 3,980.0 | 5.16× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 244,040.0 | 47,260.0 | 5.16× faster |
| Output reuse: round | 8 × 3, float64 | 1,145.3 | 221.8 | 5.16× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,550.0 | 300.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,850.0 | 2,100.0 | 5.17× faster |
| integer operator.invert | 1,024 elements, int64 | 1,053.3 | 203.8 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,066.0 | 4,074.2 | 5.17× faster |
| 3D vector addition | existing row, tuple as right operand | 894.8 | 172.8 | 5.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,213.3 | 813.3 | 5.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,940.0 | 760.0 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 490,294.7 | 94,455.8 | 5.19× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 872.5 | 167.9 | 5.20× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,596.3 | 307.2 | 5.20× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,644.5 | 893.5 | 5.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 345,651.7 | 66,428.5 | 5.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 345,898.3 | 66,472.5 | 5.20× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 142,624.0 | 27,402.0 | 5.20× faster |
| Arguments: allclose atol | 512 × 3, float64 | 22,270.0 | 4,275.0 | 5.21× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,724.5 | 523.0 | 5.21× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 18,078.4 | 3,466.0 | 5.22× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,690.2 | 324.0 | 5.22× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 245,660.0 | 47,080.0 | 5.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,750.0 | 1,100.0 | 5.23× faster |
| indices | 32 × 32 | 4,059.7 | 776.5 | 5.23× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,025.8 | 1,534.3 | 5.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,250.0 | 5,400.0 | 5.23× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,416.3 | 1,608.5 | 5.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,183.5 | 1,946.0 | 5.23× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 346,008.5 | 66,118.5 | 5.23× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 882.1 | 168.5 | 5.23× faster |
| logical and: int64 / float scalar | 576 elements | 2,213.0 | 422.8 | 5.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 2,100.0 | 5.24× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,582.5 | 493.0 | 5.24× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,228.2 | 1,570.5 | 5.24× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 143,398.0 | 27,358.0 | 5.24× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,301.2 | 629.5 | 5.24× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 346,828.5 | 66,071.3 | 5.25× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 400.0 | 5.25× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,973.2 | 1,517.2 | 5.26× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,027,312.3 | 195,481.5 | 5.26× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 346,360.5 | 65,896.2 | 5.26× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,962.2 | 1,134.3 | 5.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,050.0 | 5,905.0 | 5.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,400.0 | 5,400.0 | 5.26× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,445.8 | 654.7 | 5.26× faster |
| searchsorted | 3 elements | 1,066.2 | 202.5 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,553.1 | 294.9 | 5.27× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 160,373.0 | 30,422.0 | 5.27× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 344,659.0 | 65,349.0 | 5.27× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 347,153.5 | 65,758.5 | 5.28× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,285.3 | 432.8 | 5.28× faster |
| Array protocol: repr | 1,024 int64 elements | 31,400.0 | 5,943.6 | 5.28× faster |
| 3D vector subtraction | existing row, tuple as right operand | 922.0 | 174.5 | 5.28× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 227,380.0 | 43,020.0 | 5.29× faster |
| logical and: int64 / float scalar first | 576 elements | 2,224.2 | 420.8 | 5.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,287.1 | 4,023.0 | 5.29× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 4,236.7 | 800.4 | 5.29× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 21,185.0 | 4,000.0 | 5.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,566.0 | 295.3 | 5.30× faster |
| logical and: int64 / int scalar first | 576 elements | 2,258.5 | 425.3 | 5.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,505.1 | 282.8 | 5.32× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 143,136.0 | 26,864.0 | 5.33× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 103,600.0 | 19,433.3 | 5.33× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,291.5 | 429.7 | 5.33× faster |
| in-place subtract | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,400.0 | 450.0 | 5.33× faster |
| in-place add | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| full | 1,024 elements | 1,120.7 | 210.0 | 5.34× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 17,691.3 | 3,313.2 | 5.34× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 18,483.9 | 3,454.8 | 5.35× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,067.5 | 199.5 | 5.35× faster |
| Output reuse: var | 512 × 3, float64 | 29,029.7 | 5,422.2 | 5.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,450.0 | 5,500.0 | 5.35× faster |
| logical and: int64 / int scalar | 576 elements | 2,355.3 | 439.8 | 5.36× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 143,424.0 | 26,762.0 | 5.36× faster |
| Arguments: index range | 8 × 3, float64 | 2,366.5 | 441.5 | 5.36× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 104,766.7 | 19,533.3 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,907.0 | 4,083.6 | 5.36× faster |
| Arguments: fromiter count | 512 Python integers | 9,015.0 | 1,680.0 | 5.37× faster |
| full like | 1,024 elements | 1,402.5 | 261.3 | 5.37× faster |
| meshgrid | two 32-element vectors | 13,518.3 | 2,515.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,030.1 | 4,095.3 | 5.38× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 104,733.3 | 19,466.7 | 5.38× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 17,888.7 | 3,322.1 | 5.38× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 105,933.3 | 19,666.7 | 5.39× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 143,290.0 | 26,588.0 | 5.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,150.0 | 5,400.0 | 5.40× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,164.3 | 1,141.5 | 5.40× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 90,982.7 | 16,847.3 | 5.40× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 17,098.6 | 3,162.5 | 5.41× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,671.2 | 678.8 | 5.41× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,775.0 | 512.5 | 5.41× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 92,360.0 | 17,029.5 | 5.42× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 17,005.2 | 3,135.1 | 5.42× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,437.0 | 449.0 | 5.43× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,244.8 | 1,885.3 | 5.43× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,675.0 | 491.7 | 5.44× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,914,240.0 | 1,086,720.0 | 5.44× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,332.2 | 612.0 | 5.44× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,024,671.0 | 188,175.2 | 5.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,350.0 | 1,900.0 | 5.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,232.5 | 1,877.2 | 5.45× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,391.7 | 438.8 | 5.45× faster |
| Column-major output: add | 128 × 256, int64, transposed | 18,057.2 | 3,307.5 | 5.46× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,947.0 | 1,088.0 | 5.47× faster |
| take | 3 elements | 1,103.2 | 201.8 | 5.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 874.3 | 159.8 | 5.47× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,970.5 | 1,454.8 | 5.48× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,150.5 | 1,121.7 | 5.48× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 17,237.8 | 3,143.3 | 5.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,925,840.0 | 1,080,560.0 | 5.48× faster |
| in-place true divide | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 23,145.0 | 4,205.0 | 5.50× faster |
| round | 3 elements | 1,063.5 | 193.0 | 5.51× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,542.5 | 1,187.0 | 5.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,200.0 | 1,850.0 | 5.51× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 463,703.0 | 84,054.3 | 5.52× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,374.5 | 1,880.3 | 5.52× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 19,090.7 | 3,459.8 | 5.52× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 463,937.5 | 84,039.2 | 5.52× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 17,705.2 | 3,202.2 | 5.53× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,974.0 | 357.0 | 5.53× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,880.0 | 340.0 | 5.53× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 464,698.5 | 83,981.5 | 5.53× faster |
| fromiter | 1,024 elements | 18,831.2 | 3,398.7 | 5.54× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 151,534.0 | 27,290.0 | 5.55× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,680.0 | 83,999.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Contour: bound column add | 40 × 2, float64 | 705.0 | 126.5 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 22,443.4 | 4,025.8 | 5.57× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 169,257.0 | 30,284.2 | 5.59× faster |
| vstack | 3 elements | 2,153.5 | 385.2 | 5.59× faster |
| sum | 1,024 elements | 1,714.6 | 306.3 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 475,984.5 | 84,884.5 | 5.61× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 476,008.2 | 84,866.2 | 5.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 1,300.0 | 5.62× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,520.0 | 448.2 | 5.62× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 1,019,440.0 | 181,180.0 | 5.63× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,768.3 | 1,380.0 | 5.63× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,036.0 | 1,427.5 | 5.63× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,557.0 | 1,164.0 | 5.63× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,984.8 | 1,949.0 | 5.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,703.9 | 2,958.6 | 5.65× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,125.0 | 5,140.0 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 472,831.3 | 83,417.7 | 5.67× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,960.5 | 1,404.2 | 5.67× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,815.0 | 320.0 | 5.67× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,315.0 | 1,818.0 | 5.67× faster |
| stack | 1,024 elements | 3,058.7 | 537.8 | 5.69× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,234.5 | 1,094.5 | 5.70× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 474,694.3 | 83,306.8 | 5.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,550.0 | 4,300.0 | 5.71× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 28,260.0 | 4,940.0 | 5.72× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,589.5 | 451.7 | 5.73× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 873,360.0 | 152,260.0 | 5.74× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 1,043,760.0 | 181,900.0 | 5.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,636.3 | 2,896.9 | 5.74× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,190.0 | 380.0 | 5.76× faster |
| array | 1,024 elements | 36,640.5 | 6,353.8 | 5.77× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,766.3 | 1,343.0 | 5.78× faster |
| inner | 3 elements | 942.0 | 162.5 | 5.80× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 136,716.3 | 23,581.0 | 5.80× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 12,120.0 | 2,090.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 148,196.8 | 25,505.8 | 5.81× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,118.5 | 1,397.2 | 5.81× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 18,689.4 | 3,215.2 | 5.81× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 462,240.0 | 79,280.0 | 5.83× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 18,775.7 | 3,220.2 | 5.83× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 147,082.0 | 25,207.8 | 5.83× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,349.7 | 1,431.0 | 5.83× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,413.3 | 1,441.7 | 5.84× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,937.5 | 1,358.0 | 5.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 650.0 | 5.85× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 584,232.0 | 99,862.0 | 5.85× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 436,460.0 | 74,560.0 | 5.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 700.0 | 5.86× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 22,820.5 | 3,895.2 | 5.86× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,124,314.2 | 191,506.5 | 5.87× faster |
| Arguments: var correction | 512 × 3, float64 | 29,950.0 | 5,100.0 | 5.87× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,681,833.3 | 285,533.3 | 5.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,750.0 | 4,200.0 | 5.89× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 139,403.2 | 23,648.2 | 5.89× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,865.5 | 1,332.5 | 5.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,350.0 | 4,800.0 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,085.0 | 5,260.0 | 5.91× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 1,433,632.0 | 242,546.0 | 5.91× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 21,024.6 | 3,553.9 | 5.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 1,441,522.0 | 243,636.0 | 5.92× faster |
| Arguments: index range | 512 × 3, float64 | 29,900.0 | 5,050.0 | 5.92× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,622,433.3 | 273,900.0 | 5.92× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,112,053.3 | 187,518.3 | 5.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,100.0 | 4,400.0 | 5.93× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,943.0 | 496.0 | 5.93× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,085.0 | 5,070.0 | 5.93× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 460,447.0 | 77,337.7 | 5.95× faster |
| all | 1,024 elements | 3,322.7 | 557.5 | 5.96× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,669,200.0 | 279,833.3 | 5.96× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 53,655.0 | 8,990.0 | 5.97× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 460,436.0 | 77,081.3 | 5.97× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,875.0 | 1,317.7 | 5.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,700.0 | 4,300.0 | 5.98× faster |
| Arguments: interp period | 512 elements | 21,210.0 | 3,545.0 | 5.98× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 462,532.2 | 77,298.2 | 5.98× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 54,520.0 | 9,105.0 | 5.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 700.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,703,766.7 | 283,666.7 | 6.01× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,719.0 | 1,282.5 | 6.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,550.0 | 4,900.0 | 6.03× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 463,024.2 | 76,632.7 | 6.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,400.0 | 4,700.0 | 6.04× faster |
| integer divide | 3 elements, int64 | 928.5 | 153.7 | 6.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 450.0 | 6.04× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,720.0 | 450.0 | 6.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 21,027.3 | 3,467.2 | 6.06× faster |
| ones | 1,024 elements | 1,280.7 | 210.8 | 6.08× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 447,680.0 | 73,600.0 | 6.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,200.0 | 6.08× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,590.5 | 1,246.5 | 6.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,685.0 | 440.0 | 6.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,045.0 | 8,855.0 | 6.10× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,366.0 | 2,026.0 | 6.10× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,365.0 | 223.5 | 6.11× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,587.0 | 1,241.0 | 6.11× faster |
| Column-major output: add | 99 × 331, int64, transposed | 20,163.8 | 3,291.6 | 6.13× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| integer true divide | 3 elements, int64 | 933.5 | 152.2 | 6.13× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 770,640.0 | 125,600.0 | 6.14× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 20,220.0 | 3,294.2 | 6.14× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,226,260.0 | 525,080.0 | 6.14× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 434,460.0 | 70,680.0 | 6.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,900.0 | 3,400.0 | 6.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,900.0 | 4,700.0 | 6.15× faster |
| amin | 1,024 elements | 1,524.9 | 247.9 | 6.15× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 20,233.4 | 3,287.3 | 6.16× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 293,380.0 | 47,660.0 | 6.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 19,981.9 | 3,239.8 | 6.17× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,100.0 | 340.0 | 6.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,150.0 | 510.0 | 6.18× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,875.3 | 1,274.2 | 6.18× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 103,866.7 | 16,800.0 | 6.18× faster |
| clip | 3 elements | 2,044.1 | 330.2 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=bool | 8 elements | 1,180.0 | 190.0 | 6.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 53,560.0 | 8,620.0 | 6.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,750.0 | 3,500.0 | 6.21× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 104,000.0 | 16,733.3 | 6.22× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 480,220.0 | 77,060.0 | 6.23× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,248.7 | 1,320.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,667,300.0 | 266,766.7 | 6.25× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 294,940.0 | 47,160.0 | 6.25× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,912.8 | 1,264.3 | 6.26× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,655.0 | 9,850.0 | 6.26× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 397,472.0 | 63,491.8 | 6.26× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 104,966.7 | 16,766.7 | 6.26× faster |
| Output reuse: clip | 8 × 3, float64 | 2,309.5 | 368.8 | 6.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,000.0 | 3,350.0 | 6.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,260.0 | 520.0 | 6.27× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,075.0 | 9,740.0 | 6.27× faster |
| Array method: any | 3 elements | 1,633.5 | 260.5 | 6.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,140.0 | 500.0 | 6.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,550.0 | 1,200.0 | 6.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,400.0 | 3,400.0 | 6.29× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,822.8 | 1,241.7 | 6.30× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,720,900.0 | 272,100.0 | 6.32× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,030.5 | 1,109.0 | 6.34× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 104,866.7 | 16,533.3 | 6.34× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 296,200.0 | 46,560.0 | 6.36× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 481,000.0 | 75,500.0 | 6.37× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 814,760.0 | 127,880.0 | 6.37× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,626,720.0 | 254,920.0 | 6.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,100.0 | 4,400.0 | 6.39× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,302.5 | 1,143.0 | 6.39× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 294,400.0 | 45,980.0 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,320.0 | 8,785.0 | 6.41× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 479,100.0 | 74,540.0 | 6.43× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,141.5 | 1,111.0 | 6.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,986.3 | 464.5 | 6.43× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 474,080.0 | 73,740.0 | 6.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,032.5 | 471.3 | 6.44× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,402.5 | 1,149.0 | 6.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 450.0 | 6.44× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 56,875.0 | 8,785.0 | 6.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,500.0 | 4,400.0 | 6.48× faster |
| linspace: dtype=int64 | 512 samples | 7,515.0 | 1,160.0 | 6.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,240.0 | 500.0 | 6.48× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,639.8 | 1,177.8 | 6.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,200.0 | 4,500.0 | 6.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| amax | 1,024 elements | 1,537.9 | 236.3 | 6.51× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,398.6 | 2,668.4 | 6.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,400.0 | 4,500.0 | 6.53× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,313.8 | 506.5 | 6.54× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,743.5 | 1,182.5 | 6.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,953.3 | 1,214.0 | 6.55× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,126.0 | 477.0 | 6.55× faster |
| ones like | 3 elements | 1,261.0 | 192.0 | 6.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,350.0 | 510.0 | 6.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,448.5 | 70,850.5 | 6.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,719.0 | 1,174.5 | 6.57× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,854,000.0 | 281,800.0 | 6.58× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,632.0 | 4,045.2 | 6.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,570.0 | 390.0 | 6.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 486,856.5 | 73,879.3 | 6.59× faster |
| Arguments: unique options | 512 elements | 33,600.0 | 5,095.0 | 6.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| zeros like: dtype=bool | 512 elements | 1,255.0 | 190.0 | 6.61× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,438.5 | 217.8 | 6.61× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 16,930.2 | 2,562.1 | 6.61× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,809.5 | 1,181.8 | 6.61× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,866.8 | 1,189.5 | 6.61× faster |
| zeros like: dtype=int | 512 elements | 1,390.0 | 210.0 | 6.62× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,475,165.3 | 222,502.5 | 6.63× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,732.8 | 1,165.5 | 6.63× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,246.0 | 1,242.0 | 6.64× faster |
| integer operator.matmul | 3 elements, int64 | 916.7 | 137.9 | 6.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 900.0 | 6.67× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 2,000.0 | 300.0 | 6.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 450.0 | 6.67× faster |
| floor divide | 1,024 elements | 14,379.0 | 2,156.3 | 6.67× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,535.8 | 530.0 | 6.67× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,197.0 | 1,227.7 | 6.68× faster |
| ones | 3 elements | 971.0 | 145.4 | 6.68× faster |
| Output reuse: stack | 8 × 3, float64 | 2,567.0 | 384.2 | 6.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,350.0 | 1,100.0 | 6.68× faster |
| argmin | 3 elements | 1,049.2 | 157.0 | 6.68× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 13,573.5 | 2,026.0 | 6.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,350.0 | 500.0 | 6.70× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,008.3 | 1,193.5 | 6.71× faster |
| zeros like: dtype=int | 8 elements | 1,175.0 | 175.0 | 6.71× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,035.3 | 1,193.5 | 6.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,972.2 | 1,183.0 | 6.74× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 175.0 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,838.7 | 1,160.7 | 6.75× faster |
| ones like | 1,024 elements | 1,588.2 | 235.0 | 6.76× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,062.1 | 304.7 | 6.77× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,219.8 | 623.0 | 6.77× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,787,900.0 | 263,933.3 | 6.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 450.0 | 6.78× faster |
| tile | 1,024 elements | 3,204.0 | 471.7 | 6.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,707.0 | 398.0 | 6.80× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,286.0 | 483.0 | 6.80× faster |
| cross | 1,024 × 3 | 27,947.0 | 4,099.3 | 6.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,422.5 | 1,234.0 | 6.83× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,943.5 | 1,163.8 | 6.83× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,082.8 | 66,771.5 | 6.83× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,279.8 | 626.0 | 6.84× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,911.7 | 1,156.2 | 6.84× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,083,300.5 | 158,035.7 | 6.85× faster |
| broadcast to | 1,024 elements | 2,291.8 | 334.2 | 6.86× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 17,804.7 | 2,596.1 | 6.86× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,862.0 | 417.0 | 6.86× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,663.0 | 388.0 | 6.86× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,300.0 | 1,500.0 | 6.87× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,945.0 | 1,156.0 | 6.87× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,825.0 | 411.0 | 6.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.87× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 455,692.0 | 66,257.3 | 6.88× faster |
| mod | 1,024 elements | 14,297.0 | 2,077.7 | 6.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| argmax | 3 elements | 1,155.5 | 167.5 | 6.90× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,085,671.5 | 157,366.0 | 6.90× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 500.0 | 6.90× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,089,003.0 | 157,641.0 | 6.91× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,692.3 | 1,111.0 | 6.92× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 18,177.4 | 2,622.6 | 6.93× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 456,842.5 | 65,750.5 | 6.95× faster |
| zeros like: dtype=float | 512 elements | 1,390.0 | 200.0 | 6.95× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,697.8 | 1,107.5 | 6.95× faster |
| remainder | 1,024 elements | 14,324.0 | 2,055.5 | 6.97× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,262.2 | 1,184.2 | 6.98× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,090,357.5 | 156,152.5 | 6.98× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,951.0 | 1,138.5 | 6.98× faster |
| hstack | 3 elements | 1,755.8 | 251.2 | 6.99× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,613.0 | 1,232.0 | 6.99× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 456,694.5 | 65,299.7 | 6.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,714.7 | 1,101.7 | 7.00× faster |
| Array method: mean | 1,024 elements | 3,103.5 | 442.5 | 7.01× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,642.0 | 376.0 | 7.03× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,845.0 | 404.0 | 7.04× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 694,649.2 | 98,608.5 | 7.04× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,043.8 | 289.7 | 7.05× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,877.3 | 1,116.2 | 7.06× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 154,670.7 | 21,896.2 | 7.06× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 478,609.5 | 67,720.0 | 7.07× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,912.8 | 411.5 | 7.08× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,839.7 | 1,107.5 | 7.08× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 153,713.0 | 21,703.0 | 7.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,500.0 | 3,600.0 | 7.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,800.0 | 3,500.0 | 7.09× faster |
| linspace: dtype=bool | 512 samples | 7,025.0 | 990.0 | 7.10× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 460,702.5 | 64,914.8 | 7.10× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 478,998.8 | 67,477.0 | 7.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 459,919.0 | 64,734.2 | 7.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 450.0 | 7.11× faster |
| broadcast to | 3 elements | 2,263.8 | 317.7 | 7.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| isclose | 1,024 elements | 19,878.2 | 2,779.2 | 7.15× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,612.0 | 1,343.3 | 7.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,066.8 | 288.3 | 7.17× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,751.0 | 522.0 | 7.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,953.2 | 3,333.0 | 7.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,909.8 | 2,765.0 | 7.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,142.2 | 296.9 | 7.22× faster |
| unique: return index | 8 elements | 5,345.0 | 740.0 | 7.22× faster |
| meshgrid | two 3-element vectors | 11,977.5 | 1,657.5 | 7.23× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,559.0 | 1,045.7 | 7.23× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,420.7 | 3,239.5 | 7.23× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,654.0 | 367.0 | 7.23× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,739.1 | 378.5 | 7.24× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,074.5 | 562.7 | 7.24× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,629.0 | 363.0 | 7.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| expand dims | 1,024 elements | 1,515.2 | 209.0 | 7.25× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 746.0 | 102.7 | 7.26× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,855.7 | 2,734.5 | 7.26× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,028,714.3 | 141,476.0 | 7.27× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 379,093.0 | 52,037.8 | 7.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,200.0 | 1,400.0 | 7.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,612.5 | 1,044.2 | 7.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,051,571.7 | 144,221.5 | 7.29× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,804.2 | 247.2 | 7.30× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,104.7 | 288.3 | 7.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,606.0 | 1,039.3 | 7.32× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,806.0 | 519.0 | 7.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 450.0 | 7.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 450.0 | 7.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,923.0 | 1,215.2 | 7.34× faster |
| indices | 2 × 2 | 2,713.3 | 369.5 | 7.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,000.0 | 3,400.0 | 7.35× faster |
| broadcast shapes | 1,024 elements | 1,407.0 | 191.3 | 7.36× faster |
| mean: empty rows | 576 elements | 8,728.0 | 1,186.0 | 7.36× faster |
| broadcast shapes | 3 elements | 1,426.5 | 193.5 | 7.37× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,563.0 | 346.7 | 7.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,700.0 | 2,800.0 | 7.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,130.9 | 287.9 | 7.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,615.0 | 1,025.7 | 7.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,996.7 | 1,209.7 | 7.44× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,157.0 | 558.0 | 7.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,350.0 | 3,400.0 | 7.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,450.0 | 1,400.0 | 7.46× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 449,946.3 | 60,274.5 | 7.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,503.3 | 1,806.3 | 7.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,700.0 | 3,300.0 | 7.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,700.0 | 3,300.0 | 7.48× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 451,099.0 | 60,265.0 | 7.49× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 146,571.5 | 19,566.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,500.0 | 1,400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 453,537.2 | 60,406.5 | 7.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,018.2 | 61,382.3 | 7.51× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,207.8 | 560.0 | 7.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,300.0 | 2,700.0 | 7.52× faster |
| allclose | 1,024 elements | 22,094.0 | 2,938.3 | 7.52× faster |
| operator.matmul | 3 elements | 957.3 | 127.3 | 7.52× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 463,019.3 | 61,497.3 | 7.53× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 770.0 | 102.3 | 7.53× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,167.6 | 287.5 | 7.54× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,643.2 | 1,013.8 | 7.54× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,463.3 | 326.6 | 7.54× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 454,297.0 | 60,223.8 | 7.54× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,158.5 | 1,214.0 | 7.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 450.0 | 7.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 450.0 | 7.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 450.0 | 7.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 450.0 | 7.56× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 717,212.2 | 94,913.7 | 7.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,700.0 | 3,400.0 | 7.56× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,709.8 | 490.3 | 7.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 147,229.5 | 19,431.7 | 7.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,237.1 | 426.6 | 7.59× faster |
| integer operator.true divide | 3 elements, int64 | 1,040.2 | 137.0 | 7.59× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 17,459.0 | 2,294.2 | 7.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,200.0 | 3,300.0 | 7.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 460,180.2 | 60,248.5 | 7.64× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,553.8 | 1,117.5 | 7.65× faster |
| outer | 3 elements | 2,237.5 | 292.3 | 7.66× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 485,929.0 | 63,467.5 | 7.66× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,481.7 | 2,152.3 | 7.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| repeat | 1,024 elements | 6,902.2 | 899.7 | 7.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,000.0 | 2,600.0 | 7.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,300.0 | 557.3 | 7.72× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,293.0 | 1,204.3 | 7.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,850.0 | 2,700.0 | 7.72× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,597.2 | 854.3 | 7.72× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,840.0 | 2,690.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,230.0 | 7,900.0 | 7.75× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,629.5 | 984.0 | 7.75× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,605.7 | 980.7 | 7.76× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,518.3 | 195.7 | 7.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,943.4 | 377.0 | 7.81× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,771.3 | 1,122.5 | 7.81× faster |
| isneginf | 3 elements | 1,434.3 | 183.3 | 7.83× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,550.3 | 4,027.7 | 7.83× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,898.8 | 369.5 | 7.84× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 468,226.5 | 59,518.3 | 7.87× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,070.0 | 390.0 | 7.87× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 447,401.0 | 56,816.8 | 7.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.87× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,241.5 | 1,173.3 | 7.88× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,599.5 | 964.7 | 7.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,680.0 | 340.0 | 7.88× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,181.8 | 1,796.8 | 7.89× faster |
| zeros like | 1,024 elements | 1,350.5 | 170.8 | 7.90× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 456,112.2 | 57,614.5 | 7.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 454,721.7 | 57,387.0 | 7.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 455,264.0 | 57,428.3 | 7.93× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 455,960.3 | 57,432.0 | 7.94× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 454,948.0 | 57,267.0 | 7.94× faster |
| expand dims | 3 elements | 1,510.5 | 190.0 | 7.95× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 455,898.7 | 57,184.0 | 7.97× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,801.3 | 476.5 | 7.98× faster |
| linspace: dtype=int64 | 8 samples | 5,905.0 | 740.0 | 7.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,793.4 | 1,474.6 | 8.00× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,962.5 | 1,120.5 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,493.0 | 310.9 | 8.02× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 21,215.0 | 2,640.0 | 8.04× faster |
| mean method: out | 512 × 4 × 3, float64 | 55,875.0 | 6,945.0 | 8.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,780.5 | 1,463.7 | 8.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 57,700.0 | 7,165.0 | 8.05× faster |
| prod | 3 elements | 1,308.2 | 162.2 | 8.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,567.8 | 1,186.0 | 8.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 452,953.5 | 56,135.3 | 8.07× faster |
| cumsum | 3 elements | 1,550.3 | 192.0 | 8.07× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,746.0 | 1,204.0 | 8.09× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,070.5 | 1,118.0 | 8.11× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 10,532.5 | 1,297.5 | 8.12× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,020.0 | 372.0 | 8.12× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,520.7 | 1,658.5 | 8.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,986.2 | 733.3 | 8.16× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,226.3 | 1,739.8 | 8.18× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,119.3 | 380.7 | 8.19× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,352.5 | 408.5 | 8.21× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 453,330.2 | 55,177.2 | 8.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 450.0 | 8.22× faster |
| matmul | 3 elements | 970.9 | 118.0 | 8.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,390.5 | 1,138.3 | 8.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 466,610.5 | 56,555.7 | 8.25× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 18,117.3 | 2,195.5 | 8.25× faster |
| Arguments: split axis | 512 × 3, float64 | 6,850.0 | 830.0 | 8.25× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,885.3 | 591.5 | 8.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 446,836.3 | 53,902.5 | 8.29× faster |
| mean function: out | 512 × 4 × 3, float64 | 57,565.0 | 6,930.0 | 8.31× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,777.8 | 1,175.2 | 8.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,500.0 | 900.0 | 8.33× faster |
| stack | 3 elements | 2,290.2 | 274.5 | 8.34× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 996,884.2 | 119,392.5 | 8.35× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,224.2 | 385.5 | 8.36× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,320.3 | 1,233.5 | 8.37× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,040,769.7 | 123,661.2 | 8.42× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,004,006.0 | 119,106.5 | 8.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 450.0 | 8.44× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,675.0 | 435.0 | 8.45× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 720,660.2 | 85,283.3 | 8.45× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,460.0 | 8,920.0 | 8.46× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,527.0 | 297.7 | 8.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| isneginf | 1,024 elements | 2,327.2 | 273.7 | 8.50× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,871.0 | 3,982.5 | 8.50× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,692.3 | 1,137.0 | 8.52× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 3,011.8 | 353.2 | 8.53× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 997,289.5 | 116,688.2 | 8.55× faster |
| Arguments: split axis | 8 × 3, float64 | 6,698.0 | 782.2 | 8.56× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 19,221.0 | 2,238.4 | 8.59× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,677.3 | 427.0 | 8.61× faster |
| Output reuse: sum | 8 × 3, float64 | 2,030.0 | 235.0 | 8.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,626.2 | 418.8 | 8.66× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,275.0 | 840.0 | 8.66× faster |
| outer | 1,024 elements | 16,079.5 | 1,844.8 | 8.72× faster |
| 3D vector dot product | pre-existing rows | 679.2 | 77.7 | 8.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,399.2 | 274.0 | 8.76× faster |
| Output reuse: radians | 512 × 3, float64 | 2,701.7 | 307.3 | 8.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,709.5 | 307.0 | 8.83× faster |
| split | 1,024 elements | 7,516.5 | 847.0 | 8.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.87× faster |
| 2D vector dot product | pre-existing rows | 680.3 | 76.6 | 8.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,000.0 | 900.0 | 8.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 450.0 | 8.89× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,716.5 | 305.5 | 8.89× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,153.8 | 1,815.8 | 8.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,450.0 | 500.0 | 8.90× faster |
| radians | 1,024 elements | 1,972.7 | 221.6 | 8.90× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 31,990.0 | 3,590.0 | 8.91× faster |
| rad2deg | 1,024 elements | 1,974.8 | 221.2 | 8.93× faster |
| degrees | 1,024 elements | 1,972.6 | 220.9 | 8.93× faster |
| deg2rad | 1,024 elements | 1,982.4 | 221.3 | 8.96× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,330.0 | 7,940.0 | 8.98× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 70,080.0 | 7,800.0 | 8.98× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 600.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 443,160.5 | 49,162.8 | 9.01× faster |
| Output reuse: any | 8 × 3, float64 | 2,186.0 | 241.5 | 9.05× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 444,979.5 | 49,078.0 | 9.07× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,482.8 | 383.5 | 9.08× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,316.8 | 1,136.0 | 9.08× faster |
| random.uniform | 3 elements | 2,312.5 | 254.5 | 9.09× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 440,853.2 | 48,404.0 | 9.11× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 71,205.0 | 7,815.0 | 9.11× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,145.0 | 5,830.0 | 9.12× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 446,668.8 | 48,996.0 | 9.12× faster |
| Output reuse: prod | 8 × 3, float64 | 1,983.5 | 217.5 | 9.12× faster |
| Array method: mean | 3 elements | 2,600.5 | 284.7 | 9.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 54,825.0 | 5,950.0 | 9.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 650.0 | 9.23× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,497.5 | 270.5 | 9.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,270.0 | 5,740.0 | 9.28× faster |
| zeros like | 3 elements | 1,071.7 | 115.5 | 9.28× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 12,175.0 | 1,310.0 | 9.29× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 441,359.5 | 47,465.2 | 9.30× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 445,446.5 | 47,888.5 | 9.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 443,351.8 | 47,512.5 | 9.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 400.0 | 9.37× faster |
| array split | 1,024 elements | 6,963.0 | 741.8 | 9.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 442,569.2 | 47,130.7 | 9.39× faster |
| cumprod | 3 elements | 1,426.6 | 151.7 | 9.41× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,120.0 | 650.0 | 9.42× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,434.0 | 364.5 | 9.42× faster |
| linspace: endpoint=False | 512 samples | 4,820.0 | 510.0 | 9.45× faster |
| mean | 1,024 elements | 3,087.5 | 325.8 | 9.48× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,872.3 | 302.7 | 9.49× faster |
| linspace | 1,024 elements | 6,887.6 | 725.7 | 9.49× faster |
| diagflat | 32 elements | 5,103.0 | 537.5 | 9.49× faster |
| fabs | 1,024 elements | 2,507.5 | 264.0 | 9.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 600.0 | 9.50× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,895.0 | 6,720.0 | 9.51× faster |
| Array method: any | 1,024 elements | 2,513.0 | 263.3 | 9.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,800.0 | 2,900.0 | 9.59× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 11,510.0 | 1,200.0 | 9.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 811,562.3 | 84,596.3 | 9.59× faster |
| Output reuse: all | 8 × 3, float64 | 2,148.0 | 223.5 | 9.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,700.0 | 800.0 | 9.62× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,962.0 | 411.2 | 9.63× faster |
| Arguments: identity dtype | 512 × 512, int64 | 317,625.0 | 32,955.0 | 9.64× faster |
| sum | 3 elements | 1,352.4 | 140.0 | 9.66× faster |
| linalg.det | 3 × 3 | 2,730.6 | 282.6 | 9.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 600.0 | 9.67× faster |
| Arguments: interp period | 8 elements | 10,891.2 | 1,125.2 | 9.68× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 426,718.7 | 43,917.5 | 9.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 400.0 | 9.75× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 150,968.0 | 15,478.0 | 9.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 53,875.0 | 5,520.0 | 9.76× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 830,900.0 | 85,066.7 | 9.77× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 837,633.3 | 85,666.7 | 9.78× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 65,465.0 | 6,690.0 | 9.79× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,054.3 | 1,639.2 | 9.79× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,115.0 | 8,049.0 | 9.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 600.0 | 9.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,792.2 | 588.3 | 9.85× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 812,213.3 | 82,442.5 | 9.85× faster |
| determinant | 3 × 3 | 2,809.7 | 281.0 | 10.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,595.5 | 159.5 | 10.00× faster |
| split | 3 elements | 6,745.7 | 674.3 | 10.00× faster |
| Output reuse: amax | 8 × 3, float64 | 2,174.8 | 217.3 | 10.01× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 712,642.2 | 70,981.0 | 10.04× faster |
| tile | 3 elements | 2,606.2 | 259.2 | 10.05× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,813.3 | 180.0 | 10.07× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,916.0 | 586.8 | 10.08× faster |
| Output reuse: amin | 8 × 3, float64 | 2,207.2 | 218.5 | 10.10× faster |
| Output reuse: amin | 512 × 3, float64 | 15,988.0 | 1,579.5 | 10.12× faster |
| linspace: dtype=bool | 8 samples | 5,670.0 | 560.0 | 10.13× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 751,574.7 | 74,222.8 | 10.13× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 496,780.7 | 48,829.5 | 10.17× faster |
| Output reuse: amax | 512 × 3, float64 | 16,045.5 | 1,577.0 | 10.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 78,280.0 | 7,690.0 | 10.18× faster |
| Array method: all | 3 elements | 1,349.1 | 132.4 | 10.19× faster |
| amin | 3 elements | 1,276.4 | 125.2 | 10.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 500.0 | 10.20× faster |
| amax | 3 elements | 1,261.7 | 123.6 | 10.21× faster |
| linspace: retstep=True | 512 samples | 5,415.0 | 530.0 | 10.22× faster |
| unique: axis=0, return counts | 512 × 2 | 218,115.0 | 21,285.0 | 10.25× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 392,213.5 | 38,267.2 | 10.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| array split | 3 elements | 6,049.8 | 587.8 | 10.29× faster |
| dot | 3 elements | 709.9 | 68.8 | 10.32× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 860,885.2 | 83,379.7 | 10.32× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 835,700.0 | 80,866.7 | 10.33× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 496,176.5 | 47,942.0 | 10.35× faster |
| in-place mod | 1,024 elements | 8,300.0 | 800.0 | 10.37× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,880.0 | 470.0 | 10.38× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,809.5 | 1,231.5 | 10.40× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 860,393.8 | 82,703.0 | 10.40× faster |
| diagflat | 3 elements | 4,613.0 | 442.0 | 10.44× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 37,899.8 | 3,627.0 | 10.45× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 509,556.2 | 48,727.3 | 10.46× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,940.0 | 280.0 | 10.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,735.0 | 450.0 | 10.52× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 700.0 | 10.57× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 509,866.5 | 48,229.0 | 10.57× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 164,920.0 | 15,595.5 | 10.57× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 85,952.5 | 8,112.5 | 10.60× faster |
| isposinf | 3 elements | 1,953.3 | 183.5 | 10.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 335,110.0 | 31,390.0 | 10.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,500.0 | 700.0 | 10.71× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,000.0 | 560.0 | 10.71× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 858,600.0 | 80,100.0 | 10.72× faster |
| isposinf | 1,024 elements | 2,953.0 | 274.7 | 10.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,850.0 | 450.0 | 10.78× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,824.5 | 354.0 | 10.80× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 415,333.3 | 38,366.7 | 10.83× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 834,733.3 | 77,066.7 | 10.83× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 528,254.0 | 48,766.3 | 10.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,332.3 | 1,230.3 | 10.84× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,059.5 | 190.0 | 10.84× faster |
| 2D vector squared length | pre-existing rows | 805.9 | 73.9 | 10.90× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 530,276.0 | 48,610.0 | 10.91× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,430.0 | 680.0 | 10.93× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 524,866.0 | 47,938.0 | 10.95× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 526,060.0 | 47,976.0 | 10.97× faster |
| unique: axis=0, return index | 512 × 2 | 236,895.0 | 21,600.0 | 10.97× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 412,033.3 | 37,566.7 | 10.97× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,841.3 | 349.3 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 500.0 | 11.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 700.0 | 11.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,745.0 | 7,515.0 | 11.01× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 421,033.3 | 38,166.7 | 11.03× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 536,471.5 | 48,576.5 | 11.04× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 528,053.5 | 47,780.7 | 11.05× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 226,587.0 | 20,498.0 | 11.05× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 708,077.2 | 63,900.3 | 11.08× faster |
| 3D vector squared length | pre-existing rows | 819.2 | 73.8 | 11.10× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 430,266.7 | 38,700.0 | 11.12× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 679,051.5 | 61,007.0 | 11.13× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,912.8 | 171.7 | 11.14× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 824,500.0 | 73,900.0 | 11.16× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,793.0 | 1,145.2 | 11.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 500.0 | 11.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 500.0 | 11.20× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 547,402.5 | 48,866.5 | 11.20× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 167,720.0 | 14,960.0 | 11.21× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 537,205.0 | 47,912.0 | 11.21× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,680.3 | 327.5 | 11.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,455.0 | 1,730.0 | 11.25× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,146.0 | 279.3 | 11.27× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,131,160.0 | 455,140.0 | 11.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 700.0 | 11.29× faster |
| squared length | 3 elements | 773.4 | 68.4 | 11.31× faster |
| linspace: dtype=float64 | 512 samples | 5,895.0 | 520.0 | 11.34× faster |
| interp.periodic | 3 elements | 11,420.0 | 1,007.3 | 11.34× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,398.2 | 299.5 | 11.35× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,736.8 | 328.5 | 11.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 500.0 | 11.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 500.0 | 11.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 500.0 | 11.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 553,832.5 | 48,564.8 | 11.40× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 547,950.8 | 47,996.0 | 11.42× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 829,200.0 | 72,533.3 | 11.43× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,665.8 | 320.0 | 11.46× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,290.0 | 460.0 | 11.50× faster |
| argwhere | 3 elements | 2,484.4 | 215.8 | 11.51× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 421,966.7 | 36,633.3 | 11.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,287.2 | 198.5 | 11.52× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,087.2 | 181.0 | 11.53× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,906.2 | 165.0 | 11.55× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 704,486.0 | 60,911.8 | 11.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,670.0 | 490.0 | 11.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,219.0 | 191.5 | 11.59× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 553,767.2 | 47,754.0 | 11.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,135.0 | 1,650.0 | 11.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 500.0 | 11.60× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,934.2 | 1,200.3 | 11.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,150.0 | 700.0 | 11.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 260,925.0 | 22,180.0 | 11.76× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 393,175.0 | 33,375.0 | 11.78× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,705.5 | 1,077.5 | 11.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,825.0 | 1,765.0 | 11.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 500.0 | 11.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 500.0 | 11.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 500.0 | 11.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,756.3 | 1,250.0 | 11.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 578,734.0 | 48,941.2 | 11.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 984,666.2 | 82,909.8 | 11.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,521.5 | 1,050.0 | 11.93× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,708,680.0 | 895,300.0 | 11.96× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,965.3 | 498.5 | 11.97× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 415,266.7 | 34,600.0 | 12.00× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,499.2 | 706.2 | 12.03× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 984,522.0 | 81,789.8 | 12.04× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 721,132.5 | 59,870.8 | 12.04× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 579,473.8 | 48,096.2 | 12.05× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 589,926.2 | 48,808.7 | 12.09× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 556,474.0 | 45,964.0 | 12.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,470.0 | 450.0 | 12.16× faster |
| linspace: subnormal scalar endpoints | 8 samples | 5,855.0 | 480.0 | 12.20× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 553,870.0 | 45,314.0 | 12.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 13,269.0 | 1,084.5 | 12.24× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 556,654.0 | 45,400.0 | 12.26× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 556,918.0 | 45,412.0 | 12.26× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 560,938.0 | 45,620.0 | 12.30× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 559,798.0 | 45,462.0 | 12.31× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 411,133.3 | 33,366.7 | 12.32× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 590,506.5 | 47,914.2 | 12.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,314.0 | 1,078.5 | 12.34× faster |
| roll | 1,024 elements | 7,166.8 | 577.5 | 12.41× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 560,504.0 | 45,130.0 | 12.42× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,605,400.0 | 450,960.0 | 12.43× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 567,572.0 | 45,550.0 | 12.46× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,745.0 | 299.0 | 12.53× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 815,733.3 | 64,933.3 | 12.56× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 583,774.0 | 46,100.0 | 12.66× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,651.8 | 1,154.0 | 12.70× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,410,060.0 | 898,660.0 | 12.70× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 8,783.0 | 691.7 | 12.70× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 448,600.0 | 35,000.0 | 12.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 600.0 | 12.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 600.0 | 12.83× faster |
| linspace: endpoint=False | 8 samples | 4,240.0 | 330.0 | 12.85× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 700,413.0 | 54,412.2 | 12.87× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 626,395.8 | 48,420.0 | 12.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,700.0 | 1,600.0 | 12.94× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 3,022.5 | 232.2 | 13.01× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 625,815.0 | 48,081.3 | 13.02× faster |
| 3D vector distance | pre-existing rows | 2,041.3 | 156.7 | 13.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 600.0 | 13.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,615.0 | 350.0 | 13.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,280.0 | 400.0 | 13.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,000.5 | 151.5 | 13.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,900.0 | 1,500.0 | 13.27× faster |
| Arguments: size axis | 512 × 3, float64 | 2,190.0 | 165.0 | 13.27× faster |
| Arguments: randint dtype | 8 Boolean elements | 5,324.0 | 398.0 | 13.38× faster |
| 2D vector distance | pre-existing rows | 2,066.7 | 154.3 | 13.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,909.5 | 142.5 | 13.40× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,339.0 | 172.5 | 13.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,400.0 | 1,500.0 | 13.60× faster |
| roll | 3 elements | 6,506.0 | 475.8 | 13.68× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,635.0 | 263.5 | 13.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 37,622.0 | 2,725.0 | 13.81× faster |
| nanmax | 1,024 elements, finite/NaN | 3,680.5 | 264.2 | 13.93× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,950.0 | 1,000.0 | 13.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,000.0 | 1,000.0 | 14.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 550.0 | 14.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| Arguments: size axis | 8 × 3, float64 | 2,201.0 | 157.0 | 14.02× faster |
| nanmin | 1,024 elements, finite/NaN | 3,652.0 | 260.3 | 14.03× faster |
| 2D vector length (norm) | pre-existing rows | 1,366.2 | 97.1 | 14.07× faster |
| Arguments: unique equal nan | 8 elements | 9,557.3 | 674.0 | 14.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,900.0 | 1,400.0 | 14.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| linspace: retstep=True | 8 samples | 4,745.0 | 330.0 | 14.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,290.0 | 500.0 | 14.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 500.0 | 14.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 500.0 | 14.60× faster |
| mean | 3 elements | 2,585.0 | 176.0 | 14.69× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 191,807.3 | 13,049.5 | 14.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,350.0 | 500.0 | 14.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,415.0 | 1,110.0 | 14.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,400.0 | 500.0 | 14.80× faster |
| 3D vector squared distance | pre-existing rows | 1,335.5 | 90.2 | 14.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 500.0 | 15.00× faster |
| nansum | 1,024 elements, finite/NaN | 9,344.2 | 622.5 | 15.01× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,200.0 | 1,000.0 | 15.20× faster |
| distance | 3 elements | 2,158.5 | 141.9 | 15.22× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,330.0 | 350.0 | 15.23× faster |
| squared distance | 3 elements | 1,279.7 | 84.0 | 15.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,650.0 | 500.0 | 15.30× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,134.1 | 269.3 | 15.35× faster |
| linspace: dtype=float64 | 8 samples | 5,070.0 | 330.0 | 15.36× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,500.0 | 1,000.0 | 15.50× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 766,756.2 | 49,000.8 | 15.65× faster |
| 2D vector squared distance | pre-existing rows | 1,386.2 | 88.6 | 15.65× faster |
| any | 3 elements | 2,500.5 | 159.0 | 15.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 450.0 | 15.78× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 770,009.7 | 48,568.2 | 15.85× faster |
| var | 1,024 elements | 12,569.2 | 784.5 | 16.02× faster |
| isclose | 16 × 16, strided int64, broadcast column | 26,911.2 | 1,676.8 | 16.05× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 623,720.0 | 38,740.0 | 16.10× faster |
| 3D vector length (norm) | pre-existing rows | 1,625.6 | 99.7 | 16.31× faster |
| random.seed | seed value | 1,524.3 | 93.2 | 16.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 632,120.0 | 38,660.0 | 16.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 400.0 | 16.50× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 807,525.5 | 48,930.2 | 16.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 800.0 | 16.63× faster |
| linalg.norm | 3 elements | 1,492.8 | 89.4 | 16.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 400.0 | 16.75× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 650,620.0 | 38,840.0 | 16.75× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 810,707.8 | 48,289.3 | 16.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 400.0 | 16.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 450.0 | 16.89× faster |
| std | 1,024 elements | 13,236.8 | 782.5 | 16.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 400.0 | 17.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 400.0 | 17.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 400.0 | 17.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 400.0 | 17.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 400.0 | 17.25× faster |
| random.randint | 3 elements | 5,110.7 | 296.0 | 17.27× faster |
| nanmax | 3 elements, finite/NaN | 3,117.5 | 180.3 | 17.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,850.0 | 800.0 | 17.31× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 675,860.0 | 38,960.0 | 17.35× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,619.0 | 322.5 | 17.42× faster |
| nanmin | 3 elements, finite/NaN | 3,147.5 | 180.5 | 17.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,340.0 | 420.0 | 17.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,050.0 | 800.0 | 17.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,192.3 | 636.3 | 17.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,050.0 | 400.0 | 17.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 400.0 | 17.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 400.0 | 17.75× faster |
| normalize | 3 elements | 2,202.3 | 122.9 | 17.91× faster |
| linspace | 3 elements | 5,293.4 | 295.3 | 17.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,300.0 | 900.0 | 18.11× faster |
| all | 3 elements | 2,216.8 | 122.1 | 18.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,700.0 | 800.0 | 18.37× faster |
| Output reuse: var | 8 × 3, float64 | 11,353.0 | 616.5 | 18.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 903,696.3 | 48,927.0 | 18.47× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,931.0 | 643.5 | 18.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 700.0 | 18.71× faster |
| Arguments: unique options | 8 elements | 18,467.8 | 986.0 | 18.73× faster |
| sum | 128 values, packed bool | 2,454.7 | 131.0 | 18.74× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,719.0 | 1,210.7 | 18.76× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 909,249.0 | 48,288.7 | 18.83× faster |
| 2D vector normalization | pre-existing rows | 2,491.0 | 131.7 | 18.91× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,400.0 | 970.0 | 18.97× faster |
| isclose | 16 × 16, strided float64, broadcast column | 21,726.5 | 1,143.8 | 19.00× faster |
| 3D vector normalization | pre-existing rows | 2,519.7 | 131.6 | 19.15× faster |
| any | 1,024 elements | 2,998.8 | 156.3 | 19.19× faster |
| unique: return counts | 8 elements | 9,640.0 | 500.0 | 19.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,450.0 | 800.0 | 19.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,500.0 | 800.0 | 19.37× faster |
| Output reuse: mean | 8 × 3, float64 | 4,597.8 | 233.7 | 19.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,750.0 | 800.0 | 19.69× faster |
| Output reuse: std | 8 × 3, float64 | 11,994.2 | 608.3 | 19.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 800.0 | 19.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,900.0 | 700.0 | 19.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,000.0 | 700.0 | 20.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,000.0 | 800.0 | 20.00× faster |
| Arguments: var correction | 8 × 3, float64 | 11,150.7 | 557.5 | 20.00× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,114.0 | 305.3 | 20.03× faster |
| Arguments: std correction | 8 × 3, float64 | 11,680.0 | 577.7 | 20.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,300.0 | 800.0 | 20.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.0 | 700.0 | 20.43× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,189.5 | 547.2 | 20.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,550.0 | 700.0 | 20.79× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,599.7 | 315.0 | 20.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,700.0 | 700.0 | 21.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,681.2 | 553.7 | 21.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,800.0 | 700.0 | 21.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,890.0 | 1,165.0 | 21.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,000.0 | 600.0 | 21.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,200.0 | 700.0 | 21.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,200.0 | 700.0 | 21.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,250.0 | 700.0 | 21.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,400.0 | 700.0 | 22.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.0 | 700.0 | 22.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,300.0 | 600.0 | 22.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,550.0 | 700.0 | 22.21× faster |
| sum | 16,384 values, packed bool | 14,663.7 | 660.0 | 22.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,400.0 | 600.0 | 22.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,400.0 | 600.0 | 22.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 700.0 | 22.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 700.0 | 22.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,550.0 | 600.0 | 22.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,600.0 | 600.0 | 22.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,900.0 | 700.0 | 22.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,000.0 | 700.0 | 22.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,750.0 | 600.0 | 22.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,850.0 | 600.0 | 23.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,200.0 | 700.0 | 23.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,200.0 | 700.0 | 23.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,900.0 | 600.0 | 23.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,350.0 | 700.0 | 23.36× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,519.5 | 230.5 | 23.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,450.0 | 600.0 | 24.08× faster |
| nansum | 3 elements, finite/NaN | 4,172.8 | 171.7 | 24.30× faster |
| coplanar: integer points | 576 elements | 37,049.3 | 1,523.0 | 24.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,600.0 | 600.0 | 24.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,950.0 | 600.0 | 24.92× faster |
| Array protocol: contains | 3 int64 elements | 1,623.9 | 65.1 | 24.94× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,000.0 | 600.0 | 25.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,300.0 | 600.0 | 25.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 600.0 | 26.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,050.0 | 600.0 | 26.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,060.0 | 550.0 | 27.38× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 54,580.0 | 1,980.0 | 27.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,470.7 | 148.0 | 30.21× faster |
| Arguments: allclose atol | 8 × 3, float64 | 17,278.0 | 532.3 | 32.46× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 17,341.0 | 532.0 | 32.60× faster |
| unique | 3 elements | 7,200.0 | 218.6 | 32.94× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 19,279.5 | 549.3 | 35.10× faster |
| allclose | 3 elements | 17,429.2 | 459.5 | 37.93× faster |
| var | 3 elements | 10,505.2 | 259.5 | 40.48× faster |
| Arguments: isclose atol | 8 × 3, float64 | 15,188.8 | 370.0 | 41.05× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 15,243.7 | 370.7 | 41.12× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 234,540.0 | 5,560.0 | 42.18× faster |
| std | 3 elements | 11,208.5 | 263.0 | 42.62× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 17,115.5 | 394.0 | 43.44× faster |
| unique: axis=0, return index | 8 × 2 | 31,870.0 | 730.0 | 43.66× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,399.0 | 968.0 | 43.80× faster |
| unique: axis=0, return counts | 8 × 2 | 38,310.0 | 810.0 | 47.30× faster |
| isclose | 3 elements | 15,293.3 | 317.8 | 48.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,140.0 | 960.0 | 51.19× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 122,393.7 | 2,354.8 | 51.98× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 174,040.0 | 2,480.0 | 70.18× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 32,260.3 | 253.8 | 127.13× faster |
| 3D vector cross product | pre-existing rows | 18,552.0 | 142.6 | 130.11× faster |
| cross | 3 elements | 17,726.0 | 124.4 | 142.47× faster |
| Array protocol: repr | 3 int64 elements | 21,012.0 | 95.4 | 220.28× faster |
| coplanar | 4 points | 23,289.3 | 98.3 | 237.04× faster |
| coplanar | 1,024 points | 1,453,801.7 | 2,423.0 | 600.00× faster |
| get vector math | Python setting | — | 63.8 | — |
| set vector math | Python setting | — | 49.4 | — |
| vector math | Python setting | — | 1,257.0 | — |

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

# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-30 17:57 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**9875 benchmark measurements** · **4936 NumPy comparisons**

nvarray faster than NumPy: **4693/4936**
Output reuse at or above 2.0× NumPy: **844/1372**
Median nvarray vs NumPy: **2.95× faster** · Average nvarray vs NumPy: **4.44× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 9,815.8 | 26,517.3 | 2.70× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,973.8 | 26,325.2 | 2.64× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 9,350.4 | 24,008.0 | 2.57× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,820.0 | 56,700.0 | 1.97× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,340.0 | 55,520.0 | 1.96× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,500.0 | 46,340.0 | 1.82× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,960.0 | 47,740.0 | 1.77× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,040.0 | 36,840.0 | 1.75× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,433.3 | 250,366.7 | 1.65× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,220.0 | 36,280.0 | 1.63× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 10,775.0 | 17,470.0 | 1.62× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 41,581.8 | 67,046.5 | 1.61× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 150,066.7 | 241,733.3 | 1.61× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,780.0 | 36,360.0 | 1.60× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 152,800.0 | 242,800.0 | 1.59× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 10,845.0 | 17,225.0 | 1.59× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 153,166.7 | 242,333.3 | 1.58× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,680.0 | 34,280.0 | 1.58× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,800.0 | 34,340.0 | 1.58× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,677.1 | 15,237.2 | 1.57× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 157,666.7 | 247,566.7 | 1.57× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 156,000.0 | 244,833.3 | 1.57× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,000.0 | 32,880.0 | 1.57× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,800.0 | 33,660.0 | 1.54× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,220.0 | 31,100.0 | 1.54× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.6 | 82.4 | 1.54× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 449.0 | 680.0 | 1.51× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,540.0 | 29,520.0 | 1.51× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,320.0 | 32,160.0 | 1.51× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,960.0 | 37,620.0 | 1.51× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,000.0 | 34,640.0 | 1.51× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,880.0 | 37,320.0 | 1.50× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 460.0 | 690.0 | 1.50× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,420.0 | 36,520.0 | 1.50× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,320.0 | 33,220.0 | 1.49× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,780.0 | 29,240.0 | 1.48× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,560.0 | 36,060.0 | 1.47× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,400.0 | 35,740.0 | 1.46× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,780.0 | 33,340.0 | 1.46× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,580.0 | 30,780.0 | 1.43× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,880.0 | 31,080.0 | 1.42× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,800.0 | 34,600.0 | 1.40× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,060.0 | 32,140.0 | 1.39× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,440.0 | 38,120.0 | 1.39× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,760.0 | 32,980.0 | 1.39× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,260.0 | 32,160.0 | 1.38× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 51.4 | 71.0 | 1.38× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,780.0 | 32,740.0 | 1.38× slower |
| interp **NumPy wins** | 1,024 elements | 7,825.3 | 10,766.7 | 1.38× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,320.0 | 37,480.0 | 1.37× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 19,966.2 | 27,366.8 | 1.37× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,140.0 | 32,580.0 | 1.35× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,800.0 | 36,120.0 | 1.35× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 27,520.0 | 36,960.0 | 1.34× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,740.0 | 35,420.0 | 1.32× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,000.0 | 35,700.0 | 1.32× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,023.7 | 13,116.2 | 1.31× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 155,680.0 | 203,680.0 | 1.31× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,140.0 | 32,840.0 | 1.31× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,940.0 | 37,700.0 | 1.30× slower |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 26,913.1 | 34,382.2 | 1.28× slower |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 27,307.9 | 34,813.5 | 1.27× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,540.0 | 33,580.0 | 1.27× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,168.0 | 11,595.1 | 1.26× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,204.7 | 11,633.1 | 1.26× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,000.0 | 24,000.0 | 1.26× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,480.0 | 23,260.0 | 1.26× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,251.2 | 11,610.9 | 1.26× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,200.3 | 11,539.7 | 1.25× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,680.0 | 38,440.0 | 1.25× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,210.3 | 11,535.2 | 1.25× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,199.3 | 11,465.7 | 1.25× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,352.2 | 27,770.8 | 1.24× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 46,300.0 | 57,366.7 | 1.24× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,506.4 | 11,756.1 | 1.24× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,433.3 | 57,233.3 | 1.23× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,166.7 | 56,900.0 | 1.23× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,860.0 | 23,240.0 | 1.23× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,534.3 | 11,748.5 | 1.23× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,575.7 | 11,789.4 | 1.23× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,559.4 | 11,766.2 | 1.23× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 18,560.0 | 22,840.0 | 1.23× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,585.4 | 11,768.5 | 1.23× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 47,800.0 | 58,433.4 | 1.22× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,598.4 | 11,709.3 | 1.22× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,880.0 | 29,760.0 | 1.20× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,880.0 | 34,500.0 | 1.19× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,720.0 | 35,420.0 | 1.19× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,630.6 | 11,418.0 | 1.19× slower |
| Strided predicates: isneginf **NumPy wins** | 256 × 128, float64, fully reversed | 22,980.1 | 27,234.2 | 1.19× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,800.0 | 25,740.0 | 1.18× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,240.0 | 27,120.0 | 1.17× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,180.0 | 24,660.0 | 1.16× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,420.0 | 26,060.0 | 1.16× slower |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,380.0 | 1,600.0 | 1.16× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 8,753.0 | 10,143.5 | 1.16× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 54,400.0 | 62,733.3 | 1.15× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,600.0 | 26,000.0 | 1.15× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,200.0 | 23,200.0 | 1.15× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,120.0 | 26,480.0 | 1.15× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,979.8 | 11,373.2 | 1.14× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,500.0 | 25,620.0 | 1.14× slower |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 2 × 3 × 3 | 143,646.5 | 163,526.0 | 1.14× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,740.0 | 32,700.0 | 1.14× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,295.0 | 3,740.0 | 1.14× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,260.0 | 25,200.0 | 1.13× slower |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,961.4 | 35,026.9 | 1.13× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 31,360.0 | 35,320.0 | 1.13× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,200.0 | 17,100.0 | 1.12× slower |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 32,059.2 | 35,947.5 | 1.12× slower |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,409.5 | 1,572.5 | 1.12× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,960.0 | 35,480.0 | 1.11× slower |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 3 × 3 | 74,714.5 | 82,724.0 | 1.11× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 1,379.5 | 1,525.5 | 1.11× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,200.0 | 20,060.0 | 1.10× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,220.0 | 24,380.0 | 1.10× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 36,140.0 | 39,620.0 | 1.10× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 37,960.0 | 41,560.0 | 1.09× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,620.0 | 24,740.0 | 1.09× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,675.0 | 4,015.0 | 1.09× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,540.0 | 23,520.0 | 1.09× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,200.0 | 13,300.0 | 1.09× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,432.5 | 6,999.3 | 1.09× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,620.0 | 30,040.0 | 1.09× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 2,072.9 | 2,253.1 | 1.09× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,820.0 | 25,840.0 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,660.0 | 38,640.0 | 1.08× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,300.0 | 26,300.0 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,800.0 | 17,100.0 | 1.08× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,860.0 | 22,560.0 | 1.08× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,280.0 | 24,000.0 | 1.08× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,560.0 | 38,260.0 | 1.08× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 28,220.0 | 30,320.0 | 1.07× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 55,166.7 | 59,266.7 | 1.07× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 2,081.4 | 2,234.9 | 1.07× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,680.0 | 27,540.0 | 1.07× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,140.0 | 26,860.0 | 1.07× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 54,100.0 | 57,800.0 | 1.07× slower |
| bincount **NumPy wins** | 1,024 elements | 1,547.0 | 1,652.5 | 1.07× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 35,840.0 | 38,280.0 | 1.07× slower |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 2 × 3 × 3 | 154,778.0 | 164,473.0 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 51,500.0 | 54,500.0 | 1.06× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,960.0 | 23,220.0 | 1.06× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,657.1 | 12,323.1 | 1.06× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,940.0 | 26,360.0 | 1.06× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 24,920.0 | 26,320.0 | 1.06× slower |
| stack: rank 3, int64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 56,433.3 | 59,600.0 | 1.06× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,950.0 | 12,600.0 | 1.05× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,650.0 | 16,500.0 | 1.05× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 43,540.0 | 45,840.0 | 1.05× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 18,260.0 | 19,200.0 | 1.05× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 36,580.0 | 38,440.0 | 1.05× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,000.0 | 14,700.0 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,000.0 | 23,100.0 | 1.05× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,466.5 | 7,833.0 | 1.05× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,020.0 | 30,440.0 | 1.05× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 13,875.5 | 14,550.5 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 70,800.0 | 74,200.0 | 1.05× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,720.0 | 25,900.0 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,140.0 | 26,320.0 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 29,940.0 | 31,300.0 | 1.05× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 75,800.0 | 79,140.0 | 1.04× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 425,104.5 | 443,657.8 | 1.04× slower |
| isclose **NumPy wins** | 128 × 128, strided int64, broadcast column | 73,588.0 | 76,788.0 | 1.04× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 35,500.0 | 37,040.0 | 1.04× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,200.0 | 15,800.0 | 1.04× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 871,742.0 | 905,385.2 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.5 | 87.8 | 1.04× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,060.0 | 20,800.0 | 1.04× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 154,702.0 | 160,340.0 | 1.04× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 40,240.0 | 41,660.0 | 1.04× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,340.0 | 27,260.0 | 1.03× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,760.0 | 21,480.0 | 1.03× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 69,860.0 | 72,260.0 | 1.03× slower |
| Strided predicates: isposinf **NumPy wins** | 256 × 128, float64, fully reversed | 24,401.8 | 25,226.3 | 1.03× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,420.0 | 25,240.0 | 1.03× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 13,876.5 | 14,335.0 | 1.03× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 14,539.2 | 15,019.0 | 1.03× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 9,818.0 | 10,140.5 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 421,922.7 | 435,671.8 | 1.03× slower |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 3 × 3 | 80,209.5 | 82,810.5 | 1.03× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 3,577.5 | 3,691.5 | 1.03× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 41,040.0 | 42,320.0 | 1.03× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 13,889.5 | 14,317.3 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 43,720.0 | 45,040.0 | 1.03× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 2,158.4 | 2,223.3 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 420,019.5 | 432,484.5 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 27,520.0 | 28,320.0 | 1.03× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 45,640.0 | 46,920.0 | 1.03× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 34,280.0 | 35,240.0 | 1.03× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 417,963.8 | 429,297.0 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,160.0 | 20,700.0 | 1.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,180.0 | 23,800.0 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 869,910.2 | 892,995.8 | 1.03× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,060.0 | 26,720.0 | 1.03× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 74,300.0 | 76,160.0 | 1.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 40,020.0 | 41,020.0 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,240.0 | 25,860.0 | 1.02× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 40,140.0 | 41,120.0 | 1.02× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 37,360.0 | 38,260.0 | 1.02× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 11,700.0 | 11,975.0 | 1.02× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 77,666.0 | 79,380.0 | 1.02× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 140,176.0 | 143,216.0 | 1.02× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 36,560.0 | 37,340.0 | 1.02× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 9,982.5 | 10,191.0 | 1.02× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 879,082.8 | 897,085.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 86.7 | 88.5 | 1.02× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 138,792.0 | 141,574.0 | 1.02× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 77,660.0 | 79,180.0 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 81,280.0 | 82,780.0 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 39,300.0 | 40,000.0 | 1.02× slower |
| norm: rank 1, int64, reversed, axis=None, ord=1 **NumPy wins** | 35,937 elements | 38,140.0 | 38,800.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 87.0 | 88.5 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,520.0 | 22,880.0 | 1.02× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 35,860.0 | 36,380.0 | 1.01× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 30,845.3 | 31,284.0 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 41,140.0 | 41,720.0 | 1.01× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,552.0 | 5,629.3 | 1.01× slower |
| argsort **NumPy wins** | 64 × 64, bool, strided axis 0 | 27,118.3 | 27,487.8 | 1.01× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,466.5 | 8,567.0 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 131,058.0 | 132,590.0 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 70,920.0 | 71,740.0 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,800.0 | 8,900.0 | 1.01× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 81,580.0 | 82,500.0 | 1.01× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 121,669.7 | 123,014.8 | 1.01× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 69,480.0 | 70,180.0 | 1.01× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 118,426.3 | 119,612.7 | 1.01× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 148,400.0 | 149,833.3 | 1.01× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,960.0 | 22,160.0 | 1.01× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 24,500.0 | 24,700.0 | 1.01× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,480.0 | 27,700.0 | 1.01× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 732.0 | 737.0 | 1.01× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 52,150.0 | 52,500.0 | 1.01× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 38,940.0 | 39,200.0 | 1.01× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 40,200.0 | 40,460.0 | 1.01× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 24,600.0 | 24,740.0 | 1.01× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,300.0 | 19,400.0 | 1.01× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 872,497.7 | 876,262.0 | 1.00× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,020.0 | 26,100.0 | 1.00× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,200.0 | 25,260.0 | 1.00× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 11,937.5 | 11,962.5 | 1.00× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 40,217.5 | 40,267.0 | 1.00× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,100.0 | 35,100.0 | same speed |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 182,989.5 | 182,963.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 50.4 | 50.4 | 1.00× faster |
| Arguments: ravel multi index modes | 512 elements | 4,045.0 | 4,040.0 | 1.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,040.0 | 34,960.0 | 1.00× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 20,740.0 | 20,660.0 | 1.00× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 12,150.0 | 12,100.0 | 1.00× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 131,656.0 | 131,028.0 | 1.00× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,766.0 | 10,713.5 | 1.00× faster |
| ascontiguousarray | 3 elements | 91.5 | 91.0 | 1.01× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 43,780.0 | 43,540.0 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 43,740.0 | 43,500.0 | 1.01× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 79,370.0 | 78,924.0 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 41,160.0 | 40,920.0 | 1.01× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 130,464.0 | 129,638.0 | 1.01× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 79,180.0 | 78,660.0 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 72,400.0 | 71,920.0 | 1.01× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,140.0 | 35,900.0 | 1.01× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 77,826.0 | 77,278.0 | 1.01× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 706.5 | 701.5 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,183.3 | 12,093.2 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 50.2 | 49.8 | 1.01× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 131,580.0 | 130,300.0 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 26,260.0 | 26,000.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 10,556.0 | 10,450.0 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 35,700.0 | 35,340.0 | 1.01× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 724.0 | 716.5 | 1.01× faster |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 131,400.0 | 129,930.0 | 1.01× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 131,294.0 | 129,818.0 | 1.01× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 132,768.0 | 131,238.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 16,500.0 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 71,800.0 | 70,940.0 | 1.01× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 726.5 | 717.5 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 7,946.3 | 7,842.3 | 1.01× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 34,660.0 | 34,180.0 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 14,100.0 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,910.0 | 12,719.8 | 1.01× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,266,980.0 | 5,187,260.0 | 1.02× faster |
| arcsinh | 1,024 elements | 18,630.0 | 18,325.5 | 1.02× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,677.3 | 12,464.6 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 23,100.0 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 21,949.1 | 21,567.3 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 70,700.0 | 69,420.0 | 1.02× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 132,762.0 | 130,312.0 | 1.02× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 12,350.0 | 12,112.5 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 31,040.0 | 30,420.0 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,440.0 | 27,860.0 | 1.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,300.0 | 145,266.7 | 1.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 19,185.7 | 18,785.7 | 1.02× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 21,660.0 | 21,200.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,740.0 | 23,220.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,460.0 | 35,640.0 | 1.02× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 732.5 | 716.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 16,800.0 | 1.02× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 149,266.7 | 145,700.0 | 1.02× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,879.2 | 4,758.0 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 26,858.7 | 26,175.8 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,200.0 | 24,500.0 | 1.03× faster |
| power | 1,024 elements | 17,451.0 | 16,958.0 | 1.03× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,114.0 | 3,026.0 | 1.03× faster |
| tan | 1,024 elements | 6,044.3 | 5,873.4 | 1.03× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,744.5 | 12,383.3 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 23,900.0 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 12,717.7 | 12,345.3 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 70,200.0 | 68,120.0 | 1.03× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 700.5 | 679.5 | 1.03× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 700.0 | 679.0 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 10,899.3 | 10,570.0 | 1.03× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,027.3 | 8,754.5 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 23,440.0 | 22,720.0 | 1.03× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,020.0 | 20,360.0 | 1.03× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 641,020.0 | 619,980.0 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 12,984.0 | 12,534.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 19,400.0 | 1.04× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 710.5 | 684.0 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,812.0 | 19,070.7 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 82,020.0 | 78,940.0 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 15,254.0 | 14,677.5 | 1.04× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,069,040.0 | 10,649,760.0 | 1.04× faster |
| log2 | 1,024 elements | 9,062.5 | 8,719.0 | 1.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,212.1 | 3,088.7 | 1.04× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 135,766.0 | 130,430.0 | 1.04× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 32,217.2 | 30,936.5 | 1.04× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 9,992.0 | 9,590.0 | 1.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,607.8 | 4,419.9 | 1.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 50,633.4 | 48,566.7 | 1.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 49,733.3 | 47,700.0 | 1.04× faster |
| pow | 1,024 elements | 17,652.0 | 16,925.5 | 1.04× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,644.5 | 14,998.0 | 1.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 49,766.7 | 47,666.7 | 1.04× faster |
| arctan2 | 1,024 elements | 13,312.0 | 12,742.0 | 1.04× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,117.0 | 15,425.3 | 1.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 49,633.3 | 47,500.0 | 1.04× faster |
| log1p | 1,024 elements | 7,719.0 | 7,381.0 | 1.05× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 11,760.0 | 11,242.5 | 1.05× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,709.2 | 16,928.3 | 1.05× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,163.5 | 14,488.7 | 1.05× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,138.0 | 14,452.5 | 1.05× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,340.0 | 8,910.3 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,900.0 | 14,200.0 | 1.05× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 21,800.0 | 20,766.7 | 1.05× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 764.0 | 727.5 | 1.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,820.7 | 3,637.2 | 1.05× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 729.0 | 694.0 | 1.05× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 740.8 | 705.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,250.0 | 8,800.0 | 1.05× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,578.7 | 19,571.7 | 1.05× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 751.0 | 714.0 | 1.05× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 700.5 | 665.5 | 1.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,214.8 | 3,053.5 | 1.05× faster |
| exp | 1,024 elements | 5,630.3 | 5,347.0 | 1.05× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 755.0 | 717.0 | 1.05× faster |
| sinh | 1,024 elements | 8,742.0 | 8,299.8 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 15,000.0 | 1.05× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 737.5 | 700.0 | 1.05× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 20,626.6 | 19,575.8 | 1.05× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 21,533.3 | 20,433.3 | 1.05× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,653.1 | 4,415.2 | 1.05× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 42,725.4 | 40,534.3 | 1.05× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,000.0 | 18,971.4 | 1.05× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 760.0 | 720.0 | 1.06× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,382.6 | 14,551.7 | 1.06× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 11,652.6 | 11,022.5 | 1.06× faster |
| log10 | 1,024 elements | 6,159.7 | 5,825.5 | 1.06× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 83,377.0 | 78,844.5 | 1.06× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,639,840.0 | 5,332,100.0 | 1.06× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 62,433.3 | 58,966.7 | 1.06× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,540.0 | 25,060.0 | 1.06× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,434.7 | 11,720.3 | 1.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 153,333.3 | 144,500.0 | 1.06× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 13,830.0 | 13,032.0 | 1.06× faster |
| Contour: minimum identical | 10,000 elements | 2,945.0 | 2,775.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,100.0 | 17,050.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 99.1 | 93.3 | 1.06× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 12,926.0 | 12,168.0 | 1.06× faster |
| Contour: minimum identical | 16,384 elements | 4,775.0 | 4,491.7 | 1.06× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 738.0 | 694.0 | 1.06× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,531.3 | 11,783.8 | 1.06× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 83,115.0 | 78,143.0 | 1.06× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 12,942.0 | 12,162.0 | 1.06× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,379.2 | 9,737.8 | 1.07× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,147.0 | 14,195.5 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,061.0 | 10,358.0 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,300.0 | 16,200.0 | 1.07× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,227.0 | 13,321.0 | 1.07× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,772.0 | 4,468.0 | 1.07× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,604.0 | 9,928.0 | 1.07× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 65,533.3 | 61,333.3 | 1.07× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,933.3 | 59,833.3 | 1.07× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,927.3 | 8,354.5 | 1.07× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 80,600.0 | 75,220.0 | 1.07× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,636.3 | 11,773.6 | 1.07× faster |
| arccos | 1,024 elements | 6,400.6 | 5,958.7 | 1.07× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,082.0 | 9,380.0 | 1.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 19,942.9 | 18,542.9 | 1.08× faster |
| arcsin | 1,024 elements | 6,845.5 | 6,362.0 | 1.08× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 30,520.0 | 28,360.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,500.0 | 59,000.0 | 1.08× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,993.0 | 9,280.5 | 1.08× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,040.0 | 9,324.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,114.3 | 18,657.1 | 1.08× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,560,340.0 | 10,718,460.0 | 1.08× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,929.0 | 3,641.5 | 1.08× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 73,633.3 | 68,233.3 | 1.08× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 1,010.0 | 1.08× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,154.0 | 9,408.0 | 1.08× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 13,836.0 | 12,812.0 | 1.08× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,332.0 | 12,344.0 | 1.08× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 793.5 | 734.5 | 1.08× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 736.0 | 681.0 | 1.08× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,066.0 | 12,088.0 | 1.08× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,146.0 | 12,156.0 | 1.08× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 10,032.0 | 9,274.0 | 1.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 15,800.0 | 1.08× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 9,400.0 | 8,681.8 | 1.08× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 6,012.5 | 5,550.0 | 1.08× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,550.0 | 12,506.0 | 1.08× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 12,990.0 | 11,982.0 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 21,047.7 | 19,390.2 | 1.09× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 749.0 | 690.0 | 1.09× faster |
| expm1 | 1,024 elements | 6,441.5 | 5,931.7 | 1.09× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,384.0 | 9,558.0 | 1.09× faster |
| log | 1,024 elements | 5,868.0 | 5,400.5 | 1.09× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,991.5 | 3,669.5 | 1.09× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 747.0 | 686.5 | 1.09× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,208.0 | 7,540.0 | 1.09× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,170.0 | 2,910.0 | 1.09× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 60,866.7 | 55,866.7 | 1.09× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 805.5 | 739.0 | 1.09× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 64,400.0 | 59,033.3 | 1.09× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 10,068.0 | 9,218.0 | 1.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,600.0 | 16,100.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 41,720.0 | 38,160.0 | 1.09× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 66,300.0 | 60,600.0 | 1.09× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,614.0 | 9,698.0 | 1.09× faster |
| ravel multi index | 3 elements | 1,112.0 | 1,015.3 | 1.10× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 63,800.0 | 58,233.3 | 1.10× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,333.3 | 59,600.0 | 1.10× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,252.0 | 9,342.0 | 1.10× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,940.0 | 25,440.0 | 1.10× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 780.0 | 710.0 | 1.10× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 816.5 | 743.0 | 1.10× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,866.7 | 60,833.3 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,242.2 | 5,673.4 | 1.10× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 64,733.3 | 58,833.3 | 1.10× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,672.0 | 12,398.0 | 1.10× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,412.0 | 1,280.0 | 1.10× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 2,900.0 | 1.10× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 63,266.7 | 57,266.7 | 1.10× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,771.3 | 9,749.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,900.0 | 1.11× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,736.0 | 6,092.0 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 21,621.9 | 19,553.9 | 1.11× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 76,266.7 | 68,866.7 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 249.1 | 224.9 | 1.11× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 11,629.2 | 10,497.0 | 1.11× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 746.5 | 673.5 | 1.11× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,333.3 | 41,800.0 | 1.11× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,466.0 | 12,148.0 | 1.11× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 9,827.3 | 8,863.6 | 1.11× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,546.0 | 9,510.0 | 1.11× faster |
| cos | 1,024 elements | 4,209.3 | 3,795.5 | 1.11× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 10,400.0 | 9,376.0 | 1.11× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 14,064.0 | 12,662.0 | 1.11× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,873.8 | 10,688.5 | 1.11× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 7,928.0 | 7,130.7 | 1.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,333.3 | 41,666.7 | 1.11× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 11,797.0 | 10,606.5 | 1.11× faster |
| Array method: tolist | 3 elements | 123.5 | 111.0 | 1.11× faster |
| hypot | 1,024 elements | 5,262.8 | 4,728.8 | 1.11× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 13,538.0 | 12,160.0 | 1.11× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 731.0 | 656.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,400.0 | 41,633.3 | 1.11× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,055.2 | 946.5 | 1.11× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 13,540.0 | 12,142.0 | 1.12× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 47,933.3 | 42,966.7 | 1.12× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 743.0 | 666.0 | 1.12× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 14,062.5 | 12,600.0 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,240.6 | 5,589.5 | 1.12× faster |
| Array method: transpose | 3 elements | 239.5 | 214.5 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 20,652.3 | 18,490.2 | 1.12× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,567.7 | 9,449.0 | 1.12× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 826.0 | 738.5 | 1.12× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 47,200.0 | 42,200.0 | 1.12× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 730.5 | 653.0 | 1.12× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,161.8 | 9,081.1 | 1.12× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 13,688.0 | 12,232.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 128.7 | 115.0 | 1.12× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 32,766.7 | 29,266.7 | 1.12× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 13,704.0 | 12,234.0 | 1.12× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 65,233.3 | 58,200.0 | 1.12× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,246.0 | 2,896.0 | 1.12× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,716.0 | 8,667.3 | 1.12× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 66,166.7 | 59,000.0 | 1.12× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,244.0 | 2,892.0 | 1.12× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 33,666.7 | 30,000.0 | 1.12× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 761.0 | 678.0 | 1.12× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,832.0 | 12,312.0 | 1.12× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 263.0 | 234.0 | 1.12× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 65,466.7 | 58,233.3 | 1.12× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,810.0 | 12,284.0 | 1.12× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 48,166.7 | 42,833.3 | 1.12× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 68,200.0 | 60,600.0 | 1.13× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,696.0 | 9,504.0 | 1.13× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,666.7 | 28,133.3 | 1.13× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 10,462.0 | 9,294.0 | 1.13× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 10,586.0 | 9,404.0 | 1.13× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,548.0 | 9,370.0 | 1.13× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 48,366.7 | 42,933.3 | 1.13× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,133.3 | 28,500.0 | 1.13× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 75,133.3 | 66,633.3 | 1.13× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 173,233.3 | 153,633.3 | 1.13× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 47,833.3 | 42,400.0 | 1.13× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,918.3 | 10,555.8 | 1.13× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,804.5 | 9,569.0 | 1.13× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 13,810.0 | 12,224.0 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 47,766.7 | 42,266.7 | 1.13× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 15,974.0 | 14,108.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,038.8 | 65,369.0 | 1.13× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 13,862.5 | 12,237.5 | 1.13× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 29,853.8 | 26,352.1 | 1.13× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,320.0 | 9,108.0 | 1.13× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 16,074.0 | 14,168.0 | 1.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,614.3 | 6,709.5 | 1.13× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,764.0 | 9,484.0 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 21,580.1 | 18,999.2 | 1.14× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,742.0 | 9,456.0 | 1.14× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 67,233.3 | 59,133.3 | 1.14× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,020.0 | 9,686.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 80,749.0 | 70,964.3 | 1.14× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,738.0 | 5,916.7 | 1.14× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 73,900.0 | 64,833.3 | 1.14× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 20,862.5 | 18,288.7 | 1.14× faster |
| sin out **Below 2.0×** | 512 elements | 3,110.0 | 2,725.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 39,440.0 | 34,500.0 | 1.14× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,079.3 | 19,299.4 | 1.14× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 150,205.5 | 131,195.5 | 1.14× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,514.3 | 6,561.9 | 1.15× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,600.0 | 28,466.7 | 1.15× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,478.0 | 9,146.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,371.4 | 6,433.3 | 1.15× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 14,088.0 | 12,292.0 | 1.15× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,988.0 | 9,584.0 | 1.15× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 25,402.5 | 22,151.0 | 1.15× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,812.0 | 9,426.0 | 1.15× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 358,819.8 | 312,427.8 | 1.15× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,234.8 | 20,220.2 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,000.0 | 1.15× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 571.0 | 496.5 | 1.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,933.3 | 27,766.7 | 1.15× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 14,212.5 | 12,350.0 | 1.15× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 11,874.0 | 10,312.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,270.8 | 56,622.0 | 1.15× faster |
| Contour: read-only buffer | 100 × 2, float64 | 579.0 | 501.5 | 1.15× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,148.3 | 4,452.2 | 1.16× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 14,080.0 | 12,160.0 | 1.16× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 14,262.5 | 12,300.0 | 1.16× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,066.0 | 9,530.0 | 1.16× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,800.0 | 6,714.3 | 1.16× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 541.5 | 466.0 | 1.16× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 14,192.0 | 12,210.0 | 1.16× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 7,357.8 | 6,326.5 | 1.16× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,240.0 | 9,652.0 | 1.16× faster |
| sin | 1,024 elements | 4,133.9 | 3,537.8 | 1.17× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 7,407.3 | 6,339.0 | 1.17× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 14,192.0 | 12,142.0 | 1.17× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 21,153.0 | 18,090.7 | 1.17× faster |
| Array method: tolist | 1,024 elements | 13,702.0 | 11,714.0 | 1.17× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,180.0 | 9,556.0 | 1.17× faster |
| Contour: read-only buffer | 36 × 2, float64 | 580.0 | 495.0 | 1.17× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 14,256.0 | 12,162.0 | 1.17× faster |
| count nonzero | 16,384 values, packed bool | 1,089.8 | 928.5 | 1.17× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,127.0 | 69,078.0 | 1.17× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 7,469.0 | 6,359.5 | 1.17× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 822.0 | 699.0 | 1.18× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 76,833.3 | 65,300.0 | 1.18× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,016.0 | 5,951.3 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 133.0 | 112.7 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,700.0 | 8,200.0 | 1.18× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 845.5 | 714.5 | 1.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 7,542.8 | 6,370.7 | 1.18× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 66,233.3 | 55,933.3 | 1.18× faster |
| Contour: read-only buffer | 12 × 2, float64 | 567.0 | 478.0 | 1.19× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,687.0 | 1,421.8 | 1.19× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 92,600.0 | 77,833.3 | 1.19× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 564,714.2 | 473,789.0 | 1.19× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 564,457.0 | 473,156.0 | 1.19× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,100.0 | 68,733.3 | 1.19× faster |
| Array method: totuples | 1,024 × 3 float64 | 72,398.0 | 60,564.5 | 1.20× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 859.5 | 719.0 | 1.20× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,760.7 | 20,669.5 | 1.20× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 839.5 | 700.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,252.8 | 45,234.2 | 1.20× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 21,409.1 | 17,845.5 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 329.3 | 273.6 | 1.20× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,300.0 | 9,366.7 | 1.21× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,094.3 | 5,876.2 | 1.21× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 54,233.3 | 44,866.7 | 1.21× faster |
| arctan | 1,024 elements | 6,102.0 | 5,028.8 | 1.21× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,459.8 | 2,848.8 | 1.21× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,015,380.0 | 4,129,100.0 | 1.21× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 68,166.7 | 55,933.3 | 1.22× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 25,088.0 | 20,581.0 | 1.22× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,550.0 | 9,462.0 | 1.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,186,600.0 | 8,328,860.0 | 1.22× faster |
| Arguments: tobytes order | 8 × 3, float64 | 378.5 | 308.7 | 1.23× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 13,014.5 | 10,610.5 | 1.23× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 21,754.5 | 17,718.2 | 1.23× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,618.2 | 8,618.2 | 1.23× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 42,810.9 | 34,728.2 | 1.23× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,818.2 | 8,772.7 | 1.23× faster |
| Arguments: bincount minlength | 512 elements | 1,135.0 | 920.0 | 1.23× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 11,166.7 | 9,033.3 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,570.5 | 10,968.0 | 1.24× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 28,600.0 | 23,100.0 | 1.24× faster |
| logical and | 1,024 elements | 1,536.2 | 1,239.6 | 1.24× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,300.0 | 29,200.0 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 90,466.7 | 72,766.7 | 1.24× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 54,700.0 | 43,966.7 | 1.24× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 107,000.0 | 85,900.0 | 1.25× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 106,966.7 | 85,800.0 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,465.6 | 2,779.7 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 184.2 | 147.7 | 1.25× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,337.5 | 9,889.0 | 1.25× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 36,000.0 | 28,800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| squared length | 16,384 values, stepped bool | 7,501.5 | 5,996.0 | 1.25× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 19,800.0 | 15,800.0 | 1.25× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,802.0 | 16,577.8 | 1.25× faster |
| Array method: reshape | 1,024 elements | 206.4 | 164.4 | 1.26× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,598.4 | 4,453.9 | 1.26× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 10,800.0 | 8,572.7 | 1.26× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 10,800.0 | 8,563.6 | 1.26× faster |
| Array method: transpose | 1,024 elements | 242.3 | 192.0 | 1.26× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 183,100.0 | 144,333.3 | 1.27× faster |
| Arguments: array copy | 512 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,702.8 | 1,339.8 | 1.27× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,909.1 | 18,018.2 | 1.27× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 20,433.3 | 16,066.7 | 1.27× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,637.5 | 13,862.5 | 1.27× faster |
| logical or | 1,024 elements | 1,554.6 | 1,217.6 | 1.28× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,927.3 | 17,945.5 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,710.2 | 2,117.1 | 1.28× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 87,166.7 | 67,966.7 | 1.28× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 70,533.3 | 54,933.3 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 55,866.7 | 43,433.3 | 1.29× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 26,162.5 | 20,332.5 | 1.29× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 35,366.7 | 27,466.7 | 1.29× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,678.0 | 2,848.0 | 1.29× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 43,149.1 | 33,392.2 | 1.29× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 36,100.0 | 27,933.3 | 1.29× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,835.5 | 16,885.3 | 1.29× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,033.3 | 115,166.7 | 1.29× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 56,066.7 | 43,266.7 | 1.30× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,322.0 | 9,505.0 | 1.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,260.0 | 970.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 37,200.0 | 28,633.3 | 1.30× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 168,966.7 | 130,033.3 | 1.30× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 31,500.0 | 24,233.3 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 15,737.5 | 12,087.5 | 1.30× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 36,433.3 | 27,966.7 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 143.0 | 109.7 | 1.30× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 84,800.0 | 65,066.7 | 1.30× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 852.5 | 654.0 | 1.30× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,033.3 | 56,633.3 | 1.31× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,837.5 | 1,403.5 | 1.31× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,836.5 | 1,400.2 | 1.31× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 15,925.0 | 12,112.5 | 1.31× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,583.3 | 4,241.7 | 1.32× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,500.3 | 1,139.0 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 98,266.7 | 74,566.7 | 1.32× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 866.5 | 657.0 | 1.32× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,852.0 | 1,404.0 | 1.32× faster |
| integer maximum | 1,024 elements, int64 | 800.4 | 606.7 | 1.32× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,246.0 | 2,454.5 | 1.32× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 26,985.0 | 20,395.0 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 145,600.0 | 110,033.3 | 1.32× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,588.5 | 7,243.3 | 1.32× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,834.0 | 2,894.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 177.8 | 134.0 | 1.33× faster |
| squared length | 16,384 values, packed bool | 846.7 | 638.0 | 1.33× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 100,200.0 | 75,466.7 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 149,033.3 | 112,233.3 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,281.3 | 2,467.6 | 1.33× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,533.0 | 4,910.2 | 1.33× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,650.7 | 7,245.5 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,700.0 | 116,000.0 | 1.33× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 16,437.5 | 12,325.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,546.5 | 10,150.3 | 1.33× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 872.0 | 653.0 | 1.34× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,854.5 | 1,388.5 | 1.34× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 19,187.5 | 14,362.5 | 1.34× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,857.0 | 1,389.7 | 1.34× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 190,640.0 | 142,580.0 | 1.34× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 18,875.0 | 14,100.0 | 1.34× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,300.0 | 55,466.7 | 1.34× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 19,036.5 | 14,209.0 | 1.34× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,466.7 | 37,633.3 | 1.34× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,587.5 | 8,637.5 | 1.34× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,722.0 | 1,280.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,566.7 | 110,300.0 | 1.35× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,930.5 | 1,432.7 | 1.35× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 19,137.5 | 14,200.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,800.0 | 110,300.0 | 1.35× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 11,925.0 | 8,837.5 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 148,000.0 | 109,666.7 | 1.35× faster |
| Contour: minimum identical | 4,096 elements | 1,616.7 | 1,197.9 | 1.35× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,727.3 | 17,554.5 | 1.35× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 51,700.0 | 38,233.3 | 1.35× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 262.0 | 193.7 | 1.35× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 5,820.8 | 4,304.2 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 148,400.0 | 109,700.0 | 1.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 12,750.0 | 9,425.0 | 1.35× faster |
| searchsorted | 1,024 elements | 15,290.0 | 11,293.0 | 1.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 13,100.0 | 9,675.0 | 1.35× faster |
| Arguments: empty dtype | 8 × 3, int64 | 262.0 | 193.5 | 1.35× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,790.0 | 1,322.0 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 91,266.7 | 67,366.7 | 1.35× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 5,791.7 | 4,275.0 | 1.35× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 888.5 | 655.5 | 1.36× faster |
| isclose | 128 × 128, strided float64, broadcast column | 70,782.2 | 52,210.5 | 1.36× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 16,812.5 | 12,400.0 | 1.36× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,762.5 | 4,250.0 | 1.36× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 139,093.5 | 102,543.5 | 1.36× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,462.5 | 8,450.0 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 154,700.0 | 113,566.7 | 1.36× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 647,634.8 | 475,037.5 | 1.36× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 149,366.7 | 109,400.0 | 1.37× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,533.3 | 14,300.0 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 50,266.7 | 36,766.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 149,000.0 | 108,966.7 | 1.37× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 12,312.5 | 8,987.5 | 1.37× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 164,500.0 | 120,000.0 | 1.37× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 647,479.8 | 472,133.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 148,400.0 | 108,200.0 | 1.37× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,533.3 | 36,833.3 | 1.37× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 24,218.2 | 17,645.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 147,266.7 | 107,266.7 | 1.37× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 460.0 | 335.0 | 1.37× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 833.0 | 605.5 | 1.38× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,562.5 | 10,575.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,375.8 | 2,446.1 | 1.38× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,950.0 | 10,825.0 | 1.38× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 34,200.0 | 24,733.3 | 1.38× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 15,200.0 | 10,985.7 | 1.38× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 51,966.7 | 37,533.3 | 1.38× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,218.2 | 6,654.5 | 1.39× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 74,400.0 | 53,700.0 | 1.39× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 14,885.7 | 10,742.9 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,766.7 | 36,633.3 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 51,233.3 | 36,966.7 | 1.39× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 72,533.3 | 52,333.3 | 1.39× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,566.7 | 14,100.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 49,733.3 | 35,833.3 | 1.39× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 12,637.5 | 9,100.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 49,866.7 | 35,900.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 50,333.3 | 36,233.3 | 1.39× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 153,000.0 | 109,933.3 | 1.39× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 150,633.3 | 108,200.0 | 1.39× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 18,963.4 | 13,617.6 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 151,166.7 | 108,533.3 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,433.3 | 36,200.0 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 151,100.0 | 108,366.7 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 149,300.0 | 107,033.3 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,600.0 | 36,266.7 | 1.40× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 16,237.5 | 11,637.5 | 1.40× faster |
| allclose | 128 × 128, strided float64, broadcast column | 73,727.8 | 52,837.5 | 1.40× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 888.5 | 636.0 | 1.40× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 844.0 | 604.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 16,675.0 | 11,900.0 | 1.40× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 73,264.0 | 52,279.0 | 1.40× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 15,512.5 | 11,062.5 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 52,233.3 | 37,200.0 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,466.7 | 35,866.7 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 20,028.6 | 14,214.3 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 51,633.3 | 36,633.3 | 1.41× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 16,125.0 | 11,425.0 | 1.41× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 82,466.7 | 58,400.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 19,971.4 | 14,128.6 | 1.41× faster |
| Array method: reshape | 3 elements | 206.9 | 146.3 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 788.1 | 557.2 | 1.41× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 14,673.7 | 10,374.7 | 1.41× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 870.5 | 615.0 | 1.42× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 16,175.0 | 11,425.0 | 1.42× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,627.3 | 6,800.0 | 1.42× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 19,928.6 | 14,071.4 | 1.42× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 12,400.0 | 8,750.0 | 1.42× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,663.6 | 6,790.9 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 52,366.7 | 36,766.7 | 1.42× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 9,827.3 | 6,890.9 | 1.43× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 9,427.3 | 6,609.1 | 1.43× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 856.5 | 600.0 | 1.43× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 13,012.5 | 9,112.5 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 53,000.0 | 37,100.0 | 1.43× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,737.3 | 1,215.5 | 1.43× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,476.0 | 2,432.0 | 1.43× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,713.5 | 8,175.5 | 1.43× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 13,137.5 | 9,162.5 | 1.43× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,825.0 | 10,987.5 | 1.44× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,738.0 | 8,149.0 | 1.44× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,736.4 | 6,754.5 | 1.44× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 9,927.3 | 6,881.8 | 1.44× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 12,290.9 | 8,518.2 | 1.44× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 963.5 | 667.5 | 1.44× faster |
| Contour: minimum identical | 2,048 elements | 1,043.3 | 722.7 | 1.44× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,862.5 | 10,987.5 | 1.44× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,196.6 | 2,211.8 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,107.3 | 1,458.0 | 1.45× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,100.0 | 7,666.7 | 1.45× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 961.5 | 664.0 | 1.45× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 12,363.6 | 8,536.4 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 105,833.3 | 73,066.7 | 1.45× faster |
| integer absolute | 1,024 elements, int64 | 1,022.7 | 705.8 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 53,333.3 | 36,800.0 | 1.45× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 12,618.2 | 8,700.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 105,500.0 | 72,733.3 | 1.45× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,202.5 | 2,205.5 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 103,100.0 | 70,966.7 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,181.8 | 6,318.2 | 1.45× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 974.0 | 669.5 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 106,166.7 | 72,966.7 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 105,500.0 | 72,433.3 | 1.46× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 104,533.3 | 71,733.3 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,127.7 | 1,459.0 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 105,100.0 | 72,066.7 | 1.46× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,191.0 | 2,871.9 | 1.46× faster |
| integer abs | 1,024 elements, int64 | 1,022.3 | 700.5 | 1.46× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 839.5 | 574.8 | 1.46× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 20,514.3 | 14,042.9 | 1.46× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,245.5 | 6,327.3 | 1.46× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,438,640.0 | 6,458,280.0 | 1.46× faster |
| float64 | scalar 1,024 | 132.5 | 90.5 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,561.7 | 3,111.7 | 1.47× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 9,654.6 | 6,572.7 | 1.47× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 12,607.5 | 8,578.0 | 1.47× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,983.3 | 4,066.7 | 1.47× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 11,100.0 | 7,533.3 | 1.47× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 17,112.5 | 11,612.5 | 1.47× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,850.0 | 3,966.7 | 1.47× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 972.5 | 659.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,757.1 | 14,057.1 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,457.1 | 5,042.9 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 21,042.9 | 14,228.6 | 1.48× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,709.0 | 7,227.7 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 105,833.3 | 71,366.7 | 1.48× faster |
| float64 | scalar 3 | 132.7 | 89.5 | 1.48× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 12,190.9 | 8,218.2 | 1.48× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 17,175.0 | 11,575.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 21,371.4 | 14,400.0 | 1.48× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 982.0 | 661.5 | 1.48× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,597,020.0 | 3,093,860.0 | 1.49× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,946.0 | 9,383.5 | 1.49× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,390.9 | 6,318.2 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 21,042.9 | 14,157.1 | 1.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,528.6 | 5,061.9 | 1.49× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 6,375.0 | 4,283.3 | 1.49× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,300.0 | 13,633.3 | 1.49× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 6,254.2 | 4,200.0 | 1.49× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 556.8 | 373.2 | 1.49× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,355.5 | 2,919.9 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,914.3 | 14,014.3 | 1.49× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,300.0 | 13,600.0 | 1.49× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,521.5 | 10,391.5 | 1.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,209.4 | 2,145.7 | 1.50× faster |
| in-place power | 1,024 elements | 1,200.0 | 800.0 | 1.50× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 9,663.6 | 6,436.4 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,213.3 | 2,139.8 | 1.50× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,908.0 | 9,255.0 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,847.6 | 3,890.5 | 1.50× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 987.0 | 655.5 | 1.51× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 17,175.0 | 11,400.0 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 21,628.6 | 14,342.9 | 1.51× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 585.7 | 388.3 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,542.9 | 13,614.3 | 1.51× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 10,898.5 | 7,214.8 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 5,733.3 | 3,795.2 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 21,342.9 | 14,114.3 | 1.51× faster |
| iterable | 1,024 elements | 133.2 | 88.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 16,109.1 | 10,636.4 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 21,128.6 | 13,942.9 | 1.52× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 22,771.4 | 15,000.0 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,754.5 | 10,372.7 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 20,514.3 | 13,500.0 | 1.52× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 9,836.4 | 6,472.7 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,394.1 | 3,542.2 | 1.52× faster |
| Array method: prod | 1,024 elements | 1,814.7 | 1,191.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,401.6 | 3,543.0 | 1.52× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 18,602.8 | 12,150.5 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,890.9 | 10,372.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 5,847.6 | 3,814.3 | 1.53× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 5,585.7 | 3,642.9 | 1.53× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 603.0 | 393.0 | 1.53× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 3,040.0 | 1,980.0 | 1.54× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 16,581.8 | 10,781.8 | 1.54× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,000.0 | 6,500.0 | 1.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,079.7 | 700.6 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 22,785.7 | 14,785.7 | 1.54× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,596.1 | 2,981.2 | 1.54× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 866.3 | 561.5 | 1.54× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,590.9 | 2,327.3 | 1.54× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 6,219.0 | 4,019.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 20,714.3 | 13,371.4 | 1.55× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,821.9 | 2,465.6 | 1.55× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 6,712.5 | 4,325.0 | 1.55× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,033.3 | 7,100.0 | 1.55× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 18,859.0 | 12,121.6 | 1.56× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,594.2 | 1,024.5 | 1.56× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 6,608.3 | 4,245.8 | 1.56× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 863.3 | 554.5 | 1.56× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 18,221.9 | 11,686.0 | 1.56× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 18,208.7 | 11,673.7 | 1.56× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,661.3 | 2,981.6 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 3,900.0 | 1.56× faster |
| sqrt | 1,024 elements | 1,190.8 | 761.2 | 1.56× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 573.0 | 366.0 | 1.57× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 6,333.3 | 4,042.9 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 991.0 | 632.5 | 1.57× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 853.5 | 544.5 | 1.57× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,005.0 | 641.0 | 1.57× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 18,151.1 | 11,553.7 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,700.0 | 6,150.0 | 1.58× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 748,055.5 | 473,752.8 | 1.58× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,150.0 | 1,360.0 | 1.58× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 6,328.6 | 4,000.0 | 1.58× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 6,319.0 | 3,990.5 | 1.58× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,387.5 | 875.5 | 1.58× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 847.7 | 533.0 | 1.59× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 11,763.6 | 7,390.9 | 1.59× faster |
| iterable | 3 elements | 134.5 | 84.5 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,385.7 | 12,800.0 | 1.59× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 559.5 | 351.0 | 1.59× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,166.7 | 7,000.0 | 1.60× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 1,308.5 | 819.0 | 1.60× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,958.7 | 1,225.7 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| where(condition): 1d | 8 elements | 400.0 | 250.0 | 1.60× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 21,924.5 | 13,700.0 | 1.60× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,281.8 | 8,290.9 | 1.60× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 117,695.0 | 73,454.0 | 1.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,736.4 | 9,190.9 | 1.60× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 11,518.2 | 7,181.8 | 1.60× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 8,114.3 | 5,057.1 | 1.60× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,190.9 | 8,218.2 | 1.61× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 15,009.1 | 9,345.5 | 1.61× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 755,227.0 | 470,231.8 | 1.61× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 18,675.5 | 11,624.6 | 1.61× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 11,527.3 | 7,172.7 | 1.61× faster |
| Arguments: ravel multi index modes | 8 elements | 1,117.7 | 695.5 | 1.61× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,300.0 | 1.61× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 216,380.0 | 134,400.0 | 1.61× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,645.5 | 9,090.9 | 1.61× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 11,718.2 | 7,272.7 | 1.61× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 678.5 | 421.0 | 1.61× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 500.0 | 310.0 | 1.61× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 11,636.4 | 7,209.1 | 1.61× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 609.0 | 377.2 | 1.61× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 12,463.6 | 7,718.2 | 1.61× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,962.5 | 8,025.0 | 1.62× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 13,789.5 | 8,530.0 | 1.62× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 10,133.3 | 6,266.7 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,400.0 | 1.63× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 685.0 | 421.5 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 37,000.0 | 22,766.7 | 1.63× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 848.0 | 521.5 | 1.63× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 809.0 | 497.5 | 1.63× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 846.5 | 520.5 | 1.63× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,490.9 | 2,145.5 | 1.63× faster |
| Contour: isfinite all | 16,384 elements | 4,691.7 | 2,883.3 | 1.63× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 15,381.8 | 9,445.5 | 1.63× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 879.0 | 539.7 | 1.63× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 21,050.0 | 12,916.7 | 1.63× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 866.5 | 531.0 | 1.63× faster |
| Arguments: interp boundaries | 512 elements | 3,640.0 | 2,230.0 | 1.63× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,545.5 | 7,072.7 | 1.63× faster |
| sqrt out **Below 2.0×** | 512 elements | 800.0 | 490.0 | 1.63× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,155.5 | 8,057.5 | 1.63× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 848.5 | 519.5 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 37,800.0 | 23,133.3 | 1.63× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 120,822.7 | 73,913.0 | 1.63× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 14,218.2 | 8,690.9 | 1.64× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 14,090.9 | 8,609.1 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,833.3 | 4,785.7 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 8,181.0 | 4,995.2 | 1.64× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 19,088.2 | 11,654.0 | 1.64× faster |
| count nonzero | 1,024 elements | 1,066.7 | 651.3 | 1.64× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 531.7 | 324.3 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 37,066.7 | 22,600.0 | 1.64× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 624.2 | 380.0 | 1.64× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 799.0 | 486.0 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 37,000.0 | 22,500.0 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 8,123.8 | 4,933.3 | 1.65× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,290.9 | 6,845.5 | 1.65× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 829.0 | 502.0 | 1.65× faster |
| Array method: ravel | 3 elements | 143.3 | 86.8 | 1.65× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,220.0 | 8,002.0 | 1.65× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 889.0 | 537.5 | 1.65× faster |
| Array method: ravel | 1,024 elements | 143.2 | 86.5 | 1.66× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,681.5 | 1,618.0 | 1.66× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,076.0 | 649.0 | 1.66× faster |
| integer pow | 3 elements, int64 | 398.7 | 240.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 37,366.7 | 22,533.3 | 1.66× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,775.0 | 7,700.0 | 1.66× faster |
| fmin.different | 1,024 elements | 899.3 | 542.0 | 1.66× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 716.0 | 431.5 | 1.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 38,900.0 | 23,433.3 | 1.66× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 37,133.3 | 22,366.7 | 1.66× faster |
| take | 1,024 elements | 4,332.2 | 2,609.3 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,971.4 | 4,800.0 | 1.66× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,966.7 | 6,000.0 | 1.66× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 7,700.0 | 4,633.3 | 1.66× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 339.5 | 204.2 | 1.66× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 848.0 | 510.0 | 1.66× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,033.3 | 6,033.3 | 1.66× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 869.5 | 522.7 | 1.66× faster |
| logical xor | 1,024 elements | 2,080.5 | 1,249.7 | 1.66× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,136.5 | 682.5 | 1.67× faster |
| in-place power | 3 elements | 500.0 | 300.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| vecdot | 1,024 elements | 941.5 | 564.5 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 8,419.0 | 5,047.6 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 8,509.5 | 5,100.0 | 1.67× faster |
| squared length | 128 values, stepped bool | 347.5 | 208.3 | 1.67× faster |
| not equal | 1,024 elements | 723.5 | 433.4 | 1.67× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 498.0 | 298.2 | 1.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 77,866.7 | 46,633.3 | 1.67× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,433.3 | 12,233.3 | 1.67× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 149,130.0 | 89,276.0 | 1.67× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 702.5 | 420.5 | 1.67× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 38,500.0 | 23,033.3 | 1.67× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 8,152.4 | 4,876.2 | 1.67× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,110.5 | 664.0 | 1.67× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,966.7 | 11,933.3 | 1.67× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,832.8 | 2,887.9 | 1.67× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 12,036.4 | 7,190.9 | 1.67× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 630.0 | 376.0 | 1.68× faster |
| logical not | 1,024 elements | 1,176.0 | 700.8 | 1.68× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 76,666.7 | 45,666.7 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 8,300.0 | 4,942.9 | 1.68× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,916.7 | 4,116.7 | 1.68× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,041.4 | 2,999.2 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 8,390.5 | 4,990.5 | 1.68× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,579.7 | 2,128.9 | 1.68× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 78,366.7 | 46,600.0 | 1.68× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 78,266.7 | 46,533.3 | 1.68× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,090.9 | 7,781.8 | 1.68× faster |
| Contour: bound column add | 1,000 × 2, float64 | 896.0 | 532.5 | 1.68× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,733.3 | 4,000.0 | 1.68× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 12,063.6 | 7,163.6 | 1.68× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 149,432.0 | 88,674.0 | 1.69× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,233.3 | 48,200.0 | 1.69× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 674.5 | 400.0 | 1.69× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,993.0 | 9,476.3 | 1.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 27,575.0 | 16,337.5 | 1.69× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,136.4 | 7,781.8 | 1.69× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,462.9 | 865.6 | 1.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 26,862.5 | 15,887.5 | 1.69× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 12,182.0 | 7,202.5 | 1.69× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,021.1 | 2,967.6 | 1.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 26,975.0 | 15,937.5 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 8,171.4 | 4,823.8 | 1.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 36,200.0 | 21,366.7 | 1.69× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 86,400.0 | 50,966.7 | 1.70× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 9,475.0 | 5,587.5 | 1.70× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,580.8 | 3,880.6 | 1.70× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 150,164.0 | 88,498.0 | 1.70× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 715.0 | 421.0 | 1.70× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,504.7 | 885.9 | 1.70× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 9,300.0 | 5,475.0 | 1.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 26,950.0 | 15,862.5 | 1.70× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,109.1 | 7,127.3 | 1.70× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,000.0 | 1.70× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 152,304.0 | 89,540.0 | 1.70× faster |
| equal | 1,024 elements | 731.6 | 429.9 | 1.70× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,429.7 | 840.0 | 1.70× faster |
| arange: bool | 2 elements | 291.5 | 171.3 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 8,361.9 | 4,909.5 | 1.70× faster |
| fmin | 1,024 elements | 986.7 | 579.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,550.0 | 5,600.0 | 1.71× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 756.5 | 443.5 | 1.71× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,381.5 | 5,494.5 | 1.71× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,141.0 | 7,106.8 | 1.71× faster |
| less equal | 1,024 elements | 720.5 | 421.6 | 1.71× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 827.5 | 484.0 | 1.71× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 150,840.0 | 88,174.0 | 1.71× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,197.3 | 2,452.7 | 1.71× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 739.5 | 432.0 | 1.71× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 149,654.0 | 87,342.0 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 360.0 | 210.0 | 1.71× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 852.0 | 497.0 | 1.71× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 685.0 | 399.5 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 37,166.7 | 21,666.7 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 8,433.3 | 4,914.3 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,225.8 | 1,879.7 | 1.72× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 777.5 | 453.0 | 1.72× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 722.0 | 420.5 | 1.72× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,258.3 | 4,808.3 | 1.72× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 676.0 | 393.5 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 35,233.3 | 20,500.0 | 1.72× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 85,100.0 | 49,466.7 | 1.72× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 741.5 | 431.0 | 1.72× faster |
| greater equal | 1,024 elements | 729.3 | 423.9 | 1.72× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 474.2 | 275.5 | 1.72× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,883.3 | 3,416.7 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 37,366.7 | 21,700.0 | 1.72× faster |
| arange: integer step float dtype | 576 elements | 672.5 | 390.5 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 37,066.7 | 21,500.0 | 1.72× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 37,000.0 | 21,433.3 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 8,566.7 | 4,961.9 | 1.73× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 10,995.2 | 6,366.7 | 1.73× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,129.5 | 654.0 | 1.73× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 380,592.0 | 220,290.5 | 1.73× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,225.0 | 709.0 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,365.0 | 790.0 | 1.73× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 771.0 | 446.0 | 1.73× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 148,308.0 | 85,758.0 | 1.73× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,475.0 | 4,900.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 8,409.5 | 4,861.9 | 1.73× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 383,097.5 | 221,426.5 | 1.73× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 410.0 | 1.73× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 37,700.0 | 21,766.7 | 1.73× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,000.0 | 6,927.3 | 1.73× faster |
| arange: bool | 1 elements | 294.5 | 170.0 | 1.73× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,816.7 | 3,933.3 | 1.73× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 9,125.0 | 5,262.5 | 1.73× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,066.7 | 6,381.0 | 1.73× faster |
| greater | 1,024 elements | 715.5 | 412.6 | 1.73× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 829.5 | 478.0 | 1.74× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 148,562.0 | 85,522.0 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 8,509.5 | 4,895.2 | 1.74× faster |
| integer power | 3 elements, int64 | 395.1 | 227.2 | 1.74× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 149,428.0 | 85,934.0 | 1.74× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 750.5 | 431.5 | 1.74× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 493.2 | 283.5 | 1.74× faster |
| true divide | 1,024 elements | 1,128.1 | 647.8 | 1.74× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,126.0 | 646.5 | 1.74× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 383,051.7 | 219,803.0 | 1.74× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,121.5 | 643.5 | 1.74× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 505.5 | 290.0 | 1.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 503.9 | 289.1 | 1.74× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,152.4 | 6,395.2 | 1.74× faster |
| Contour: isfinite all | 10,000 elements | 3,305.0 | 1,895.0 | 1.74× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 383,471.3 | 219,825.0 | 1.74× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,959.5 | 2,268.0 | 1.75× faster |
| divide | 1,024 elements | 989.7 | 566.4 | 1.75× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 820.5 | 469.5 | 1.75× faster |
| Arguments: empty dtype | 512 × 3, int64 | 350.0 | 200.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,606.5 | 918.0 | 1.75× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 13,045.5 | 7,454.5 | 1.75× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,103.5 | 630.5 | 1.75× faster |
| less | 1,024 elements | 725.8 | 414.4 | 1.75× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,171.4 | 6,371.4 | 1.75× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,050.0 | 2,880.0 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 13,409.1 | 7,645.5 | 1.75× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 530.7 | 302.5 | 1.75× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,176.8 | 9,217.5 | 1.76× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 740.0 | 421.5 | 1.76× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 795.0 | 452.5 | 1.76× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,666.7 | 6,066.7 | 1.76× faster |
| fmax | 1,024 elements | 940.2 | 533.5 | 1.76× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 37,500.0 | 21,266.7 | 1.76× faster |
| determinant | 32 × 32 | 10,101.5 | 5,728.0 | 1.76× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 916.7 | 519.8 | 1.76× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 792.0 | 449.0 | 1.76× faster |
| unique | 1,024 elements | 13,254.0 | 7,512.9 | 1.76× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 510.2 | 289.1 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,501.5 | 2,549.2 | 1.77× faster |
| random.rand | 1,024 elements | 7,007.5 | 3,967.5 | 1.77× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 12,363.6 | 7,000.0 | 1.77× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 471.5 | 266.7 | 1.77× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,689.2 | 1,521.2 | 1.77× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,180.5 | 667.5 | 1.77× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 37,152.5 | 21,004.5 | 1.77× faster |
| linalg.det | 32 × 32 | 10,444.5 | 5,904.1 | 1.77× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,733.3 | 6,066.7 | 1.77× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 7,241.7 | 4,091.7 | 1.77× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,645.8 | 3,187.5 | 1.77× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 760.5 | 429.0 | 1.77× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 480.8 | 271.0 | 1.77× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,936.5 | 10,100.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,213.3 | 1,809.0 | 1.78× faster |
| nvarray | 3 elements | 176.6 | 99.4 | 1.78× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 9,038.7 | 5,084.8 | 1.78× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,525.0 | 4,791.7 | 1.78× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,900.0 | 5,000.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 506.3 | 284.4 | 1.78× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 445,514.0 | 250,188.0 | 1.78× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 7,408.3 | 4,158.3 | 1.78× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 7,427.3 | 4,163.6 | 1.78× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,555.1 | 871.1 | 1.79× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 670.8 | 375.2 | 1.79× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 446,966.0 | 249,926.0 | 1.79× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,144.5 | 639.5 | 1.79× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 817.0 | 456.5 | 1.79× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,321.0 | 3,529.5 | 1.79× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,330.0 | 3,534.5 | 1.79× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,925.0 | 3,308.3 | 1.79× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 5,712.5 | 3,187.5 | 1.79× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 87,133.3 | 48,600.0 | 1.79× faster |
| power | 3 elements | 466.8 | 260.4 | 1.79× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,565.7 | 873.2 | 1.79× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 757.5 | 422.0 | 1.80× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 7,527.3 | 4,190.9 | 1.80× faster |
| integer not equal | 1,024 elements, int64 | 755.2 | 420.5 | 1.80× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,341.4 | 2,973.8 | 1.80× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,449.5 | 10,271.0 | 1.80× faster |
| where | 1,024 elements | 2,037.4 | 1,132.8 | 1.80× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 1,081.5 | 601.0 | 1.80× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 667.2 | 370.7 | 1.80× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 3,000.0 | 1.80× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,887.5 | 3,270.8 | 1.80× faster |
| pow | 3 elements | 467.8 | 259.9 | 1.80× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,075.0 | 7,262.5 | 1.80× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 1,084.7 | 602.5 | 1.80× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,598.5 | 2,550.8 | 1.80× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,838.5 | 3,233.0 | 1.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,595.0 | 6,970.0 | 1.81× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,333.3 | 2,950.0 | 1.81× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,369.5 | 2,968.7 | 1.81× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,916.7 | 11,550.0 | 1.81× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 5,675.0 | 3,133.3 | 1.81× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,506.2 | 2,487.7 | 1.81× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 5,570.8 | 3,075.0 | 1.81× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,287.5 | 7,325.0 | 1.81× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 12,781.8 | 7,045.5 | 1.81× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,169.5 | 2,298.0 | 1.81× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,186.7 | 2,305.1 | 1.82× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 668.5 | 368.0 | 1.82× faster |
| integer equal | 1,024 elements, int64 | 750.5 | 412.9 | 1.82× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 5,725.0 | 3,145.8 | 1.82× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 458.8 | 252.0 | 1.82× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 681.0 | 374.0 | 1.82× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,681.8 | 2,018.2 | 1.82× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 731.0 | 400.5 | 1.83× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,545.8 | 3,037.5 | 1.83× faster |
| sin out **Below 2.0×** | 8 elements | 420.0 | 230.0 | 1.83× faster |
| arcsinh | 3 elements | 472.8 | 258.7 | 1.83× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 71,388.5 | 39,071.5 | 1.83× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 9,600.0 | 5,250.0 | 1.83× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 720.0 | 393.0 | 1.83× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,480.0 | 807.8 | 1.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,556.9 | 2,486.2 | 1.83× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 958,700.0 | 522,700.0 | 1.83× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 459,831.8 | 250,474.2 | 1.84× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 7,900.0 | 4,300.0 | 1.84× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 5,870.8 | 3,191.7 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,241.0 | 673.8 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,103.2 | 8,737.7 | 1.84× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,869.5 | 6,982.5 | 1.84× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 416,675.0 | 225,728.2 | 1.85× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,899.7 | 2,109.4 | 1.85× faster |
| Output reuse: positive **Below 2.0×** | 512 × 3, float64 | 1,003.0 | 542.5 | 1.85× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,598.4 | 864.5 | 1.85× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 460,473.5 | 248,879.5 | 1.85× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 972,400.0 | 525,440.0 | 1.85× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,216.7 | 2,816.7 | 1.85× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,019.9 | 2,168.4 | 1.85× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 1,046.2 | 564.2 | 1.85× faster |
| Array method: totuples | 3 × 3 float64 | 350.0 | 188.8 | 1.85× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 912.5 | 491.5 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,074.2 | 2,193.4 | 1.86× faster |
| isscalar | 3 elements | 629.5 | 338.8 | 1.86× faster |
| integer greater | 1,024 elements, int64 | 783.5 | 421.1 | 1.86× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 763.0 | 410.0 | 1.86× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 416,545.5 | 223,691.5 | 1.86× faster |
| zeros | 3 elements | 178.7 | 95.8 | 1.86× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,295.3 | 694.5 | 1.87× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 715.0 | 383.0 | 1.87× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 687.0 | 368.0 | 1.87× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,975.4 | 2,128.1 | 1.87× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 752.5 | 402.5 | 1.87× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 752.5 | 402.5 | 1.87× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 754.5 | 403.5 | 1.87× faster |
| count nonzero | 3 elements | 321.3 | 171.7 | 1.87× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,005.0 | 537.0 | 1.87× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,662.5 | 3,025.0 | 1.87× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 739.5 | 395.0 | 1.87× faster |
| isfinite | 3 elements | 450.8 | 240.7 | 1.87× faster |
| empty | 3 elements | 182.4 | 97.4 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,244.1 | 664.1 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 7,066.7 | 3,766.7 | 1.88× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,557.1 | 1,361.9 | 1.88× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 4,001.8 | 2,128.1 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 557.8 | 296.1 | 1.88× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,429.0 | 4,470.0 | 1.89× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,057.5 | 1,620.5 | 1.89× faster |
| isscalar | 1,024 elements | 635.0 | 336.5 | 1.89× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 958.0 | 507.0 | 1.89× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 497.0 | 262.7 | 1.89× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 48,694.0 | 25,717.5 | 1.89× faster |
| dot | 1,024 elements | 774.3 | 408.7 | 1.89× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,672.7 | 2,465.6 | 1.90× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 752.0 | 396.5 | 1.90× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 548.7 | 289.3 | 1.90× faster |
| arctan2 | 3 elements | 447.1 | 235.6 | 1.90× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,251.8 | 659.5 | 1.90× faster |
| zeros | 1,024 elements | 312.9 | 164.8 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,510.0 | 6,590.0 | 1.90× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,632.2 | 4,546.7 | 1.90× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,958.3 | 3,137.5 | 1.90× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 17,518.6 | 9,221.3 | 1.90× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 260.3 | 136.7 | 1.90× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,467.2 | 2,347.3 | 1.90× faster |
| integer less | 1,024 elements, int64 | 793.8 | 416.9 | 1.90× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,075.0 | 2,140.0 | 1.90× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 35,787.5 | 18,787.5 | 1.90× faster |
| integer operator.power | 3 elements, int64 | 430.7 | 226.1 | 1.91× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,026.5 | 538.5 | 1.91× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 48,866.5 | 25,620.5 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,238.7 | 649.2 | 1.91× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 56,933.3 | 29,833.3 | 1.91× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 488.5 | 255.5 | 1.91× faster |
| Arguments: astype dtype | 8 × 3, float64 | 370.0 | 193.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,400.0 | 2,300.0 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,260.5 | 658.6 | 1.91× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,150.5 | 2,166.9 | 1.92× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 140,866.7 | 73,366.7 | 1.92× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,453.9 | 2,318.7 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,460.8 | 1,801.2 | 1.92× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,845.8 | 3,562.5 | 1.92× faster |
| frombuffer.writable | 3 elements | 259.5 | 135.0 | 1.92× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,763.6 | 3,518.2 | 1.92× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 59,366.7 | 30,866.6 | 1.92× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 36,812.5 | 19,137.5 | 1.92× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 59,366.7 | 30,833.3 | 1.93× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 21,533.3 | 11,183.3 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,276.2 | 662.1 | 1.93× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,896.5 | 2,021.1 | 1.93× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,781.5 | 1,441.5 | 1.93× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,341.7 | 4,316.7 | 1.93× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 907.3 | 469.0 | 1.93× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 969.5 | 501.0 | 1.94× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,518.0 | 2,334.4 | 1.94× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 57,300.0 | 29,600.0 | 1.94× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,579.2 | 3,395.8 | 1.94× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 3,935.1 | 2,029.8 | 1.94× faster |
| Array method: astype | 3 elements | 356.4 | 183.8 | 1.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 554.7 | 285.9 | 1.94× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,436,496.2 | 740,381.5 | 1.94× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,806.2 | 1,446.2 | 1.94× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 955.5 | 492.0 | 1.94× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,150.0 | 7,800.0 | 1.94× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,431,233.8 | 736,680.2 | 1.94× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 916.0 | 470.5 | 1.95× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 142,233.3 | 73,033.3 | 1.95× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 6,616.7 | 3,395.8 | 1.95× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 6,358.3 | 3,262.5 | 1.95× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,200.0 | 7,263.6 | 1.95× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 795,076.5 | 406,543.5 | 1.96× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 827.5 | 423.0 | 1.96× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 15,985.7 | 8,171.4 | 1.96× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,833.3 | 3,491.7 | 1.96× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 965.0 | 493.0 | 1.96× faster |
| ravel multi index | 1,024 elements | 6,127.5 | 3,128.7 | 1.96× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 1,002.3 | 511.7 | 1.96× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 568.0 | 289.8 | 1.96× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 800,300.3 | 408,088.5 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 481.0 | 245.3 | 1.96× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,550.0 | 1,300.0 | 1.96× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 579.3 | 295.2 | 1.96× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,508.3 | 4,333.3 | 1.96× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 412.5 | 210.0 | 1.96× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,958.3 | 3,541.7 | 1.96× faster |
| integer greater equal | 1,024 elements, int64 | 787.5 | 400.6 | 1.97× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,472.7 | 3,290.9 | 1.97× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 987.5 | 502.0 | 1.97× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,946.0 | 6,070.5 | 1.97× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,281.8 | 7,254.5 | 1.97× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 811,859.0 | 412,257.7 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,303.5 | 661.7 | 1.97× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 956.0 | 485.0 | 1.97× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 15,742.9 | 7,985.7 | 1.97× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 401.3 | 203.5 | 1.97× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,905.0 | 1,980.0 | 1.97× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 15,600.0 | 7,900.0 | 1.97× faster |
| log1p | 3 elements | 437.5 | 221.5 | 1.98× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 7,325.0 | 3,708.3 | 1.98× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,395.7 | 5,262.0 | 1.98× faster |
| log2 | 3 elements | 458.5 | 232.0 | 1.98× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 821.5 | 415.5 | 1.98× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 987.2 | 499.0 | 1.98× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,334.0 | 674.2 | 1.98× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 135,033.3 | 68,233.3 | 1.98× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 443,394.3 | 224,042.5 | 1.98× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 147,766.7 | 74,633.3 | 1.98× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 7,033.3 | 3,550.0 | 1.98× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 145,300.0 | 73,333.3 | 1.98× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 15,742.9 | 7,942.9 | 1.98× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 77,742.5 | 39,190.7 | 1.98× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 7,508.3 | 3,783.3 | 1.98× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 15,228.6 | 7,671.4 | 1.99× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 473.5 | 238.5 | 1.99× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 6,420.8 | 3,233.3 | 1.99× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 415.3 | 209.0 | 1.99× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 452,609.3 | 227,785.3 | 1.99× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 7,287.5 | 3,666.7 | 1.99× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 1,061.0 | 533.5 | 1.99× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 15,514.3 | 7,800.0 | 1.99× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 16,257.2 | 8,171.4 | 1.99× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 804,644.2 | 403,719.5 | 1.99× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,362.5 | 2,187.5 | 1.99× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,852.0 | 7,948.2 | 1.99× faster |
| integer operator.greater | 1,024 elements, int64 | 823.0 | 412.3 | 2.00× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,379.2 | 1,191.7 | 2.00× faster |
| expm1 | 3 elements | 448.5 | 224.5 | 2.00× faster |
| squared length | 128 values, packed bool | 275.3 | 137.7 | 2.00× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 4,374.2 | 2,187.9 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,325.0 | 2,162.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| in-place true divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,100.0 | 2.00× faster |
| log10 | 3 elements | 444.0 | 222.0 | 2.00× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,081.3 | 5,040.5 | 2.00× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 831.0 | 415.0 | 2.00× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,504.2 | 3,745.8 | 2.00× faster |
| arcsin | 3 elements | 468.0 | 233.5 | 2.00× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,137.5 | 2,062.5 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,764.5 | 2,873.4 | 2.01× faster |
| Arguments: empty like shape | 8 × 3, float64 | 399.5 | 199.0 | 2.01× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 542,280.0 | 270,100.0 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,671.1 | 3,322.7 | 2.01× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,466,140.0 | 1,725,560.0 | 2.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 818.0 | 407.2 | 2.01× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,441,040.3 | 717,319.5 | 2.01× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,440,777.5 | 716,501.2 | 2.01× faster |
| arange: integer step | 10,000 elements | 3,874.7 | 1,926.5 | 2.01× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,633.3 | 2,800.0 | 2.01× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,212.5 | 5,075.0 | 2.01× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 849.5 | 422.0 | 2.01× faster |
| exp | 3 elements | 452.7 | 224.7 | 2.01× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 926.7 | 460.0 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,736.7 | 2,350.8 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,773.4 | 2,367.6 | 2.02× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 965.0 | 478.5 | 2.02× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 134,433.3 | 66,633.3 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 812.7 | 402.8 | 2.02× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 16,142.9 | 8,000.0 | 2.02× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 7,258.3 | 3,595.8 | 2.02× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,877.8 | 4,394.0 | 2.02× faster |
| integer operator.equal | 1,024 elements, int64 | 804.9 | 398.3 | 2.02× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,462,320.0 | 1,713,560.0 | 2.02× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 21,635.5 | 10,697.0 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,632.8 | 3,279.3 | 2.02× faster |
| signbit | 1,024 elements | 721.0 | 356.3 | 2.02× faster |
| sinh | 3 elements | 453.0 | 223.8 | 2.02× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 7,212.5 | 3,558.3 | 2.03× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 15,045.5 | 7,418.2 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 856.0 | 422.0 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,428.9 | 2,182.8 | 2.03× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,425.0 | 5,137.5 | 2.03× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 564,200.0 | 277,860.0 | 2.03× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,872.3 | 4,364.5 | 2.03× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 66,433.3 | 32,666.7 | 2.03× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 735.5 | 361.5 | 2.03× faster |
| size | 1,024 elements | 261.0 | 128.2 | 2.04× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,982.0 | 3,922.0 | 2.04× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,507,860.0 | 1,723,440.0 | 2.04× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 940.5 | 462.0 | 2.04× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,225.0 | 2,075.0 | 2.04× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,600.0 | 2,750.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,469.5 | 2,194.1 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,887.9 | 1,417.2 | 2.04× faster |
| arange: integer step | 576 elements | 710.2 | 348.5 | 2.04× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 43,725.5 | 21,440.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,150.0 | 1,544.5 | 2.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 158,000.0 | 77,433.3 | 2.04× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 26,622.0 | 13,044.0 | 2.04× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,981.7 | 970.7 | 2.04× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 809.5 | 396.5 | 2.04× faster |
| Contour: same column | 10,000 × 2, float64 | 245.0 | 120.0 | 2.04× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 21,950.0 | 10,750.0 | 2.04× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,014.5 | 3,435.0 | 2.04× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 456.5 | 223.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,600.0 | 2,250.0 | 2.04× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,262.5 | 5,012.5 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,268.8 | 619.5 | 2.05× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,065.0 | 3,449.8 | 2.05× faster |
| size | 3 elements | 262.7 | 128.2 | 2.05× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 989.5 | 482.5 | 2.05× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,050.0 | 2,950.0 | 2.05× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,023.0 | 1,960.5 | 2.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,489.8 | 2,186.7 | 2.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,672.0 | 814.2 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,335.5 | 2,111.3 | 2.05× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 26,740.0 | 13,018.0 | 2.05× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 515.0 | 250.5 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,536.3 | 1,719.9 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 806.0 | 392.0 | 2.06× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 930.5 | 452.5 | 2.06× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 514.5 | 250.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,469.5 | 2,171.1 | 2.06× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 10,425.0 | 5,062.5 | 2.06× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 7,118.2 | 3,454.5 | 2.06× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 430,784.0 | 208,928.0 | 2.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 433.7 | 210.3 | 2.06× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 753.0 | 365.0 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,550.8 | 1,720.3 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 565.7 | 274.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.8 | 1,404.7 | 2.07× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,045.2 | 3,892.5 | 2.07× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 64,933.3 | 31,400.0 | 2.07× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 515.0 | 249.0 | 2.07× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,200.0 | 11,216.7 | 2.07× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,468,340.0 | 1,675,480.0 | 2.07× faster |
| arctan | 3 elements | 443.0 | 214.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,666.8 | 2,737.1 | 2.07× faster |
| integer operator.less | 1,024 elements, int64 | 838.6 | 405.0 | 2.07× faster |
| nvarray | 1,024 elements | 314.9 | 152.0 | 2.07× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 65,066.7 | 31,366.7 | 2.07× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 515.0 | 248.2 | 2.07× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 17,456.5 | 8,412.3 | 2.08× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,798.3 | 3,757.5 | 2.08× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,275.0 | 4,950.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,827.3 | 2,324.6 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,389.8 | 2,113.7 | 2.08× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 823.5 | 396.5 | 2.08× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 10,437.5 | 5,025.0 | 2.08× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 814.5 | 392.0 | 2.08× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 15,081.8 | 7,254.5 | 2.08× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,800.0 | 10,950.0 | 2.08× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,337.5 | 4,962.5 | 2.08× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 962.5 | 462.0 | 2.08× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 866.0 | 415.5 | 2.08× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,090.5 | 5,319.0 | 2.09× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,201.8 | 2,014.0 | 2.09× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 906.5 | 434.5 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,611.3 | 1,728.9 | 2.09× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,072.8 | 3,383.5 | 2.09× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,150.0 | 550.0 | 2.09× faster |
| log | 3 elements | 456.0 | 218.0 | 2.09× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 358.7 | 171.5 | 2.09× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,616.7 | 3,162.5 | 2.09× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 588.0 | 281.0 | 2.09× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 847.5 | 405.0 | 2.09× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 793.5 | 379.0 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 863.8 | 412.5 | 2.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,728.5 | 1,780.5 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,592.2 | 1,714.8 | 2.09× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,903.7 | 3,294.0 | 2.10× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 855.5 | 408.0 | 2.10× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,684.7 | 5,567.0 | 2.10× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,508.3 | 3,100.0 | 2.10× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,783.3 | 3,229.2 | 2.10× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 10,375.0 | 4,937.5 | 2.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,734.0 | 1,775.4 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,618.8 | 1,720.3 | 2.10× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,779.2 | 3,216.7 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,643.8 | 1,728.1 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 877.2 | 416.0 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 885.0 | 419.0 | 2.11× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 809.5 | 383.0 | 2.11× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 871.0 | 412.0 | 2.11× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,400.0 | 3,500.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,070.9 | 505.2 | 2.12× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 462.8 | 218.2 | 2.12× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 506.8 | 239.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,034.8 | 2,843.8 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,775.4 | 1,778.5 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,023.0 | 2,836.7 | 2.12× faster |
| arange: float stop | 576 elements | 747.3 | 351.8 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,400.0 | 2.13× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 7,536.4 | 3,545.5 | 2.13× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 518.2 | 243.5 | 2.13× faster |
| Output reuse: assign float to bool | 10,000 elements | 580.3 | 272.5 | 2.13× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,427.3 | 1,609.1 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 940.7 | 441.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,250.4 | 586.7 | 2.13× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 503.7 | 236.3 | 2.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 75,000.0 | 35,166.7 | 2.13× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 65,500.0 | 30,700.0 | 2.13× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,166.7 | 1,483.3 | 2.13× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 887.0 | 415.0 | 2.14× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,500.0 | 1,636.4 | 2.14× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 140,433.3 | 65,633.3 | 2.14× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 507.0 | 236.8 | 2.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 26,962.5 | 12,587.5 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,162.9 | 1,476.6 | 2.14× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,310.5 | 2,012.3 | 2.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 157,033.3 | 73,266.7 | 2.14× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 299,740.0 | 139,840.0 | 2.14× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 450.5 | 210.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,803.1 | 1,772.7 | 2.15× faster |
| Output reuse: assign bool to bool | 10,000 elements | 589.0 | 274.5 | 2.15× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,058.3 | 1,425.0 | 2.15× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 446.5 | 208.0 | 2.15× faster |
| empty | 1,024 elements | 230.2 | 107.2 | 2.15× faster |
| maximum | 1,024 elements | 845.7 | 393.9 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,700.0 | 2.15× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 138,200.0 | 64,333.3 | 2.15× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 887.5 | 413.0 | 2.15× faster |
| squared length | 1,024 elements | 797.1 | 370.8 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.7 | 490.6 | 2.15× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,428.1 | 2,059.6 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 478.0 | 222.0 | 2.15× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 895.0 | 415.5 | 2.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,339.1 | 2,013.3 | 2.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,238.1 | 5,214.3 | 2.16× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 899.0 | 417.0 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,029.7 | 1,868.4 | 2.16× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,432.0 | 3,444.5 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,349.2 | 2,478.9 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,798.4 | 1,760.2 | 2.16× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 507.5 | 235.0 | 2.16× faster |
| square | 3 elements | 442.8 | 205.0 | 2.16× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 963.5 | 446.0 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 843.1 | 390.1 | 2.16× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 452.0 | 209.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,450.0 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,934.4 | 2,280.5 | 2.16× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,994,620.0 | 1,383,780.0 | 2.16× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 492.7 | 227.5 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 300,900.0 | 138,780.0 | 2.17× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 44,968.5 | 20,734.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,045.7 | 1,865.2 | 2.17× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 464.3 | 213.7 | 2.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,890.0 | 1,330.0 | 2.17× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 299,460.0 | 137,800.0 | 2.17× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,269.7 | 2,885.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,825.8 | 1,760.2 | 2.17× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,546.0 | 3,471.5 | 2.17× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 484.2 | 222.7 | 2.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,475.4 | 2,056.9 | 2.18× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,420.8 | 1,112.5 | 2.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,500.0 | 2,064.6 | 2.18× faster |
| Contour: isfinite all | 4,096 elements | 2,097.9 | 962.5 | 2.18× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,585.7 | 1,185.7 | 2.18× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 40,675.0 | 18,650.0 | 2.18× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 764.5 | 350.5 | 2.18× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,062.5 | 3,237.5 | 2.18× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 890.5 | 408.0 | 2.18× faster |
| Output reuse: floor | 15 × 9, float64, column-major input and output | 412.0 | 188.7 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,918.4 | 1,794.9 | 2.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,540.4 | 2,078.9 | 2.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 27,412.5 | 12,550.0 | 2.18× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 451.3 | 206.5 | 2.19× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 653,500.0 | 299,040.0 | 2.19× faster |
| arccos | 3 elements | 386.3 | 176.7 | 2.19× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 485.5 | 222.0 | 2.19× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 847.0 | 387.0 | 2.19× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,512,260.0 | 1,147,580.0 | 2.19× faster |
| Contour: same column | 1,000 × 2, float64 | 230.0 | 105.0 | 2.19× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 809.5 | 369.5 | 2.19× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 45,383.5 | 20,712.5 | 2.19× faster |
| random.uniform | 1,024 elements | 9,007.8 | 4,109.5 | 2.19× faster |
| prod | 1,024 elements | 2,406.5 | 1,097.8 | 2.19× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,129.2 | 3,250.0 | 2.19× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 822.0 | 374.5 | 2.19× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 122,500.0 | 55,800.0 | 2.20× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,450.0 | 660.0 | 2.20× faster |
| integer multiply | 1,024 elements, int64 | 1,103.8 | 502.0 | 2.20× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| where(condition): 2d | 512 × 2 | 6,365.0 | 2,890.0 | 2.20× faster |
| positive | 1,024 elements | 814.9 | 369.8 | 2.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 23,227.5 | 10,538.0 | 2.20× faster |
| arange: descending float | 576 elements | 833.0 | 377.7 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 926.7 | 420.2 | 2.21× faster |
| copysign | 3 elements | 449.0 | 203.5 | 2.21× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,884.7 | 3,119.0 | 2.21× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,138.0 | 515.5 | 2.21× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,000.0 | 2,716.7 | 2.21× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,442.3 | 1,558.2 | 2.21× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 126,633.3 | 57,300.0 | 2.21× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 420.0 | 190.0 | 2.21× faster |
| minimum | 1,024 elements | 846.3 | 382.8 | 2.21× faster |
| integer operator.less equal | 1,024 elements, int64 | 869.8 | 393.4 | 2.21× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 302,000.0 | 136,540.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,917.6 | 1,770.3 | 2.21× faster |
| empty like | 3 elements | 311.5 | 140.7 | 2.21× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,450.0 | 1,558.3 | 2.21× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 409,192.0 | 184,776.5 | 2.21× faster |
| Output reuse: cos | 8 × 3, float64 | 459.0 | 207.2 | 2.21× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 409,302.3 | 184,754.5 | 2.22× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,166.7 | 2,783.3 | 2.22× faster |
| arange: fractional step | 576 elements | 792.5 | 357.2 | 2.22× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,271.0 | 3,273.5 | 2.22× faster |
| count nonzero | 128 values, packed bool | 291.0 | 130.7 | 2.23× faster |
| cumprod | 1,024 elements | 4,895.1 | 2,198.3 | 2.23× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 893.0 | 401.0 | 2.23× faster |
| tan | 3 elements | 388.6 | 174.4 | 2.23× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 669,760.0 | 300,480.0 | 2.23× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 670,020.0 | 300,540.0 | 2.23× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 864.0 | 387.5 | 2.23× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,491,560.0 | 1,117,440.0 | 2.23× faster |
| inner | 1,024 elements | 1,012.5 | 454.0 | 2.23× faster |
| frombuffer | 3 elements | 273.3 | 122.5 | 2.23× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 880.0 | 394.5 | 2.23× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 431,762.0 | 193,546.0 | 2.23× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,200.0 | 7,700.0 | 2.23× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 670,940.0 | 300,360.0 | 2.23× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 127,266.7 | 56,966.7 | 2.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 409,946.5 | 183,249.3 | 2.24× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 42,050.0 | 18,787.5 | 2.24× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 83,733.3 | 37,400.0 | 2.24× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,895.8 | 3,525.0 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,630.1 | 2,512.9 | 2.24× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 410,928.0 | 183,400.0 | 2.24× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,967.0 | 2,662.0 | 2.24× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 419.5 | 187.0 | 2.24× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,774.2 | 3,465.3 | 2.24× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 413.0 | 184.0 | 2.24× faster |
| Output reuse: rint | 512 × 3, float64 | 745.8 | 332.0 | 2.25× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 796.5 | 354.5 | 2.25× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 846.0 | 376.5 | 2.25× faster |
| Contour: same column | 40 × 2, float64 | 230.5 | 102.5 | 2.25× faster |
| sin | 3 elements | 383.4 | 170.5 | 2.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,665.0 | 740.0 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,658.2 | 2,514.1 | 2.25× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 862.0 | 383.0 | 2.25× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 410,988.0 | 182,550.5 | 2.25× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 428,460.0 | 190,304.0 | 2.25× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,798.0 | 3,457.2 | 2.26× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,383.0 | 612.5 | 2.26× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 869.5 | 385.0 | 2.26× faster |
| Output reuse: assign int to bool | 10,000 elements | 633.5 | 280.5 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,569.1 | 2,022.3 | 2.26× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 19,842.9 | 8,782.1 | 2.26× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,861,980.0 | 1,264,640.0 | 2.26× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,941,000.0 | 1,299,060.0 | 2.26× faster |
| Output reuse: square | 8 × 3, float64 | 370.3 | 163.3 | 2.27× faster |
| frombuffer | 1,024 elements | 272.5 | 120.0 | 2.27× faster |
| Array method: astype | 1,024 elements | 987.8 | 434.8 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,033.2 | 1,775.4 | 2.27× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,445.0 | 3,275.3 | 2.27× faster |
| Output reuse: logical and: rank 2, same shape, right | 2,048 × 3, bool | 532.0 | 234.0 | 2.27× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,895.8 | 3,470.8 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,877.0 | 2,141.8 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 933.0 | 409.5 | 2.28× faster |
| Output reuse: isfinite | 512 × 3, float64 | 655.7 | 287.8 | 2.28× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,454.5 | 1,076.5 | 2.28× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 666,900.0 | 292,320.0 | 2.28× faster |
| fabs | 3 elements | 425.5 | 186.5 | 2.28× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,512.5 | 3,291.7 | 2.28× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 479.5 | 209.8 | 2.29× faster |
| unravel index | 3 elements | 905.0 | 395.7 | 2.29× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 870.0 | 380.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,914.5 | 2,146.5 | 2.29× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 896.0 | 391.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,400.0 | 2.29× faster |
| Output reuse: logical or: rank 2, same shape, right | 2,048 × 3, bool | 532.0 | 232.0 | 2.29× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,618,500.0 | 705,720.0 | 2.29× faster |
| sqrt out | 8 elements | 390.0 | 170.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,208.2 | 2,266.4 | 2.30× faster |
| Output reuse: isinf | 512 × 3, float64 | 654.5 | 284.7 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,554.2 | 3,283.3 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,910.0 | 830.0 | 2.30× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 24,422.0 | 10,601.5 | 2.30× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,205.0 | 1,390.0 | 2.31× faster |
| Arguments: bincount weights | 8 elements | 538.7 | 233.5 | 2.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 14,250.0 | 6,175.0 | 2.31× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 470,520.0 | 203,840.0 | 2.31× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 59,643.5 | 25,831.0 | 2.31× faster |
| integer mod | 3 elements, int64 | 420.5 | 182.0 | 2.31× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,306.2 | 3,162.8 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 799.7 | 346.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,795.7 | 2,074.6 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,615.6 | 2,429.3 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,786.7 | 2,070.3 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.4 | 464.1 | 2.31× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,560.0 | 10,610.5 | 2.31× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 13,637.5 | 5,887.5 | 2.32× faster |
| Output reuse: logical or: rank 2, same shape, left | 2,048 × 3, bool | 556.0 | 240.0 | 2.32× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,043.5 | 2,608.5 | 2.32× faster |
| integer remainder | 3 elements, int64 | 421.5 | 181.9 | 2.32× faster |
| integer floor divide | 3 elements, int64 | 417.3 | 180.0 | 2.32× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,993,220.0 | 1,291,100.0 | 2.32× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 772.5 | 333.0 | 2.32× faster |
| arange: integer step float dtype | 10,000 elements | 5,388.2 | 2,321.5 | 2.32× faster |
| Arguments: bincount minlength | 8 elements | 473.7 | 204.0 | 2.32× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,554.2 | 1,529.2 | 2.32× faster |
| fmax | 3 elements | 455.7 | 196.0 | 2.33× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 495.5 | 213.0 | 2.33× faster |
| Arguments: tile reps | 512 × 3, float64 | 12,290.0 | 5,280.0 | 2.33× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,491.7 | 1,500.0 | 2.33× faster |
| mod | 3 elements | 449.7 | 193.0 | 2.33× faster |
| remainder | 3 elements | 447.6 | 192.0 | 2.33× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 459.5 | 197.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 78,133.3 | 33,466.7 | 2.33× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 59,719.5 | 25,577.5 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,187.5 | 1,791.4 | 2.34× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,000.0 | 7,700.0 | 2.34× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,000.0 | 7,700.0 | 2.34× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 526,700.0 | 225,280.0 | 2.34× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 77,933.3 | 33,300.0 | 2.34× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 489.5 | 209.0 | 2.34× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 499.5 | 213.3 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,574.6 | 2,377.0 | 2.35× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,093,280.0 | 892,240.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 578.5 | 246.5 | 2.35× faster |
| rint | 3 elements | 422.5 | 180.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,782.4 | 1,611.3 | 2.35× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 523.0 | 222.7 | 2.35× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,940.5 | 7,641.0 | 2.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,678.8 | 714.8 | 2.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 13,775.0 | 5,862.5 | 2.35× faster |
| Output reuse: logical and: rank 2, same shape, separate | 2,048 × 3, bool | 550.0 | 234.0 | 2.35× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 530,360.0 | 225,600.0 | 2.35× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 497.5 | 211.5 | 2.35× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 544.2 | 231.3 | 2.35× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 76,933.3 | 32,666.7 | 2.36× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 500.5 | 212.5 | 2.36× faster |
| floor divide | 3 elements | 447.8 | 190.1 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,439.5 | 2,307.8 | 2.36× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,468.7 | 1,470.8 | 2.36× faster |
| Output reuse: isnan | 512 × 3, float64 | 610.2 | 258.7 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 903.9 | 383.0 | 2.36× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 79,200.0 | 33,533.3 | 2.36× faster |
| mean: empty rows | 10,000 elements | 14,533.7 | 6,146.2 | 2.36× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,103.5 | 1,735.1 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,427.0 | 1,448.8 | 2.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 14,075.0 | 5,950.0 | 2.37× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 398,170.0 | 168,144.0 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,392.6 | 1,432.4 | 2.37× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,627.5 | 687.0 | 2.37× faster |
| Output reuse: logical or: rank 2, same shape, separate | 2,048 × 3, bool | 564.0 | 238.0 | 2.37× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,394.2 | 588.2 | 2.37× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 6,366.7 | 2,685.7 | 2.37× faster |
| ndim | 3 elements | 217.5 | 91.7 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 574.2 | 242.2 | 2.37× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 460,070.0 | 194,000.0 | 2.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 76,933.3 | 32,433.3 | 2.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 6,338.1 | 2,671.4 | 2.37× faster |
| Array method: flatten | 3 elements | 268.3 | 113.1 | 2.37× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,277,000.0 | 1,380,400.0 | 2.37× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 800.0 | 2.37× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,076,160.0 | 1,294,600.0 | 2.38× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,208.3 | 1,350.0 | 2.38× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 79,466.7 | 33,433.3 | 2.38× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,324.7 | 977.3 | 2.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 6,290.5 | 2,642.9 | 2.38× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,071.9 | 1,710.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,905.0 | 1,220.0 | 2.38× faster |
| hypot | 3 elements | 408.6 | 171.5 | 2.38× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,022.5 | 4,205.3 | 2.38× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,100.0 | 1,300.0 | 2.38× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 136,433.3 | 57,200.0 | 2.39× faster |
| Array method: copy | 3 elements | 262.9 | 110.2 | 2.39× faster |
| interp.unordered | 1,024 elements | 38,355.8 | 16,059.8 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 580.5 | 243.0 | 2.39× faster |
| nonzero | 3 elements | 567.5 | 237.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,050.0 | 2.39× faster |
| around.decimals | 1,024 elements | 4,128.8 | 1,725.0 | 2.39× faster |
| Output reuse: concatenate | 8 × 3, float64 | 886.5 | 370.2 | 2.39× faster |
| cos | 3 elements | 406.1 | 169.5 | 2.40× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 143,466.7 | 59,866.7 | 2.40× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 480.0 | 200.0 | 2.40× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,575.0 | 1,072.5 | 2.40× faster |
| trunc | 3 elements | 425.0 | 177.0 | 2.40× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 126,733.3 | 52,766.7 | 2.40× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 137,066.7 | 57,066.7 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,152.7 | 2,560.2 | 2.40× faster |
| round.decimals | 1,024 elements | 4,125.2 | 1,714.7 | 2.41× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 497,180.0 | 206,560.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,360.5 | 564.8 | 2.41× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 994,740.0 | 412,940.0 | 2.41× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,853.3 | 9,068.2 | 2.41× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 21,409.1 | 8,881.8 | 2.41× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,350.0 | 560.0 | 2.41× faster |
| Output reuse: assign float to bool | 576 elements | 493.5 | 204.5 | 2.41× faster |
| fmin | 3 elements | 481.5 | 199.3 | 2.42× faster |
| minimum | 512 × 1, float64 | 724.5 | 299.7 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 13,450.0 | 5,562.5 | 2.42× faster |
| ndim | 1,024 elements | 217.8 | 90.0 | 2.42× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 144,400.0 | 59,666.7 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 947.0 | 391.0 | 2.42× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 7,464.0 | 3,079.5 | 2.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 77,500.0 | 31,966.7 | 2.42× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 162,633.3 | 67,066.7 | 2.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 6,490.5 | 2,676.2 | 2.43× faster |
| Contour: fill rows | 40 × 2, float64 | 752.0 | 310.0 | 2.43× faster |
| Output reuse: negative | 512 × 3, float64 | 698.5 | 287.8 | 2.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 6,300.0 | 2,595.2 | 2.43× faster |
| arange: float stop | 10,000 elements | 5,472.7 | 2,253.7 | 2.43× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 23,736.4 | 9,754.5 | 2.43× faster |
| Arguments: full array fill | 8 × 3, float64 | 742.2 | 305.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,761.3 | 722.7 | 2.44× faster |
| Output reuse: abs | 512 × 3, float64 | 816.7 | 335.0 | 2.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 13,562.5 | 5,562.5 | 2.44× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,148,180.0 | 1,291,140.0 | 2.44× faster |
| Output reuse: assign bool to bool | 576 elements | 504.7 | 207.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,797.7 | 736.7 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,259.4 | 515.6 | 2.44× faster |
| arange: descending float | 10,000 elements | 5,595.5 | 2,290.0 | 2.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 6,342.9 | 2,595.2 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.1 | 2,700.0 | 2.44× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 402,091.5 | 164,450.8 | 2.45× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,028.2 | 420.0 | 2.45× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 21,454.5 | 8,745.5 | 2.45× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 78,933.3 | 32,166.7 | 2.45× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 487,520.0 | 198,620.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 960.0 | 391.0 | 2.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,600.0 | 20,600.0 | 2.46× faster |
| integer true divide | 1,024 elements, int64 | 2,464.7 | 1,002.8 | 2.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 6,261.9 | 2,547.6 | 2.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 6,419.0 | 2,609.5 | 2.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 159,966.7 | 65,000.0 | 2.46× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 586.0 | 238.0 | 2.46× faster |
| arange: fractional step | 10,000 elements | 5,510.5 | 2,238.0 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 704.3 | 285.9 | 2.46× faster |
| Output reuse: assign int to float | 576 elements | 562.0 | 228.0 | 2.46× faster |
| Output reuse: expm1 | 8 × 3, float64 | 874.0 | 353.8 | 2.47× faster |
| squeeze | 1 × 16 × 64 | 395.5 | 160.0 | 2.47× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 14,000.0 | 5,662.5 | 2.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 13,975.0 | 5,650.0 | 2.47× faster |
| isnan | 3 elements | 403.3 | 163.0 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 839.0 | 339.0 | 2.47× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 451.8 | 182.5 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,287.5 | 1,731.2 | 2.48× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 6,804.8 | 2,747.6 | 2.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 81,033.3 | 32,700.0 | 2.48× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 402,985.7 | 162,596.3 | 2.48× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 7,625.5 | 3,075.5 | 2.48× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 167,366.7 | 67,500.0 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,276.6 | 514.8 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 28,112.5 | 11,337.5 | 2.48× faster |
| integer divide | 1,024 elements, int64 | 2,486.2 | 1,002.0 | 2.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,932.4 | 1,584.8 | 2.48× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,093.0 | 1,649.1 | 2.48× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,376.2 | 957.1 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,353.9 | 545.3 | 2.48× faster |
| Arguments: take clip | 512 × 3, float64 | 5,960.0 | 2,400.0 | 2.48× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 32,300.0 | 12,999.5 | 2.48× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 28,237.5 | 11,362.5 | 2.49× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,870.0 | 2,360.0 | 2.49× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 58,813.8 | 23,640.8 | 2.49× faster |
| Output reuse: assign int to bool | 576 elements | 518.0 | 208.0 | 2.49× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 517,573.2 | 207,559.2 | 2.49× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 382,254.0 | 153,246.0 | 2.49× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,519.0 | 13,036.0 | 2.49× faster |
| Output reuse: logical and: rank 2, same shape, left | 2,048 × 3, bool | 584.0 | 234.0 | 2.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 6,257.1 | 2,504.8 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,319.1 | 1,728.5 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 28,562.5 | 11,425.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,250.0 | 500.0 | 2.50× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 378,524.0 | 151,384.0 | 2.50× faster |
| Output reuse: assign float to int | 576 elements | 547.8 | 219.0 | 2.50× faster |
| rad2deg | 3 elements | 376.7 | 150.6 | 2.50× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 6,338.1 | 2,533.3 | 2.50× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 163,466.7 | 65,333.3 | 2.50× faster |
| reshape | 1,024 elements | 728.3 | 291.0 | 2.50× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,736.4 | 9,081.8 | 2.50× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 596.0 | 238.0 | 2.50× faster |
| degrees | 3 elements | 376.4 | 150.3 | 2.50× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,938,200.0 | 1,173,200.0 | 2.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 28,500.0 | 11,375.0 | 2.51× faster |
| signbit | 3 elements | 448.0 | 178.8 | 2.51× faster |
| Contour: readonly view | 1,000 × 2, float64 | 289.5 | 115.5 | 2.51× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,918,840.0 | 1,164,320.0 | 2.51× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,730.0 | 690.0 | 2.51× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 12,849.0 | 5,118.5 | 2.51× faster |
| Contour: readonly view | 12 × 2, float64 | 282.5 | 112.5 | 2.51× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,046.0 | 416.5 | 2.51× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 444.7 | 177.0 | 2.51× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 424,367.0 | 168,874.8 | 2.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 12,847.5 | 5,112.5 | 2.51× faster |
| Contour: readonly view | 36 × 2, float64 | 295.5 | 117.5 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 5,041.4 | 2,003.1 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,261.7 | 500.8 | 2.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,681.8 | 9,000.0 | 2.52× faster |
| arange | 1,024 elements | 733.2 | 290.8 | 2.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 78,866.7 | 31,266.7 | 2.52× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 77,366.7 | 30,666.7 | 2.52× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 6,030.0 | 2,390.0 | 2.52× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,581.2 | 1,418.7 | 2.52× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 23,227.3 | 9,200.0 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,926.2 | 1,555.1 | 2.52× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,404.8 | 952.4 | 2.52× faster |
| Output reuse: add | 1,024 elements, packed float64 | 735.3 | 291.0 | 2.53× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,547.9 | 1,404.2 | 2.53× faster |
| Arguments: unique equal nan | 512 elements | 13,710.0 | 5,425.0 | 2.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 80,766.7 | 31,933.3 | 2.53× faster |
| isinf | 3 elements | 425.0 | 168.0 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 28,125.0 | 11,112.5 | 2.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 833.0 | 328.8 | 2.53× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,178.9 | 1,649.1 | 2.53× faster |
| Array method: readonly_view | 1,024 elements | 264.2 | 104.2 | 2.53× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 28,562.5 | 11,262.5 | 2.54× faster |
| Contour: readonly view | 100 × 2, float64 | 293.0 | 115.5 | 2.54× faster |
| Array method: readonly_view | 3 elements | 256.2 | 101.0 | 2.54× faster |
| radians | 3 elements | 382.3 | 150.7 | 2.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 77,866.7 | 30,666.7 | 2.54× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 30,139.6 | 11,868.7 | 2.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,710.8 | 1,853.8 | 2.54× faster |
| Output reuse: assign bool to int | 576 elements | 547.0 | 215.3 | 2.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 27,987.5 | 11,012.5 | 2.54× faster |
| Output reuse: degrees | 8 × 3, float64 | 381.5 | 150.0 | 2.54× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,245.6 | 1,668.4 | 2.54× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,185.3 | 465.8 | 2.54× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 28,237.5 | 11,087.5 | 2.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 78,366.7 | 30,766.7 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,284.8 | 504.3 | 2.55× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 425,628.8 | 167,065.0 | 2.55× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,919,020.0 | 1,145,620.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,811.0 | 710.5 | 2.55× faster |
| deg2rad | 3 elements | 380.3 | 149.2 | 2.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,629.2 | 1,815.4 | 2.55× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,939.5 | 2,721.0 | 2.55× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,516.3 | 594.5 | 2.55× faster |
| fmin.different | 3 elements | 442.0 | 173.3 | 2.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,085.0 | 2,385.0 | 2.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 6,857.1 | 2,685.7 | 2.55× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 40,700.0 | 15,933.3 | 2.55× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 821.5 | 321.5 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,345.0 | 917.5 | 2.56× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 6,452.4 | 2,523.8 | 2.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 77,433.3 | 30,266.7 | 2.56× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,022.8 | 1,571.9 | 2.56× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,019.3 | 1,570.2 | 2.56× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,250.0 | 2.56× faster |
| Output reuse: ceil | 512 × 3, float64 | 775.3 | 302.8 | 2.56× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 42,166.7 | 16,466.7 | 2.56× faster |
| matmul | 1,024 elements | 1,099.8 | 429.5 | 2.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 81,000.0 | 31,600.0 | 2.56× faster |
| Output reuse: radians | 8 × 3, float64 | 383.3 | 149.5 | 2.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 150,066.7 | 58,533.3 | 2.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,733.8 | 1,846.2 | 2.56× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,244.2 | 485.0 | 2.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 6,623.8 | 2,581.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,439.1 | 1,728.9 | 2.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 149,900.0 | 58,366.7 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,275.8 | 496.5 | 2.57× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 69,579.2 | 27,061.8 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,339.8 | 521.1 | 2.57× faster |
| concatenate | 3 elements | 726.5 | 282.5 | 2.57× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 945,033.3 | 366,833.3 | 2.58× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 11,891.0 | 4,614.5 | 2.58× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 132,033.3 | 51,233.3 | 2.58× faster |
| Output reuse: assign int to int | 576 elements | 537.5 | 208.2 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 665.6 | 257.8 | 2.58× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 11,676.5 | 4,521.0 | 2.58× faster |
| integer operator.positive | 1,024 elements, int64 | 925.3 | 358.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,464.1 | 1,726.6 | 2.59× faster |
| rint | 1,024 elements | 831.3 | 321.5 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,423.8 | 2,870.3 | 2.59× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 20,957.1 | 8,085.7 | 2.59× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,952,720.0 | 1,139,180.0 | 2.59× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 134,700.0 | 51,966.7 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,359.0 | 1,294.9 | 2.59× faster |
| transpose | 16 × 64 | 412.3 | 158.8 | 2.60× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,412.7 | 1,698.8 | 2.60× faster |
| Output reuse: clip | 512 × 3, float64 | 2,851.7 | 1,097.8 | 2.60× faster |
| arange: float dtype | 10,000 elements | 5,432.3 | 2,091.0 | 2.60× faster |
| fromiter | 3 elements | 669.3 | 257.5 | 2.60× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 138,200.0 | 53,100.0 | 2.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,729.2 | 1,816.9 | 2.60× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 604.0 | 232.0 | 2.60× faster |
| Output reuse: assign bool to float | 576 elements | 593.7 | 228.0 | 2.60× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 944,600.0 | 362,566.7 | 2.61× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,270.0 | 2,789.2 | 2.61× faster |
| Arguments: repeat counts | 512 × 3, float64 | 7,460.0 | 2,860.0 | 2.61× faster |
| Output reuse: square | 512 × 3, float64 | 827.8 | 317.3 | 2.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,593.6 | 993.0 | 2.61× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 13,390.0 | 5,122.0 | 2.61× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,300.0 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 398.0 | 152.0 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 6,833.3 | 2,609.5 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,770.8 | 1,821.5 | 2.62× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 51,866.7 | 19,800.0 | 2.62× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,300.0 | 19,200.0 | 2.62× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,691,540.0 | 645,360.0 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 4,812.3 | 1,833.8 | 2.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 51,700.0 | 19,700.0 | 2.62× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 52,400.0 | 19,966.7 | 2.62× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 404,068.0 | 153,925.5 | 2.63× faster |
| isfinite | 1,024 elements | 771.0 | 293.5 | 2.63× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,496.0 | 5,135.5 | 2.63× faster |
| transpose | 1 × 3 | 412.0 | 156.7 | 2.63× faster |
| Output reuse: trunc | 512 × 3, float64 | 758.0 | 288.3 | 2.63× faster |
| Array protocol: pickle | 3 int64 elements | 5,241.1 | 1,992.5 | 2.63× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,250.9 | 1,615.8 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,280.5 | 486.3 | 2.63× faster |
| operator.matmul | 1,024 elements | 1,075.0 | 408.2 | 2.63× faster |
| Arguments: fromiter count | 8 Python integers | 750.5 | 285.0 | 2.63× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,857.5 | 3,363.5 | 2.63× faster |
| empty like | 1,024 elements | 356.5 | 135.3 | 2.64× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,038.6 | 1,531.6 | 2.64× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 51,700.0 | 19,600.0 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,016.4 | 385.2 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,488.3 | 2,836.3 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,489.5 | 2,832.4 | 2.64× faster |
| divide | 3 elements | 402.4 | 152.1 | 2.64× faster |
| true divide | 3 elements | 420.7 | 159.0 | 2.65× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,279.2 | 1,616.7 | 2.65× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,349.5 | 887.5 | 2.65× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 51,033.3 | 19,266.7 | 2.65× faster |
| Output reuse: positive | 8 × 3, float64 | 371.0 | 140.0 | 2.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 149,733.3 | 56,500.0 | 2.65× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 510,340.0 | 192,520.0 | 2.65× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,353.5 | 887.5 | 2.65× faster |
| array | 3 elements | 366.8 | 138.3 | 2.65× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,289.5 | 23,854.2 | 2.65× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 4,927.7 | 1,856.9 | 2.65× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 51,822.5 | 19,520.0 | 2.65× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,733.3 | 19,100.0 | 2.66× faster |
| Array method: flatten | 1,024 elements | 495.1 | 186.4 | 2.66× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 153,233.3 | 57,666.7 | 2.66× faster |
| bitwise xor | 3 elements | 400.2 | 150.5 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,361.3 | 1,262.5 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,846.5 | 693.0 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,309.8 | 1,617.2 | 2.66× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,315.8 | 1,619.3 | 2.67× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,246,780.0 | 467,740.0 | 2.67× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place multiply | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,304.2 | 1,612.5 | 2.67× faster |
| column stack | 1,024 elements | 3,354.3 | 1,256.5 | 2.67× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 6,747.6 | 2,523.8 | 2.67× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 151,800.0 | 56,766.7 | 2.67× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 138,133.3 | 51,633.3 | 2.68× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,352.6 | 1,626.3 | 2.68× faster |
| Output reuse: logical not | 8 × 3, float64 | 368.8 | 137.7 | 2.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,707,700.0 | 637,880.0 | 2.68× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,975.0 | 2,604.5 | 2.68× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,486.0 | 1,673.7 | 2.68× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 503,400.0 | 187,800.0 | 2.68× faster |
| integer maximum | 3 elements, int64 | 400.1 | 149.2 | 2.68× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 11,766.7 | 4,385.7 | 2.68× faster |
| isinf | 1,024 elements | 800.2 | 298.3 | 2.68× faster |
| result type | 1,024 elements | 206.0 | 76.8 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,338.3 | 498.4 | 2.68× faster |
| add | 3 elements | 408.6 | 152.2 | 2.69× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,325,580.0 | 493,420.0 | 2.69× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,195.8 | 816.7 | 2.69× faster |
| arange: float dtype | 576 elements | 662.3 | 246.2 | 2.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 4,981.5 | 1,852.3 | 2.69× faster |
| interp.periodic | 1,024 elements | 49,686.7 | 18,475.3 | 2.69× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,241,260.0 | 832,860.0 | 2.69× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 51,733.5 | 19,221.5 | 2.69× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 328.1 | 121.9 | 2.69× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,933.3 | 1,831.6 | 2.69× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 4,910.8 | 1,823.1 | 2.69× faster |
| integer add | 3 elements, int64 | 393.9 | 146.2 | 2.69× faster |
| left shift | 3 elements | 408.5 | 151.6 | 2.69× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 27,925.0 | 10,362.5 | 2.69× faster |
| integer operator.remainder | 3 elements, int64 | 459.5 | 170.5 | 2.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,315.0 | 1,230.0 | 2.70× faster |
| multiply | 3 elements | 411.8 | 152.8 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,253.1 | 1,577.7 | 2.70× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 38,962.5 | 14,450.0 | 2.70× faster |
| arange | 3 elements | 402.7 | 149.3 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 680.9 | 252.3 | 2.70× faster |
| result type | 3 elements | 206.2 | 76.4 | 2.70× faster |
| integer minimum | 3 elements, int64 | 406.0 | 150.4 | 2.70× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,865,260.0 | 690,980.0 | 2.70× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 150,466.7 | 55,733.3 | 2.70× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 157,500.0 | 58,333.3 | 2.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 28,325.0 | 10,487.5 | 2.70× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 832.8 | 308.3 | 2.70× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,913.0 | 3,298.5 | 2.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 25,575.0 | 9,462.5 | 2.70× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,367.0 | 2,725.3 | 2.70× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,008.5 | 2,591.5 | 2.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,116.9 | 1,890.8 | 2.71× faster |
| logical and | 3 elements | 420.0 | 155.2 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.1 | 389.1 | 2.71× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 38,625.0 | 14,262.5 | 2.71× faster |
| isnan | 1,024 elements | 668.2 | 246.7 | 2.71× faster |
| Output reuse: assign float to float | 576 elements | 583.8 | 215.5 | 2.71× faster |
| bitwise and | 3 elements | 407.5 | 150.4 | 2.71× faster |
| Output reuse: floor | 512 × 3, float64 | 764.5 | 282.0 | 2.71× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,779.2 | 656.3 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,310.2 | 483.2 | 2.71× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 512,660.0 | 189,040.0 | 2.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,910.8 | 1,810.8 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,040.6 | 383.6 | 2.71× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,705.2 | 4,312.8 | 2.71× faster |
| integer subtract | 3 elements, int64 | 402.2 | 148.1 | 2.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,113.8 | 1,883.1 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,294.9 | 476.6 | 2.72× faster |
| right shift | 3 elements | 413.5 | 152.2 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,570.7 | 1,313.7 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,371.5 | 1,239.8 | 2.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 28,112.5 | 10,337.5 | 2.72× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,726.0 | 1,370.0 | 2.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,318.4 | 1,587.1 | 2.72× faster |
| logical or | 3 elements | 422.8 | 155.4 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 727.3 | 267.2 | 2.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,223.1 | 1,918.5 | 2.72× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,291.7 | 841.7 | 2.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,153.5 | 1,525.4 | 2.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 4,989.2 | 1,832.3 | 2.72× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 323.4 | 118.7 | 2.72× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,947.4 | 1,815.8 | 2.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 4,943.1 | 1,812.3 | 2.73× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,919.3 | 1,803.5 | 2.73× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,917.5 | 1,801.8 | 2.73× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,332,200.0 | 488,080.0 | 2.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 27,775.0 | 10,175.0 | 2.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 28,187.5 | 10,325.0 | 2.73× faster |
| reshape | 3 elements | 729.8 | 267.2 | 2.73× faster |
| maximum | 3 elements | 419.9 | 153.8 | 2.73× faster |
| logical xor | 3 elements | 413.1 | 151.2 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,820.3 | 1,764.1 | 2.73× faster |
| shape | 1,024 elements | 241.2 | 88.2 | 2.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,300.0 | 475.5 | 2.73× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,552.3 | 567.7 | 2.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 371.5 | 135.8 | 2.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 150,700.0 | 55,066.7 | 2.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,120.0 | 1,870.8 | 2.74× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,643.9 | 1,696.5 | 2.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 538.0 | 196.5 | 2.74× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,938.6 | 1,803.5 | 2.74× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 408,766.7 | 149,233.3 | 2.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 28,100.0 | 10,250.0 | 2.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 11,671.4 | 4,257.1 | 2.74× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,494.1 | 1,639.1 | 2.74× faster |
| shape | 3 elements | 242.0 | 88.2 | 2.74× faster |
| integer multiply | 3 elements, int64 | 402.2 | 146.7 | 2.74× faster |
| Output reuse: isfinite | 8 × 3, float64 | 370.2 | 135.0 | 2.74× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 20,342.9 | 7,414.3 | 2.74× faster |
| subtract | 3 elements | 420.1 | 153.0 | 2.75× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,376.5 | 4,505.5 | 2.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,571.4 | 7,485.7 | 2.75× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 571,485.2 | 207,878.5 | 2.75× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,395.3 | 507.0 | 2.75× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,285,980.0 | 467,200.0 | 2.75× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 38,800.0 | 14,087.5 | 2.75× faster |
| minimum | 3 elements | 426.4 | 154.7 | 2.76× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,275,560.0 | 825,140.0 | 2.76× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 568,359.2 | 206,083.8 | 2.76× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,483.3 | 1,625.0 | 2.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 21,014.3 | 7,614.3 | 2.76× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 11,781.0 | 4,266.7 | 2.76× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 38,700.0 | 14,012.5 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,809.8 | 1,740.2 | 2.76× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,333.3 | 4,461.9 | 2.76× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 20,527.3 | 7,418.2 | 2.77× faster |
| atleast 1d | 3 elements | 297.5 | 107.5 | 2.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,710.8 | 2,783.7 | 2.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,692.8 | 2,777.0 | 2.77× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 21,414.3 | 7,728.6 | 2.77× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,822.8 | 1,740.4 | 2.77× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,414.2 | 4,475.8 | 2.77× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 695,809.8 | 250,827.8 | 2.77× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 561,677.7 | 202,438.7 | 2.77× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 582,763.0 | 210,003.2 | 2.78× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,953.2 | 4,306.7 | 2.78× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 21,214.3 | 7,642.9 | 2.78× faster |
| Output reuse: hypot | 8 × 3, float64 | 697.5 | 251.3 | 2.78× faster |
| atleast 1d | 1,024 elements | 298.0 | 107.2 | 2.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 11,842.9 | 4,261.9 | 2.78× faster |
| Output reuse: fabs | 8 × 3, float64 | 391.2 | 140.8 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,325.8 | 476.6 | 2.78× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 688,421.5 | 247,444.5 | 2.78× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,952.4 | 4,295.2 | 2.78× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,720.8 | 1,695.8 | 2.78× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 21,200.0 | 7,614.3 | 2.78× faster |
| Output reuse: isnan | 8 × 3, float64 | 378.7 | 136.0 | 2.78× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,651.5 | 1,670.0 | 2.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 335.2 | 120.3 | 2.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,476.2 | 4,476.2 | 2.79× faster |
| concatenate | 1,024 elements | 1,294.0 | 464.3 | 2.79× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,833.3 | 2,809.5 | 2.79× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 458,540.5 | 164,432.8 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,324.6 | 475.0 | 2.79× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,379.5 | 494.2 | 2.79× faster |
| integer positive | 3 elements, int64 | 369.8 | 132.5 | 2.79× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 8,760.5 | 3,138.5 | 2.79× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,585,820.0 | 1,284,640.0 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.1 | 472.3 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,364.1 | 488.3 | 2.79× faster |
| bincount | 3 elements | 433.7 | 155.3 | 2.79× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,354.2 | 1,558.3 | 2.79× faster |
| atleast 2d | 1,024 elements | 538.3 | 192.5 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,471.5 | 1,597.7 | 2.80× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,854,500.0 | 1,376,460.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,286.3 | 459.0 | 2.80× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,314.3 | 4,390.5 | 2.80× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 618.8 | 220.5 | 2.81× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,161.9 | 4,333.3 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,064.5 | 378.9 | 2.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,819.0 | 4,204.8 | 2.81× faster |
| Output reuse: sign | 8 × 3, float64 | 370.5 | 131.8 | 2.81× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 458,588.3 | 163,065.8 | 2.81× faster |
| bitwise or | 3 elements | 420.3 | 149.5 | 2.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,100.0 | 4,300.0 | 2.81× faster |
| Output reuse: negative | 8 × 3, float64 | 352.8 | 125.3 | 2.82× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,509.2 | 535.8 | 2.82× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.1 | 373.8 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,193.3 | 423.5 | 2.82× faster |
| square | 1,024 elements | 830.7 | 294.8 | 2.82× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,124.6 | 1,817.5 | 2.82× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,731.0 | 2,741.7 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,442.6 | 1,575.0 | 2.82× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 459,150.5 | 162,728.0 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,281.2 | 453.9 | 2.82× faster |
| Arguments: array dtype | 512 × 3, int64 | 125,255.0 | 44,370.0 | 2.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 374.7 | 132.8 | 2.82× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 8,066.7 | 2,857.1 | 2.82× faster |
| flip | 3 elements | 474.8 | 168.0 | 2.83× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 8,867.0 | 3,137.0 | 2.83× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 22,345.5 | 7,900.0 | 2.83× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,734.0 | 1,320.0 | 2.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,024.2 | 1,775.8 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,438.3 | 1,214.8 | 2.83× faster |
| flip | 1,024 elements | 475.0 | 167.8 | 2.83× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 21,442.9 | 7,571.4 | 2.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,307.5 | 814.5 | 2.83× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,197.5 | 2,540.5 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,774.2 | 2,743.5 | 2.83× faster |
| Output reuse: signbit | 8 × 3, float64 | 369.5 | 130.2 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,340.2 | 471.9 | 2.84× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,419.0 | 4,371.4 | 2.84× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,923.8 | 4,195.2 | 2.84× faster |
| Output reuse: invert | 8 × 3, int64 | 370.3 | 130.2 | 2.84× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,845.8 | 1,704.2 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,550.0 | 1,600.0 | 2.84× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,858.3 | 1,708.3 | 2.84× faster |
| Output reuse: abs | 8 × 3, float64 | 345.0 | 121.3 | 2.85× faster |
| positive | 3 elements | 387.1 | 136.0 | 2.85× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,217.5 | 1,833.3 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,350.0 | 474.2 | 2.85× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,572,440.0 | 1,254,900.0 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,989.1 | 1,751.6 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 734.4 | 257.8 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,046.1 | 367.2 | 2.85× faster |
| Output reuse: rint | 8 × 3, float64 | 354.0 | 124.3 | 2.85× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,250,300.0 | 438,660.0 | 2.85× faster |
| nonzero | 1,024 elements | 4,590.8 | 1,609.3 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 735.9 | 257.8 | 2.85× faster |
| normalize | 1,024 elements | 2,973.8 | 1,041.6 | 2.86× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 79,617.7 | 27,870.5 | 2.86× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,742.0 | 2,709.7 | 2.86× faster |
| Array method: copy | 1,024 elements | 502.2 | 175.7 | 2.86× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 8,233.3 | 2,881.0 | 2.86× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,166.2 | 3,207.2 | 2.86× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 317.2 | 110.9 | 2.86× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,850.8 | 996.9 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,294.5 | 452.3 | 2.86× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 988.3 | 345.3 | 2.86× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,656.1 | 1,626.3 | 2.86× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 5,147.4 | 1,796.5 | 2.87× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,670.2 | 1,629.8 | 2.87× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 991.8 | 346.1 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,340.6 | 1,164.8 | 2.87× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 8,276.2 | 2,885.7 | 2.87× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,111.3 | 2,478.7 | 2.87× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,066.2 | 2,114.0 | 2.87× faster |
| floor | 3 elements | 386.8 | 134.8 | 2.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,946.5 | 678.1 | 2.87× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 8,209.5 | 2,857.1 | 2.87× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,042.9 | 4,190.5 | 2.87× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,547.5 | 2,623.0 | 2.88× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 29,300.0 | 10,175.0 | 2.88× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 6,110.0 | 2,120.0 | 2.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,104.8 | 4,200.0 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,888.5 | 3,428.8 | 2.88× faster |
| ceil | 1,024 elements | 737.7 | 255.8 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 22,045.5 | 7,627.3 | 2.89× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,867,600.0 | 1,337,480.0 | 2.89× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,382.2 | 478.0 | 2.89× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,803.2 | 3,389.3 | 2.89× faster |
| Output reuse: add | 512 × 3, float64 | 954.7 | 330.0 | 2.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,214.5 | 419.5 | 2.89× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,312.3 | 798.5 | 2.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.4 | 656.2 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,594.9 | 1,586.3 | 2.90× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 8,566.7 | 2,957.1 | 2.90× faster |
| linalg.norm | 1,024 elements | 1,368.2 | 471.8 | 2.90× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,003.5 | 3,447.5 | 2.90× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,619.0 | 4,347.6 | 2.90× faster |
| Output reuse: take | 512 × 3, float64 | 5,965.3 | 2,054.8 | 2.90× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 10,137.5 | 3,490.0 | 2.90× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,149.2 | 2,460.0 | 2.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,214.8 | 418.0 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,033.2 | 355.5 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,303.9 | 448.4 | 2.91× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,530.0 | 870.0 | 2.91× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 550.0 | 2.91× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,106.7 | 2,440.2 | 2.91× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,672.7 | 7,781.8 | 2.91× faster |
| Contour: isfinite all | 2,048 elements | 1,776.3 | 609.3 | 2.92× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 8,371.4 | 2,871.4 | 2.92× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,945.8 | 1,695.8 | 2.92× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 843,640.0 | 289,260.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 13,844.5 | 4,745.5 | 2.92× faster |
| subtract | 1,024 elements | 773.8 | 265.1 | 2.92× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,806.5 | 14,665.8 | 2.92× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 27,640.0 | 9,469.5 | 2.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.9 | 411.7 | 2.92× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,917,680.0 | 1,337,840.0 | 2.93× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,422.0 | 485.5 | 2.93× faster |
| multiply | 1,024 elements | 805.8 | 275.1 | 2.93× faster |
| operator.floordiv | 3 elements | 488.9 | 166.8 | 2.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 996.1 | 339.8 | 2.93× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 82,752.5 | 28,223.5 | 2.93× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,065.2 | 363.3 | 2.93× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,922,520.0 | 1,337,460.0 | 2.93× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,463.6 | 7,654.5 | 2.93× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,270.2 | 432.8 | 2.94× faster |
| squared distance | 1,024 elements | 1,727.8 | 588.3 | 2.94× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 957,100.0 | 325,900.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,350.0 | 800.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,010.5 | 343.7 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,234.8 | 1,100.0 | 2.94× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 399,840.0 | 135,960.0 | 2.94× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,240.8 | 2,462.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 46,285.7 | 15,728.0 | 2.94× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,154.3 | 392.2 | 2.94× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.9 | 367.2 | 2.94× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 14,383.3 | 4,883.3 | 2.95× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,680.5 | 2,947.0 | 2.95× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 14,433.3 | 4,900.0 | 2.95× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 340.6 | 115.6 | 2.95× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,960.0 | 1,344.0 | 2.95× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,009.0 | 342.2 | 2.95× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 398,960.0 | 135,280.0 | 2.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 363.5 | 123.3 | 2.95× faster |
| Array method: prod | 3 elements | 747.5 | 253.3 | 2.95× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,947,100.0 | 659,660.0 | 2.95× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,007.8 | 341.4 | 2.95× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,088.0 | 1,046.0 | 2.95× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,703.5 | 1,593.0 | 2.95× faster |
| invert | 3 elements | 377.0 | 127.7 | 2.95× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 8,647.6 | 2,928.6 | 2.95× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 743.2 | 251.5 | 2.96× faster |
| integer abs | 3 elements, int64 | 368.3 | 124.6 | 2.96× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,750.0 | 4,650.0 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,319.1 | 446.1 | 2.96× faster |
| trunc | 1,024 elements | 844.7 | 285.5 | 2.96× faster |
| divmod | 3 elements | 1,115.7 | 377.0 | 2.96× faster |
| integer absolute | 3 elements, int64 | 370.2 | 125.0 | 2.96× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,101,200.0 | 1,722,700.0 | 2.96× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,416.3 | 478.2 | 2.96× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 14,116.7 | 4,766.7 | 2.96× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,781.0 | 2,964.0 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,480.9 | 1,511.7 | 2.96× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,131.8 | 381.7 | 2.96× faster |
| frombuffer.offset | 3 elements | 538.5 | 181.5 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,343.0 | 452.3 | 2.97× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,009.0 | 339.8 | 2.97× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,090.0 | 9,460.0 | 2.97× faster |
| Output reuse: floor | 8 × 3, float64 | 373.0 | 125.5 | 2.97× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 972,733.3 | 327,200.0 | 2.97× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 806,540.0 | 271,120.0 | 2.97× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 14,533.3 | 4,883.3 | 2.98× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,433.8 | 481.5 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,251.6 | 1,427.7 | 2.98× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,650.0 | 4,583.3 | 2.98× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 34,550.0 | 11,600.0 | 2.98× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,736.0 | 2,596.7 | 2.98× faster |
| random.randint | 1,024 elements | 11,996.7 | 4,019.0 | 2.99× faster |
| sign | 3 elements | 387.2 | 129.7 | 2.99× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 14,683.3 | 4,916.7 | 2.99× faster |
| sqrt | 3 elements | 391.1 | 130.8 | 2.99× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 5,036.8 | 1,684.2 | 2.99× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,016.0 | 1,008.0 | 2.99× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,485.8 | 3,503.2 | 2.99× faster |
| bitwise not | 3 elements | 380.5 | 127.0 | 3.00× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,710.5 | 1,571.9 | 3.00× faster |
| floor | 1,024 elements | 720.9 | 240.4 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 328.1 | 109.4 | 3.00× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,570.5 | 7,190.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,268.0 | 1,422.3 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,291.8 | 430.5 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,244.1 | 1,080.9 | 3.00× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 114,666.7 | 38,200.0 | 3.00× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,784.6 | 926.2 | 3.01× faster |
| integer negative | 3 elements, int64 | 371.3 | 123.5 | 3.01× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,081.6 | 359.4 | 3.01× faster |
| bitwise invert | 3 elements | 383.6 | 127.3 | 3.01× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,164,380.0 | 1,712,460.0 | 3.02× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 811.8 | 269.0 | 3.02× faster |
| logical not | 3 elements | 382.9 | 126.9 | 3.02× faster |
| frombuffer.offset | 1,024 elements | 544.2 | 180.3 | 3.02× faster |
| Output reuse: sign | 512 × 3, float64 | 1,477.5 | 489.3 | 3.02× faster |
| operator.divmod | 3 elements | 1,142.6 | 377.5 | 3.03× faster |
| Array method: sum | 1,024 elements | 928.1 | 306.5 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,400.0 | 3,100.0 | 3.03× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 202,175,516.7 | 66,615,500.0 | 3.03× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,051.5 | 1,334.3 | 3.04× faster |
| ceil | 3 elements | 400.4 | 131.7 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,392.6 | 457.8 | 3.04× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,022.0 | 992.0 | 3.05× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,972.0 | 1,303.7 | 3.05× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,736.0 | 9,746.0 | 3.05× faster |
| integer divmod | 3 elements, int64 | 1,054.4 | 345.1 | 3.06× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,783.1 | 910.8 | 3.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,193.7 | 390.6 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,334.8 | 436.7 | 3.06× faster |
| absolute | 3 elements | 425.4 | 139.2 | 3.06× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,789.6 | 585.4 | 3.06× faster |
| 2D vector absolute value | pre-existing rows | 377.4 | 123.4 | 3.06× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,316.4 | 430.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,092.5 | 4,602.5 | 3.06× faster |
| 3D vector absolute value | pre-existing rows | 376.5 | 122.9 | 3.06× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 657.5 | 214.5 | 3.07× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 14,816.7 | 4,833.3 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| atleast 2d | 3 elements | 591.3 | 192.8 | 3.07× faster |
| Arguments: sort axis | 512 × 3, float64 | 32,195.0 | 10,495.0 | 3.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,315.2 | 428.5 | 3.07× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 117,600.0 | 38,300.0 | 3.07× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 34,850.0 | 11,337.5 | 3.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,837.3 | 597.0 | 3.08× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 100,038.5 | 32,504.0 | 3.08× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,546,940.0 | 827,260.0 | 3.08× faster |
| add | 1,024 elements | 791.0 | 256.9 | 3.08× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 5,187.7 | 1,684.2 | 3.08× faster |
| negative | 3 elements | 390.6 | 126.7 | 3.08× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,328.1 | 430.5 | 3.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.2 | 351.6 | 3.09× faster |
| Output reuse: subtract | 512 × 3, float64 | 968.8 | 313.7 | 3.09× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,100.0 | 3.09× faster |
| squeeze | 1 × 3 | 395.0 | 127.8 | 3.09× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 9,535.0 | 3,080.0 | 3.10× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,702.0 | 872.5 | 3.10× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 570.0 | 184.0 | 3.10× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,319.9 | 425.8 | 3.10× faster |
| round.decimals | 3 elements | 2,698.0 | 870.2 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,042.6 | 335.9 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,062.1 | 342.2 | 3.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,361.7 | 438.3 | 3.11× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,346.4 | 433.0 | 3.11× faster |
| integer equal | 3 elements, int64 | 400.7 | 128.7 | 3.11× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,671,420.0 | 858,300.0 | 3.11× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,263.5 | 63,557.5 | 3.12× faster |
| integer greater | 3 elements, int64 | 406.0 | 130.2 | 3.12× faster |
| around.decimals | 3 elements | 2,699.3 | 865.0 | 3.12× faster |
| Output reuse: multiply | 512 × 3, float64 | 992.5 | 318.0 | 3.12× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,945.3 | 1,262.3 | 3.13× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,730.8 | 1,192.0 | 3.13× faster |
| Output reuse: ceil | 8 × 3, float64 | 386.8 | 123.5 | 3.13× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,006.6 | 320.7 | 3.14× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 572.0 | 182.0 | 3.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,091.4 | 346.9 | 3.15× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,815.0 | 2,165.0 | 3.15× faster |
| diagonal | 32 × 32 | 736.0 | 233.8 | 3.15× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,693.8 | 855.4 | 3.15× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 992,420.0 | 315,040.0 | 3.15× faster |
| integer less | 3 elements, int64 | 405.7 | 128.8 | 3.15× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 10,206.0 | 3,239.5 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,056.3 | 335.2 | 3.15× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,258.2 | 399.2 | 3.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,205.0 | 9,570.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,033.6 | 327.3 | 3.16× faster |
| abs | 3 elements | 440.5 | 139.5 | 3.16× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 30,382.2 | 9,620.0 | 3.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,485.0 | 1,420.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,058.6 | 335.2 | 3.16× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 29,030.0 | 9,165.0 | 3.17× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,985.0 | 9,150.0 | 3.17× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,866.2 | 904.6 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,364.1 | 430.5 | 3.17× faster |
| divmod | 1,024 elements | 13,865.0 | 4,375.4 | 3.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 119,700.0 | 37,766.7 | 3.17× faster |
| integer not equal | 3 elements, int64 | 403.1 | 127.1 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,347.7 | 425.0 | 3.17× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 9,890.5 | 3,119.0 | 3.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 927,062.0 | 292,320.0 | 3.17× faster |
| fliplr | 3 elements | 415.5 | 131.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,021.1 | 321.9 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,064.5 | 335.2 | 3.18× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,002.0 | 945.0 | 3.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 840.0 | 264.4 | 3.18× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 908,583.5 | 285,686.2 | 3.18× faster |
| diagonal | 1 × 3 | 742.8 | 233.5 | 3.18× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,031.0 | 1,581.5 | 3.18× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,772.3 | 870.8 | 3.18× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,724.6 | 855.4 | 3.19× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 11,389.5 | 3,573.0 | 3.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,621.9 | 1,134.8 | 3.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,910.5 | 4,358.2 | 3.19× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,902.0 | 909.0 | 3.19× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,640.0 | 1,140.0 | 3.19× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 121,533.3 | 38,033.3 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,026.6 | 321.1 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,027.3 | 321.1 | 3.20× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| integer less equal | 3 elements, int64 | 411.6 | 128.6 | 3.20× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,108.0 | 971.0 | 3.20× faster |
| less | 3 elements | 420.8 | 131.3 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,066.4 | 332.8 | 3.20× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,844.6 | 887.7 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,024.2 | 319.5 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,816.9 | 878.5 | 3.21× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 21,090.9 | 6,572.7 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,978.5 | 927.7 | 3.21× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,110.0 | 1,280.0 | 3.21× faster |
| integer greater equal | 3 elements, int64 | 420.3 | 130.9 | 3.21× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,700.0 | 529.2 | 3.21× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 10,351.0 | 3,221.5 | 3.21× faster |
| greater equal | 3 elements | 427.5 | 133.0 | 3.21× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.0 | 327.3 | 3.21× faster |
| greater | 3 elements | 429.6 | 133.7 | 3.21× faster |
| flatnonzero | 1,024 elements | 5,194.2 | 1,615.8 | 3.21× faster |
| 3D vector addition | pre-existing rows | 427.2 | 132.9 | 3.21× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,917.3 | 1,840.0 | 3.22× faster |
| integer negative | 1,024 elements, int64 | 667.3 | 207.5 | 3.22× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,746.2 | 853.8 | 3.22× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,245.5 | 2,563.6 | 3.22× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,190.9 | 2,545.5 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,264.8 | 1,014.5 | 3.22× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 766.0 | 238.0 | 3.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,028.5 | 319.5 | 3.22× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,028,120.0 | 319,400.0 | 3.22× faster |
| less equal | 3 elements | 420.5 | 130.6 | 3.22× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 729,080.0 | 226,160.0 | 3.22× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 16,401.5 | 5,082.0 | 3.23× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,750.8 | 852.3 | 3.23× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,105,940.0 | 342,620.0 | 3.23× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 20,700.0 | 6,409.1 | 3.23× faster |
| not equal | 3 elements | 427.2 | 132.2 | 3.23× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,033.2 | 319.5 | 3.23× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,026.2 | 317.2 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,324.6 | 409.4 | 3.24× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,209.1 | 2,845.5 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,731.2 | 1,461.7 | 3.24× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 178,917.5 | 55,272.8 | 3.24× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,829.2 | 873.8 | 3.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,135.9 | 350.8 | 3.24× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,533.6 | 473.4 | 3.24× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 122,133.3 | 37,700.0 | 3.24× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 122,033.3 | 37,666.7 | 3.24× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,066.0 | 328.9 | 3.24× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,596.9 | 492.3 | 3.24× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,069.5 | 329.7 | 3.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,252.3 | 385.9 | 3.24× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 9,145.5 | 2,818.2 | 3.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,260.5 | 388.3 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,177.0 | 362.5 | 3.25× faster |
| 2D vector component-wise division | pre-existing rows | 432.1 | 133.1 | 3.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,158.0 | 356.5 | 3.25× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,679.2 | 516.7 | 3.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 400.0 | 3.25× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,866.0 | 3,341.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,393.8 | 428.5 | 3.25× faster |
| fliplr | 1,024 elements | 413.3 | 127.0 | 3.25× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,889.2 | 887.7 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.4 | 389.1 | 3.26× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 168,152.2 | 51,647.7 | 3.26× faster |
| 3D vector subtraction | pre-existing rows | 437.1 | 134.3 | 3.26× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 182,301.5 | 55,966.3 | 3.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,473.8 | 452.3 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 361.7 | 111.0 | 3.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,295.3 | 396.9 | 3.26× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,110,260.0 | 340,120.0 | 3.26× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,185.9 | 363.3 | 3.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 644.7 | 197.2 | 3.27× faster |
| equal | 3 elements | 434.6 | 133.0 | 3.27× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 10,027.0 | 3,066.0 | 3.27× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,020,340.0 | 311,340.0 | 3.28× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 770.3 | 235.0 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,334.8 | 1,017.2 | 3.28× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,254.6 | 687.6 | 3.28× faster |
| clip | 1,024 elements | 2,708.2 | 825.9 | 3.28× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,945.5 | 2,727.3 | 3.28× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,572.7 | 2,918.2 | 3.28× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 658.7 | 200.8 | 3.28× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,938.1 | 1,809.5 | 3.28× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 34,912.5 | 10,637.5 | 3.28× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 16,484.0 | 5,019.7 | 3.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 637,217.3 | 194,017.3 | 3.28× faster |
| logical and: int64 / int scalar first | 10,000 elements | 16,693.7 | 5,081.0 | 3.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,157.8 | 352.3 | 3.29× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 7,300.0 | 3.29× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 6,480.0 | 1,970.0 | 3.29× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,952.4 | 1,809.5 | 3.29× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,395.0 | 1,031.5 | 3.29× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,372.7 | 2,845.5 | 3.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 638,371.2 | 193,699.7 | 3.30× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,995.2 | 1,819.0 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,741.0 | 1,134.0 | 3.30× faster |
| Array method: max | 1,024 elements | 878.8 | 266.3 | 3.30× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,412.4 | 427.8 | 3.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,470.3 | 445.3 | 3.30× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 184,732.8 | 55,937.5 | 3.30× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,961.7 | 3,621.8 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.4 | 381.3 | 3.30× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 30,433.0 | 9,210.5 | 3.30× faster |
| Arguments: take clip | 8 × 3, float64 | 1,165.0 | 352.5 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,343.0 | 406.3 | 3.31× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,857.1 | 1,771.4 | 3.31× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,472.7 | 2,863.6 | 3.31× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,693,380.0 | 1,720,180.0 | 3.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,459.8 | 441.0 | 3.31× faster |
| 3D vector component-wise multiplication | pre-existing rows | 434.4 | 131.2 | 3.31× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,481.8 | 2,863.6 | 3.31× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 16,110.0 | 4,861.5 | 3.31× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,772.7 | 5,963.6 | 3.32× faster |
| 2D vector component-wise multiplication | pre-existing rows | 437.7 | 132.0 | 3.32× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 908,647.3 | 273,891.7 | 3.32× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 604.0 | 182.0 | 3.32× faster |
| Array method: min | 1,024 elements | 877.7 | 264.4 | 3.32× faster |
| 3D vector component-wise division | pre-existing rows | 436.1 | 131.4 | 3.32× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 658,980.0 | 198,480.0 | 3.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 1,400.0 | 3.32× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,907.7 | 875.4 | 3.32× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,267.0 | 682.5 | 3.32× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,309.1 | 2,800.0 | 3.32× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,502.0 | 451.7 | 3.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.2 | 378.9 | 3.33× faster |
| logical and: int64 / float scalar first | 10,000 elements | 16,248.0 | 4,881.5 | 3.33× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,490.5 | 1,048.5 | 3.33× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,716,580.0 | 1,716,460.0 | 3.33× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,871.4 | 1,761.9 | 3.33× faster |
| 2D vector addition | pre-existing rows | 436.2 | 130.8 | 3.33× faster |
| bool | scalar 1,024 | 288.0 | 86.2 | 3.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,356.6 | 406.2 | 3.34× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,321.5 | 3,390.2 | 3.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,609.0 | 2,277.8 | 3.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,280.1 | 1,280.9 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,360.2 | 407.0 | 3.34× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,559.6 | 2,261.4 | 3.34× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,127.0 | 1,533.0 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,228.9 | 1,264.5 | 3.34× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,384.0 | 3,398.2 | 3.35× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,342.3 | 699.0 | 3.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.7 | 379.7 | 3.35× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,513.5 | 2,539.5 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,287.1 | 980.5 | 3.35× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,898.5 | 1,162.5 | 3.35× faster |
| integer operator.bitwise and | 3 elements, int64 | 446.1 | 133.0 | 3.35× faster |
| logical and: int64 / float scalar | 10,000 elements | 16,486.8 | 4,913.5 | 3.36× faster |
| unique: return index | 512 elements | 15,880.0 | 4,720.0 | 3.36× faster |
| negative | 1,024 elements | 678.8 | 201.7 | 3.36× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 21,636.4 | 6,427.3 | 3.37× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 4,000.0 | 1,187.5 | 3.37× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,938.1 | 1,761.9 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,348.4 | 400.0 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 3,133.8 | 929.2 | 3.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,596.9 | 473.4 | 3.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,164.8 | 345.3 | 3.37× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,290.9 | 5,718.2 | 3.37× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,144.0 | 931.0 | 3.38× faster |
| operator.right shift | 3 elements | 486.6 | 143.9 | 3.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.2 | 320.3 | 3.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.2 | 377.3 | 3.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,142.8 | 633.2 | 3.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.5 | 418.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| integer operator.subtract | 3 elements, int64 | 454.0 | 134.1 | 3.38× faster |
| bool | scalar 3 | 303.0 | 89.5 | 3.39× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 37,762.5 | 11,150.0 | 3.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,270.0 | 1,260.0 | 3.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 3,070.8 | 904.6 | 3.39× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,339.5 | 3,336.8 | 3.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,650.0 | 485.0 | 3.40× faster |
| where | 3 elements | 877.8 | 258.0 | 3.40× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 46,400.0 | 13,633.3 | 3.40× faster |
| ptp | 1,024 elements | 2,863.2 | 841.3 | 3.40× faster |
| integer operator.add | 3 elements, int64 | 440.7 | 129.5 | 3.40× faster |
| integer operator.multiply | 3 elements, int64 | 452.6 | 132.9 | 3.40× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 6,000.0 | 1,761.9 | 3.41× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,114.8 | 327.3 | 3.41× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,541.5 | 452.3 | 3.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,115.2 | 327.0 | 3.41× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 37,287.5 | 10,925.0 | 3.41× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,960.0 | 8,185.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,387.2 | 3,332.0 | 3.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,591.4 | 465.6 | 3.42× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 475,200.0 | 138,940.0 | 3.42× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 37,500.0 | 10,962.5 | 3.42× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 37,775.0 | 11,037.5 | 3.42× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 6,014.3 | 1,757.1 | 3.42× faster |
| logical and: int64 / int scalar | 10,000 elements | 17,180.5 | 5,018.5 | 3.42× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,714.0 | 1,084.2 | 3.43× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,678.0 | 1,073.3 | 3.43× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 802.0 | 234.0 | 3.43× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,179.5 | 344.0 | 3.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,113.3 | 324.6 | 3.43× faster |
| right shift | 1,024 elements | 1,987.2 | 579.1 | 3.43× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 45,866.7 | 13,366.7 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,627.7 | 474.2 | 3.43× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,558.5 | 453.8 | 3.43× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 159,773.3 | 46,526.7 | 3.43× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 44,433.3 | 12,933.3 | 3.44× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 673,197.2 | 195,794.8 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,582.8 | 1,332.8 | 3.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,516.0 | 440.6 | 3.44× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,136.0 | 911.0 | 3.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 3,336.9 | 969.2 | 3.44× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 45,800.0 | 13,300.0 | 3.44× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 45,800.0 | 13,300.0 | 3.44× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,406.9 | 408.5 | 3.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 456.1 | 132.3 | 3.45× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,896.5 | 6,062.3 | 3.45× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,582.2 | 1,909.5 | 3.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 19,745.5 | 5,718.2 | 3.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 3,050.8 | 883.1 | 3.45× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 47,000.0 | 13,600.0 | 3.46× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 160,360.5 | 46,399.7 | 3.46× faster |
| left shift | 1,024 elements | 1,568.5 | 453.7 | 3.46× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,684.7 | 776.5 | 3.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.1 | 324.2 | 3.46× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,640.0 | 1,341.5 | 3.46× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,494.8 | 3,322.0 | 3.46× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,209.5 | 1,216.5 | 3.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,610.5 | 464.8 | 3.46× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,443.3 | 705.2 | 3.46× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,272.2 | 655.7 | 3.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.2 | 363.3 | 3.47× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 20,381.8 | 5,872.7 | 3.47× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,225.0 | 11,300.0 | 3.47× faster |
| operator.xor | 3 elements | 453.8 | 130.6 | 3.47× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 27,790.9 | 8,000.0 | 3.47× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 26,572.7 | 7,645.5 | 3.48× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 16,614.8 | 4,776.8 | 3.48× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 70,367.0 | 20,227.0 | 3.48× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 29,430.5 | 8,458.0 | 3.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 6,665.0 | 1,915.0 | 3.48× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 541,640.0 | 155,540.0 | 3.48× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 45,633.3 | 13,100.0 | 3.48× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 27,018.2 | 7,754.5 | 3.48× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,171.9 | 336.3 | 3.48× faster |
| Arguments: repeat counts | 8 × 3, float64 | 1,000.2 | 287.0 | 3.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.0 | 355.9 | 3.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,638.5 | 1,329.2 | 3.49× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 19,954.5 | 5,718.2 | 3.49× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.5 | 346.9 | 3.49× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 3,318.5 | 950.8 | 3.49× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 20,381.8 | 5,836.4 | 3.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,231.3 | 352.3 | 3.49× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 70,308.0 | 20,092.5 | 3.50× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,167.0 | 905.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,325.0 | 950.0 | 3.50× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 2,450.0 | 700.0 | 3.50× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 548,716.0 | 156,662.0 | 3.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 635.8 | 181.5 | 3.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,064.8 | 303.9 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,607.4 | 458.6 | 3.51× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,800.0 | 11,062.5 | 3.51× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 59,303,816.7 | 16,884,666.7 | 3.51× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,734.8 | 1,063.2 | 3.51× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,957.5 | 4,824.5 | 3.51× faster |
| array equal | 1,024 elements | 2,350.0 | 668.5 | 3.52× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.8 | 305.5 | 3.52× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,071.1 | 304.7 | 3.52× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,234.3 | 2,057.7 | 3.52× faster |
| integer operator.invert | 3 elements, int64 | 405.9 | 115.5 | 3.52× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 46,066.7 | 13,100.0 | 3.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,239.8 | 352.3 | 3.52× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 714.8 | 203.1 | 3.52× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,410.0 | 400.0 | 3.52× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 75,483.5 | 21,390.2 | 3.53× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 672,325.5 | 190,497.7 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 1,600.0 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,283.2 | 1,212.9 | 3.53× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 37,000.0 | 10,475.0 | 3.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.4 | 1,213.3 | 3.54× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 485,940.0 | 137,300.0 | 3.54× faster |
| operator.right shift | 1,024 elements | 1,909.2 | 539.4 | 3.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,081.6 | 305.5 | 3.54× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,344.0 | 944.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,770.2 | 2,191.2 | 3.55× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 26,990.9 | 7,609.1 | 3.55× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,279.0 | 924.0 | 3.55× faster |
| integer operator.positive | 3 elements, int64 | 408.4 | 115.1 | 3.55× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,511.5 | 988.0 | 3.55× faster |
| integer operator.absolute | 3 elements, int64 | 408.4 | 114.8 | 3.56× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 3,403.0 | 956.0 | 3.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,340.0 | 1,500.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 848.0 | 238.0 | 3.56× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 557,204.0 | 156,306.0 | 3.56× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 552,270.0 | 154,900.0 | 3.57× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,311.5 | 3,172.0 | 3.57× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 856.0 | 240.0 | 3.57× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 702.3 | 196.9 | 3.57× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 2,013.8 | 564.0 | 3.57× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,463.3 | 969.7 | 3.57× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 47,854.0 | 13,399.5 | 3.57× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,750.0 | 1,050.0 | 3.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,769.5 | 495.3 | 3.57× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 3,170.8 | 887.5 | 3.57× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 56,680.5 | 15,861.5 | 3.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,155.1 | 323.0 | 3.58× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 4,031.5 | 1,127.5 | 3.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,761.5 | 1,330.8 | 3.58× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 255,440.0 | 71,380.0 | 3.58× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 710.2 | 198.4 | 3.58× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 900,499.7 | 251,608.2 | 3.58× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 3,375.5 | 943.0 | 3.58× faster |
| rollaxis | 1 × 3 | 711.5 | 198.5 | 3.58× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,406.7 | 950.0 | 3.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,244.1 | 346.9 | 3.59× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,235.8 | 344.5 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,565.2 | 993.8 | 3.59× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.7 | 298.4 | 3.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,796.9 | 1,336.9 | 3.59× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,035.5 | 1,402.7 | 3.59× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 718.8 | 200.0 | 3.59× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 256,540.0 | 71,380.0 | 3.59× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 3,398.5 | 945.0 | 3.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,247.7 | 346.9 | 3.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,755.0 | 1,600.0 | 3.60× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 582,195.0 | 161,823.5 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,000.0 | 2,500.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,323.7 | 645.4 | 3.60× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 29,648.5 | 8,232.0 | 3.60× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,745.0 | 2,150.0 | 3.60× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,064.6 | 850.0 | 3.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,515.6 | 420.3 | 3.61× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.6 | 334.4 | 3.61× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 3,412.0 | 945.0 | 3.61× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 582,794.7 | 161,373.0 | 3.61× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,529.7 | 423.4 | 3.61× faster |
| 2D vector subtraction | pre-existing rows | 484.4 | 134.1 | 3.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.3 | 303.1 | 3.61× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,297.0 | 3,403.0 | 3.61× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,815.8 | 778.9 | 3.61× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,148.0 | 3,083.0 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,519.1 | 973.0 | 3.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,291.4 | 357.0 | 3.62× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 723.4 | 200.0 | 3.62× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,127.3 | 863.6 | 3.62× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 57,667.0 | 15,911.5 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| random.rand | 3 elements | 691.5 | 190.7 | 3.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,203.9 | 332.0 | 3.63× faster |
| operator.divmod | 1,024 elements | 8,830.2 | 2,434.6 | 3.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,102.7 | 303.9 | 3.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.3 | 333.6 | 3.63× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 886.0 | 244.0 | 3.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,285.2 | 353.9 | 3.63× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 726.6 | 200.0 | 3.63× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 39,206.0 | 10,791.0 | 3.63× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,104.7 | 303.9 | 3.63× faster |
| cumsum | 1,024 elements | 3,895.7 | 1,071.5 | 3.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,463.3 | 952.3 | 3.64× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 182,380.0 | 50,120.0 | 3.64× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,742.1 | 1,028.1 | 3.64× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 583,602.2 | 160,325.2 | 3.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 895,461.7 | 245,795.8 | 3.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,146.2 | 1,412.3 | 3.64× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 514,820.0 | 141,280.0 | 3.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,107.8 | 303.9 | 3.65× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 3,022.9 | 829.2 | 3.65× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 65,208.0 | 17,878.5 | 3.65× faster |
| Contour: column slice add | 40 × 2, float64 | 987.5 | 270.5 | 3.65× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,100.0 | 6,600.1 | 3.65× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 3,089.6 | 845.8 | 3.65× faster |
| rollaxis | 16 × 64 | 713.2 | 195.2 | 3.65× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 584,056.7 | 159,811.5 | 3.65× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 3,085.4 | 843.7 | 3.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,274.2 | 348.4 | 3.66× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,687.5 | 10,850.0 | 3.66× faster |
| Array protocol: reversed | 1,024 int64 elements | 29,608.0 | 8,092.9 | 3.66× faster |
| integer operator.negative | 1,024 elements, int64 | 699.5 | 191.1 | 3.66× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 3,097.9 | 845.8 | 3.66× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,563.6 | 972.7 | 3.66× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,326.8 | 635.1 | 3.66× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,440.7 | 1,484.2 | 3.67× faster |
| integer operator.negative | 3 elements, int64 | 408.5 | 111.4 | 3.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.5 | 351.6 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,485.2 | 950.0 | 3.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 510,760.0 | 139,140.0 | 3.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,133.8 | 1,398.5 | 3.67× faster |
| intp | scalar 3 | 321.2 | 87.5 | 3.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 4,932.3 | 1,343.1 | 3.67× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,328.9 | 634.0 | 3.67× faster |
| broadcast arrays | 1,024 elements | 1,379.5 | 375.5 | 3.67× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 58,627.8 | 15,958.0 | 3.67× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 10,476.0 | 2,849.5 | 3.68× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,142,300.0 | 310,680.0 | 3.68× faster |
| sort | 3 elements, non-monotonic | 967.0 | 263.0 | 3.68× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,237.1 | 608.2 | 3.68× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 2,392.8 | 650.0 | 3.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,300.0 | 6,600.0 | 3.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,299.2 | 352.3 | 3.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,632.0 | 442.2 | 3.69× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 10,470.0 | 2,836.5 | 3.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,112.1 | 300.8 | 3.70× faster |
| Output reuse: all | 512 × 3, float64 | 9,260.5 | 2,503.3 | 3.70× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,571.0 | 10,418.0 | 3.70× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,321,700.0 | 897,133.3 | 3.70× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,633.3 | 981.3 | 3.70× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,302.1 | 621.6 | 3.70× faster |
| ix | 1,024 elements | 2,132.9 | 575.6 | 3.71× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 8,282.5 | 2,235.1 | 3.71× faster |
| abs | 1,024 elements | 823.2 | 222.0 | 3.71× faster |
| Array method: all | 1,024 elements | 2,094.2 | 564.7 | 3.71× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 8,307.0 | 2,235.1 | 3.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 4,952.3 | 1,332.3 | 3.72× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,758.3 | 472.9 | 3.72× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,287.7 | 884.2 | 3.72× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 4,594.5 | 1,235.5 | 3.72× faster |
| Output reuse: maximum | 8 × 3, float64 | 605.5 | 162.7 | 3.72× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,108.6 | 297.7 | 3.72× faster |
| argmax | 1,024 elements | 1,319.5 | 354.3 | 3.72× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 3,050.0 | 818.8 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,271.9 | 341.4 | 3.73× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,231.3 | 330.5 | 3.73× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,135.8 | 2,719.8 | 3.73× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,394.8 | 374.2 | 3.73× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 65,935.5 | 17,673.5 | 3.73× faster |
| integer divmod | 1,024 elements, int64 | 8,723.0 | 2,337.8 | 3.73× faster |
| absolute | 1,024 elements | 825.4 | 221.2 | 3.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,560.5 | 417.2 | 3.74× faster |
| broadcast arrays | 3 elements | 1,274.5 | 340.5 | 3.74× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,063,640.0 | 284,160.0 | 3.74× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 365,602.0 | 97,656.0 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,275.8 | 340.6 | 3.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,000.0 | 2,400.0 | 3.75× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,223.2 | 2,725.2 | 3.75× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,220.8 | 858.3 | 3.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,400.0 | 6,500.0 | 3.75× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,446.4 | 651.5 | 3.75× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,139,440.0 | 303,360.0 | 3.76× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.8 | 352.3 | 3.76× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 478,840.0 | 127,420.0 | 3.76× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,045.0 | 810.0 | 3.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,400.0 | 2,500.0 | 3.76× faster |
| diag | 3 elements | 1,156.2 | 307.5 | 3.76× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.2 | 321.1 | 3.76× faster |
| Array protocol: iter | 1,024 int64 elements | 29,629.0 | 7,871.2 | 3.76× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,067,500.0 | 283,320.0 | 3.77× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 416,166.7 | 110,433.3 | 3.77× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,245.5 | 330.5 | 3.77× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 28,376.5 | 7,528.5 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,266.8 | 336.0 | 3.77× faster |
| integer operator.not equal | 3 elements, int64 | 444.9 | 117.8 | 3.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,097.7 | 290.6 | 3.78× faster |
| 2D vector negation | pre-existing rows | 418.6 | 110.8 | 3.78× faster |
| ix | 3 elements | 2,116.2 | 559.9 | 3.78× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,225.5 | 7,201.0 | 3.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,238.3 | 327.3 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,435.5 | 907.0 | 3.79× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.1 | 317.6 | 3.79× faster |
| unique: return counts | 512 elements | 12,930.0 | 3,410.0 | 3.79× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 168,474.2 | 44,391.5 | 3.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,171.5 | 1,362.5 | 3.80× faster |
| Output reuse: prod | 512 × 3, float64 | 6,430.5 | 1,694.0 | 3.80× faster |
| Output reuse: multiply | 8 × 3, float64 | 581.2 | 153.0 | 3.80× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 47,720.0 | 12,560.0 | 3.80× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,362.9 | 621.7 | 3.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,302.7 | 1,394.5 | 3.80× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 399,220.0 | 104,920.0 | 3.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,630.0 | 690.0 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,456.6 | 905.9 | 3.82× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,708.8 | 971.9 | 3.82× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,351,360.0 | 616,140.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,405.3 | 891.7 | 3.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,143.0 | 299.2 | 3.82× faster |
| integer operator.equal | 3 elements, int64 | 452.6 | 118.5 | 3.82× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 10,314.0 | 2,699.5 | 3.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,684.0 | 440.6 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,461.3 | 905.5 | 3.82× faster |
| integer operator.less | 3 elements, int64 | 451.5 | 118.1 | 3.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.7 | 332.8 | 3.82× faster |
| Output reuse: subtract | 8 × 3, float64 | 587.0 | 153.5 | 3.82× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 168,317.0 | 44,012.2 | 3.82× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,548.4 | 5,632.0 | 3.83× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,340,480.0 | 611,440.0 | 3.83× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 413,400.0 | 107,900.0 | 3.83× faster |
| integer operator.less equal | 3 elements, int64 | 456.5 | 119.1 | 3.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,240.6 | 323.4 | 3.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,700.0 | 6,700.0 | 3.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,253.1 | 326.6 | 3.84× faster |
| operator.left shift | 3 elements | 508.0 | 132.4 | 3.84× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 78,700.0 | 20,500.0 | 3.84× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 365,452.0 | 95,094.0 | 3.84× faster |
| diag | 32 elements | 1,610.5 | 419.0 | 3.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,139.1 | 296.1 | 3.85× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 430,400.0 | 111,766.7 | 3.85× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 9,630.0 | 2,500.0 | 3.85× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 21,764.0 | 5,650.0 | 3.85× faster |
| integer operator.greater equal | 3 elements, int64 | 462.6 | 120.1 | 3.85× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,161.2 | 2,637.0 | 3.85× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,278.9 | 850.9 | 3.85× faster |
| int64 | scalar 3 | 322.0 | 83.5 | 3.86× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,165.7 | 2,635.0 | 3.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 613,645.0 | 158,987.2 | 3.86× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,756.5 | 972.5 | 3.86× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,346.4 | 348.5 | 3.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,150.0 | 6,500.0 | 3.87× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 155,820.7 | 40,264.5 | 3.87× faster |
| trace | 1 × 3 | 1,308.3 | 337.7 | 3.87× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,180.0 | 2,625.0 | 3.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.5 | 875.8 | 3.88× faster |
| operator.left shift | 1,024 elements | 1,779.8 | 458.9 | 3.88× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,493.8 | 900.8 | 3.88× faster |
| array equiv | 1,024 elements | 2,604.5 | 671.5 | 3.88× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,570.5 | 920.3 | 3.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,472.3 | 894.9 | 3.88× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,060.5 | 273.3 | 3.88× faster |
| integer operator.greater | 3 elements, int64 | 462.4 | 119.1 | 3.88× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,252,340.0 | 322,520.0 | 3.88× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,502,333.3 | 901,766.7 | 3.88× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,491.4 | 898.4 | 3.89× faster |
| int64 | scalar 1,024 | 324.5 | 83.5 | 3.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,248.0 | 321.1 | 3.89× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,142.7 | 1,580.0 | 3.89× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,557.3 | 3,487.0 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,221.8 | 1,342.2 | 3.89× faster |
| Output reuse: fmax | 8 × 3, float64 | 637.2 | 163.8 | 3.89× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 615,802.3 | 158,111.0 | 3.89× faster |
| Output reuse: any | 512 × 3, float64 | 8,909.8 | 2,286.7 | 3.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.7 | 332.0 | 3.90× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,162.5 | 1,581.5 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 900.1 | 230.9 | 3.90× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,462.5 | 887.5 | 3.90× faster |
| Arguments: argsort axis | 512 × 3, float64 | 38,590.0 | 9,885.0 | 3.90× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,220.5 | 3,386.0 | 3.90× faster |
| distance | 1,024 elements | 2,644.5 | 676.6 | 3.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 36,482.0 | 9,327.0 | 3.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 671,420.0 | 171,640.0 | 3.91× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 2,087.0 | 533.5 | 3.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.8 | 963.3 | 3.91× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 23,506.2 | 6,006.3 | 3.91× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,449.6 | 370.3 | 3.91× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,467.5 | 2,162.5 | 3.92× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,057.2 | 270.0 | 3.92× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,519,740.0 | 642,960.0 | 3.92× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,187.8 | 2,089.3 | 3.92× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 36,643.5 | 9,348.5 | 3.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,719.5 | 1,969.0 | 3.92× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 155,139.7 | 39,538.2 | 3.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.7 | 323.8 | 3.93× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,024.0 | 1,532.5 | 3.93× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 78,900.0 | 20,066.7 | 3.93× faster |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | 225,000.0 | 57,220.0 | 3.93× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.1 | 333.6 | 3.93× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 635,378.8 | 161,525.3 | 3.93× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,551.5 | 3,444.8 | 3.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,510.0 | 3,180.0 | 3.93× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,220.0 | 310.0 | 3.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,650.0 | 5,500.0 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,450.0 | 2,400.0 | 3.94× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 11,633.3 | 2,952.4 | 3.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,363.3 | 1,360.5 | 3.94× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,046.5 | 1,533.0 | 3.94× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 498,640.0 | 126,400.0 | 3.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,289.1 | 326.6 | 3.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,098.4 | 5,598.0 | 3.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,181.6 | 1,058.6 | 3.95× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,963.0 | 750.0 | 3.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,530.5 | 4,181.6 | 3.95× faster |
| integer add | 1,024 elements, int64 | 1,045.9 | 264.5 | 3.95× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,134,385.8 | 286,712.0 | 3.96× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 79,166.7 | 20,000.0 | 3.96× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,445,740.0 | 1,375,720.0 | 3.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,523.4 | 4,173.0 | 3.96× faster |
| 3D vector unary plus | pre-existing rows | 442.7 | 111.7 | 3.96× faster |
| trace | 32 × 32 | 1,366.2 | 344.8 | 3.96× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.4 | 308.6 | 3.96× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 76,933.3 | 19,400.0 | 3.97× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 21,764.0 | 5,486.0 | 3.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,510.9 | 1,389.1 | 3.97× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 12,344.5 | 3,109.5 | 3.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,464.8 | 872.7 | 3.97× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 636,972.0 | 160,400.0 | 3.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,505.9 | 882.8 | 3.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 921.2 | 231.8 | 3.97× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,040.0 | 765.0 | 3.97× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 11,733.3 | 2,952.4 | 3.97× faster |
| 2D vector cross product | pre-existing rows | 452.7 | 113.9 | 3.97× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,180.0 | 800.0 | 3.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 627,438.2 | 157,826.3 | 3.98× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,295.3 | 325.8 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 916.5 | 230.5 | 3.98× faster |
| 2D vector unary plus | pre-existing rows | 438.7 | 110.2 | 3.98× faster |
| Output reuse: divide | 8 × 3, float64 | 617.0 | 155.0 | 3.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.1 | 327.3 | 3.98× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 79,233.3 | 19,900.0 | 3.98× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 35,137.5 | 8,825.0 | 3.98× faster |
| Arguments: unravel index order | 512 coordinates, F order | 12,395.0 | 3,110.0 | 3.99× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,563,460.0 | 643,080.0 | 3.99× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 79,866.7 | 20,033.3 | 3.99× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,142.0 | 788.0 | 3.99× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 21,508.0 | 5,380.0 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 2,900.0 | 4.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,200.0 | 5,550.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: searchsorted right | 512 elements | 1,080.0 | 270.0 | 4.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 666.5 | 166.5 | 4.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.8 | 328.9 | 4.00× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 3,079.0 | 769.0 | 4.00× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 2,176.5 | 543.5 | 4.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.0 | 307.4 | 4.01× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.1 | 327.3 | 4.01× faster |
| 2D vector addition | indexed row, tuple as right operand | 915.4 | 228.4 | 4.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,250.0 | 5,300.0 | 4.01× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 346,272.0 | 86,364.0 | 4.01× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,580.3 | 643.0 | 4.01× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,539.8 | 1,629.5 | 4.01× faster |
| copy | 3 elements | 574.5 | 143.0 | 4.02× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 573,400.0 | 142,560.0 | 4.02× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,086.0 | 767.0 | 4.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,095.2 | 3,004.8 | 4.03× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,157.4 | 287.5 | 4.03× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 63,384.5 | 15,741.7 | 4.03× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,135.5 | 282.0 | 4.03× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,157.0 | 784.0 | 4.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,525.8 | 875.4 | 4.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,777.8 | 2,674.7 | 4.03× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.2 | 304.3 | 4.03× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 28,909.5 | 7,170.0 | 4.03× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,639.5 | 3,382.5 | 4.03× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,208.0 | 1,538.7 | 4.03× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 349,612.0 | 86,622.0 | 4.04× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 350,796.0 | 86,912.0 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 934.5 | 231.5 | 4.04× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,221.1 | 302.3 | 4.04× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 11,809.5 | 2,923.8 | 4.04× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,516,333.3 | 870,133.3 | 4.04× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 7,368.4 | 1,822.8 | 4.04× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,866.7 | 956.1 | 4.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,310.0 | 1,560.0 | 4.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,812.0 | 2,672.7 | 4.05× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,297.0 | 815.0 | 4.05× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,252.4 | 3,028.6 | 4.05× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 8,095.0 | 2,000.0 | 4.05× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,414,360.0 | 1,337,500.0 | 4.05× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 3,041.0 | 751.0 | 4.05× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 11,881.0 | 2,933.3 | 4.05× faster |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | 227,700.0 | 56,180.0 | 4.05× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 968.4 | 238.9 | 4.05× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,887.5 | 2,192.5 | 4.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,137.9 | 1,018.8 | 4.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,910.0 | 470.0 | 4.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,712.5 | 912.9 | 4.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,245.8 | 2,765.2 | 4.07× faster |
| Contour: assign row | 40 × 2, float64 | 289.0 | 71.0 | 4.07× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,513.7 | 617.5 | 4.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,256.6 | 308.6 | 4.07× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 27,650.0 | 6,787.5 | 4.07× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 21,816.0 | 5,354.0 | 4.07× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,285.0 | 806.0 | 4.08× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 2,115.5 | 519.0 | 4.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 955.9 | 234.4 | 4.08× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 27,737.5 | 6,800.0 | 4.08× faster |
| bitwise xor | 1,024 elements | 1,103.3 | 270.1 | 4.09× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 778,280.0 | 190,200.0 | 4.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,755.5 | 1,162.1 | 4.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 28,550.0 | 6,975.0 | 4.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,635,960.0 | 888,100.0 | 4.09× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,280.5 | 2,754.0 | 4.10× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,333.0 | 813.0 | 4.10× faster |
| Array protocol: iter | 3 int64 elements | 589.4 | 143.8 | 4.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,893.0 | 5,339.8 | 4.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,009.5 | 2,928.6 | 4.10× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 27,837.5 | 6,787.5 | 4.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 934.8 | 227.9 | 4.10× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 180,160.0 | 43,900.0 | 4.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,182.0 | 1,018.8 | 4.11× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 28,337.5 | 6,900.0 | 4.11× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,242.9 | 2,981.0 | 4.11× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,562.3 | 2,084.0 | 4.11× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,413,566.7 | 830,700.0 | 4.11× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 1,020,542.0 | 248,344.0 | 4.11× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 234,173.5 | 56,927.5 | 4.11× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 704,360.0 | 171,220.0 | 4.11× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 81,733.3 | 19,866.7 | 4.11× faster |
| 3D vector negation | pre-existing rows | 456.2 | 110.9 | 4.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,566.0 | 5,239.8 | 4.12× faster |
| Array protocol: contains | 1,024 int64 elements | 2,150.7 | 522.4 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 963.3 | 233.9 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 955.7 | 232.0 | 4.12× faster |
| Output reuse: add | 8 × 3, float64 | 648.0 | 157.3 | 4.12× faster |
| Output reuse: copysign | 8 × 3, float64 | 658.8 | 159.7 | 4.12× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 773,380.0 | 187,486.0 | 4.13× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,122.2 | 7,542.2 | 4.13× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 794,272.0 | 192,400.0 | 4.13× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 28,037.5 | 6,787.5 | 4.13× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 414,100.0 | 100,220.0 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,578.9 | 5,222.3 | 4.13× faster |
| 3D vector addition | indexed row, tuple as left operand | 972.4 | 235.3 | 4.13× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,134.8 | 274.5 | 4.13× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 1,026,396.0 | 248,266.0 | 4.13× faster |
| Arguments: full dtype | 8 × 3, int64 | 991.5 | 239.7 | 4.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,100.0 | 4.14× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,333.3 | 2,739.7 | 4.14× faster |
| Arguments: full like array fill | 8 × 3, float64 | 970.3 | 234.5 | 4.14× faster |
| Arguments: searchsorted right | 8 elements | 1,043.0 | 252.0 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,350.0 | 5,400.0 | 4.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,770.2 | 2,117.7 | 4.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 2,053.5 | 495.0 | 4.15× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,285.2 | 1,515.0 | 4.15× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,128,030.5 | 271,735.0 | 4.15× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 153,745.7 | 37,033.0 | 4.15× faster |
| bitwise and | 1,024 elements | 1,098.9 | 264.6 | 4.15× faster |
| bitwise or | 1,024 elements | 1,146.7 | 276.0 | 4.16× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,988,400.0 | 1,199,780.0 | 4.16× faster |
| sign | 1,024 elements | 1,525.0 | 366.6 | 4.16× faster |
| Output reuse: invert | 512 × 3, int64 | 1,142.3 | 274.5 | 4.16× faster |
| Contour: multiply row | 31 × 3, float64 | 1,282.0 | 308.0 | 4.16× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 27,840.0 | 6,688.5 | 4.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,626.0 | 1,351.5 | 4.16× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,985,740.0 | 1,197,420.0 | 4.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 81,200.0 | 19,500.0 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Output reuse: round | 512 × 3, float64 | 1,658.3 | 397.7 | 4.17× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 37,533.3 | 9,000.0 | 4.17× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 2,131.5 | 510.5 | 4.18× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 357,356.0 | 85,574.5 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,909.4 | 5,243.4 | 4.18× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 356,733.5 | 85,332.2 | 4.18× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 2,091.5 | 500.0 | 4.18× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 14,272.5 | 3,410.0 | 4.19× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,336.0 | 797.0 | 4.19× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 358,907.2 | 85,738.5 | 4.19× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 357,520.0 | 85,333.3 | 4.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 917.8 | 219.0 | 4.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,228.7 | 2,679.3 | 4.19× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 29,037.5 | 6,925.0 | 4.19× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 1,022,276.0 | 243,636.0 | 4.20× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,563.5 | 849.0 | 4.20× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,421.5 | 815.0 | 4.20× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.8 | 242.8 | 4.20× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 37,162.5 | 8,837.5 | 4.21× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 1,021,216.0 | 242,762.0 | 4.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,748.7 | 2,079.2 | 4.21× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,243.0 | 6,235.3 | 4.21× faster |
| ptp | 3 elements | 2,341.3 | 556.3 | 4.21× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 23,150.0 | 5,500.0 | 4.21× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,285.7 | 1,968.5 | 4.21× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 1,022,230.0 | 242,744.0 | 4.21× faster |
| Output reuse: greater equal | 8 × 3, float64 | 609.7 | 144.7 | 4.21× faster |
| eye | 32 × 32 | 1,526.0 | 362.2 | 4.21× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,876.7 | 1,393.5 | 4.22× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 1,019,318.0 | 241,494.0 | 4.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,806,100.0 | 427,560.0 | 4.22× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 972.3 | 230.1 | 4.23× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,976.7 | 2,595.2 | 4.23× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 990.0 | 234.0 | 4.23× faster |
| Contour: multiply row | 32 × 3, float64 | 1,309.5 | 309.5 | 4.23× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 28,787.5 | 6,800.0 | 4.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.2 | 314.5 | 4.24× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,007.4 | 4,952.7 | 4.24× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,039.0 | 2,837.5 | 4.24× faster |
| flatnonzero | 3 elements | 1,196.0 | 281.7 | 4.24× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,958.5 | 1,403.3 | 4.25× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 200.0 | 4.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| vecdot | 3 elements | 835.7 | 196.5 | 4.25× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,940.0 | 2,101.5 | 4.25× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,026.0 | 240.7 | 4.26× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 619,355.0 | 145,273.8 | 4.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| argwhere | 1,024 elements | 7,257.8 | 1,698.4 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,741.0 | 1,343.3 | 4.27× faster |
| Output reuse: take | 8 × 3, float64 | 1,860.5 | 434.5 | 4.28× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,674.2 | 2,491.5 | 4.28× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,045.5 | 244.0 | 4.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,801.2 | 2,520.0 | 4.29× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 305,340.0 | 71,220.0 | 4.29× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,384.5 | 3,118.0 | 4.29× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 909,188.5 | 211,666.5 | 4.30× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 737,838.0 | 171,712.0 | 4.30× faster |
| Arguments: interp boundaries | 8 elements | 1,674.7 | 389.8 | 4.30× faster |
| Output reuse: equal | 8 × 3, float64 | 638.3 | 148.5 | 4.30× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,127.0 | 79,356.8 | 4.30× faster |
| Contour: multiply row | 47 × 2, float64 | 1,352.0 | 314.5 | 4.30× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 35,950.0 | 8,350.0 | 4.31× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 304,320.0 | 70,680.0 | 4.31× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 38,900.0 | 9,033.3 | 4.31× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 901,505.5 | 209,233.3 | 4.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 622,022.0 | 144,324.0 | 4.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 15,987.5 | 3,707.0 | 4.31× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 35,250.0 | 8,162.5 | 4.32× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 15,878.0 | 3,675.0 | 4.32× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 308,300.0 | 71,340.0 | 4.32× faster |
| Output reuse: less equal | 8 × 3, float64 | 626.8 | 145.0 | 4.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 908,950.3 | 210,244.0 | 4.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,354.7 | 1,006.6 | 4.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 500,222.5 | 115,608.8 | 4.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,242.0 | 3,060.0 | 4.33× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 901,949.2 | 208,424.0 | 4.33× faster |
| Contour: multiply row | 40 × 2, float64 | 1,313.5 | 303.5 | 4.33× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 17,966.7 | 4,150.0 | 4.33× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,517.5 | 350.5 | 4.33× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,612.5 | 1,295.8 | 4.33× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,785.5 | 2,489.3 | 4.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,791.0 | 1,336.5 | 4.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,750.0 | 6,400.0 | 4.34× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,042.5 | 78,626.0 | 4.34× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,876.8 | 1,354.7 | 4.34× faster |
| Contour: multiply row | 36 × 2, float64 | 1,288.5 | 297.0 | 4.34× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,948.7 | 2,058.7 | 4.35× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 425,020.0 | 97,700.0 | 4.35× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,290.0 | 1,215.5 | 4.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| eye | 2 × 2 | 1,139.5 | 261.5 | 4.36× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 305,940.0 | 70,180.0 | 4.36× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,420.5 | 325.8 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,440.0 | 330.0 | 4.36× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,516.7 | 4,233.3 | 4.37× faster |
| array equal | 3 elements | 1,694.2 | 387.3 | 4.38× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,600.0 | 4,250.0 | 4.38× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,587.3 | 77,559.0 | 4.38× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,521.3 | 1,032.0 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,735.0 | 1,080.0 | 4.38× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,316.0 | 2,808.5 | 4.39× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,858.0 | 2,019.0 | 4.39× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 702.3 | 160.0 | 4.39× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 38,333.3 | 8,733.3 | 4.39× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,801.5 | 1,776.9 | 4.39× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,917.8 | 2,486.3 | 4.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.8 | 303.1 | 4.40× faster |
| intp | scalar 1,024 | 386.0 | 87.8 | 4.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,359.4 | 309.0 | 4.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 500.0 | 4.40× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,606.8 | 2,410.5 | 4.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,196.5 | 2,089.5 | 4.40× faster |
| Arguments: diag offset | 8 × 3, float64 | 1,040.5 | 236.2 | 4.40× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 36,400.0 | 8,250.0 | 4.41× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 327,226.3 | 74,114.5 | 4.42× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 36,425.0 | 8,250.0 | 4.42× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,733.8 | 76,930.5 | 4.42× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 326,849.5 | 73,977.0 | 4.42× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 501,128.3 | 113,287.0 | 4.42× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,855.2 | 1,323.5 | 4.42× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,280.0 | 740.0 | 4.43× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,699.0 | 2,863.5 | 4.43× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 327,472.7 | 73,839.8 | 4.43× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 490,024.3 | 110,439.0 | 4.44× faster |
| integer mod | 1,024 elements, int64 | 7,692.1 | 1,731.6 | 4.44× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,502.3 | 2,137.0 | 4.45× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 454,280.0 | 102,120.0 | 4.45× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 334,534.5 | 75,162.2 | 4.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| Contour: multiply row | 48 × 2, float64 | 1,388.0 | 311.5 | 4.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 20,967.2 | 4,703.9 | 4.46× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,750.0 | 6,000.0 | 4.46× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,129.1 | 253.2 | 4.46× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,267.7 | 3,200.0 | 4.46× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,212.5 | 2,962.5 | 4.46× faster |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | 229,020.0 | 51,340.0 | 4.46× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,800.7 | 1,972.3 | 4.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,328.5 | 297.7 | 4.46× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,266.7 | 4,316.7 | 4.46× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,362.7 | 2,097.3 | 4.46× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 773,220.0 | 173,100.0 | 4.47× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,600.0 | 7,966.7 | 4.47× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,606.0 | 806.8 | 4.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,600.0 | 1,700.0 | 4.47× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,508.8 | 1,678.9 | 4.47× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 38,166.7 | 8,533.3 | 4.47× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,795.8 | 1,295.8 | 4.47× faster |
| Array method: sum | 3 elements | 649.4 | 145.1 | 4.48× faster |
| copysign | 1,024 elements | 2,798.2 | 625.0 | 4.48× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,326.0 | 1,412.5 | 4.48× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,261.0 | 1,174.5 | 4.48× faster |
| Arguments: diag offset | 512 × 3, float64 | 1,120.0 | 250.0 | 4.48× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 13,921.5 | 3,107.0 | 4.48× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,470.8 | 1,220.8 | 4.48× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 36,637.5 | 8,175.0 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,372.8 | 529.0 | 4.49× faster |
| interp.unordered | 3 elements | 1,015.3 | 226.2 | 4.49× faster |
| integer operator.add | 1,024 elements, int64 | 1,101.0 | 245.0 | 4.49× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,053.5 | 1,346.5 | 4.50× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 464,660.0 | 103,300.0 | 4.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| in-place multiply | 3 elements | 900.0 | 200.0 | 4.50× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 579,058.0 | 128,658.0 | 4.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,444.2 | 542.5 | 4.51× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 38,033.3 | 8,433.3 | 4.51× faster |
| copy | 1,024 elements | 950.7 | 210.7 | 4.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,952.5 | 2,869.0 | 4.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,457.3 | 322.0 | 4.53× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 489,029.3 | 108,026.2 | 4.53× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 434,560.0 | 95,760.0 | 4.54× faster |
| integer subtract | 1,024 elements, int64 | 1,108.1 | 244.1 | 4.54× faster |
| hstack | 1,024 elements | 2,117.2 | 466.2 | 4.54× faster |
| Output reuse: left shift | 8 × 3, int64 | 741.7 | 163.2 | 4.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,775.0 | 1,050.0 | 4.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,396.5 | 307.0 | 4.55× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,028.0 | 1,324.5 | 4.55× faster |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | 229,700.0 | 50,460.0 | 4.55× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 795,409.2 | 174,729.0 | 4.55× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,250.0 | 5,100.0 | 4.56× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,678.9 | 1,684.2 | 4.56× faster |
| integer remainder | 1,024 elements, int64 | 7,750.0 | 1,699.2 | 4.56× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,463.7 | 539.5 | 4.57× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,150.8 | 3,098.0 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,195.7 | 261.7 | 4.57× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,483.3 | 1,200.0 | 4.57× faster |
| Output reuse: right shift | 8 × 3, int64 | 739.3 | 161.8 | 4.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,600.0 | 2,100.0 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,246.5 | 272.7 | 4.57× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,582.0 | 1,220.2 | 4.57× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,851.5 | 1,278.0 | 4.58× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 36,033.3 | 7,866.7 | 4.58× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,970.0 | 430.0 | 4.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,560.0 | 340.0 | 4.59× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,337.5 | 1,162.5 | 4.59× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,363.3 | 296.9 | 4.59× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,648.8 | 1,882.8 | 4.59× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 177,621.8 | 38,658.2 | 4.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 655.0 | 142.5 | 4.60× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 500.0 | 4.60× faster |
| interp | 3 elements | 1,019.0 | 221.5 | 4.60× faster |
| Arguments: ones dtype | 8 × 3, int64 | 984.5 | 214.0 | 4.60× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,057.2 | 229.7 | 4.60× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 7,252.6 | 1,575.4 | 4.60× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,523.5 | 765.3 | 4.60× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,700.0 | 6,450.0 | 4.60× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 534,116.7 | 115,934.0 | 4.61× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,268.2 | 2,011.5 | 4.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,178.2 | 472.5 | 4.61× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,577.0 | 1,860.2 | 4.61× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 722.7 | 156.8 | 4.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,064.0 | 230.7 | 4.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 754.0 | 163.5 | 4.61× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,156.0 | 684.0 | 4.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,235.2 | 4,600.4 | 4.62× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,951,340.0 | 422,700.0 | 4.62× faster |
| Contour: add row in-place | 31 × 3, float64 | 1,138.0 | 246.5 | 4.62× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 791,308.0 | 171,324.0 | 4.62× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,183.3 | 3,933.3 | 4.62× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,591.7 | 1,208.3 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,146.9 | 247.7 | 4.63× faster |
| Output reuse: greater | 8 × 3, float64 | 666.2 | 143.7 | 4.63× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,603.0 | 777.2 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,141.0 | 246.1 | 4.64× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,345.0 | 290.0 | 4.64× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,098.8 | 236.8 | 4.64× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,158.5 | 249.5 | 4.64× faster |
| argmin | 1,024 elements | 1,307.7 | 281.5 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,132.4 | 243.8 | 4.65× faster |
| operator.floordiv | 1,024 elements | 7,572.7 | 1,629.1 | 4.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 1,000.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,909.0 | 1,055.0 | 4.65× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 581,422.0 | 124,894.0 | 4.66× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,446.0 | 740.0 | 4.66× faster |
| unravel index | 1,024 elements | 15,051.0 | 3,231.3 | 4.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,100.0 | 4,100.0 | 4.66× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 3,198.0 | 686.0 | 4.66× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,432.0 | 736.0 | 4.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 300.0 | 4.67× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,287.8 | 1,775.2 | 4.67× faster |
| operator.xor | 1,024 elements | 1,141.0 | 244.3 | 4.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 524,226.5 | 112,170.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,179.7 | 252.3 | 4.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,730.0 | 370.0 | 4.68× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,783.3 | 4,016.7 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,149.2 | 245.7 | 4.68× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,998.0 | 2,136.0 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,142.2 | 243.8 | 4.69× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,429.2 | 1,158.3 | 4.69× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,348.0 | 714.0 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,139.5 | 243.0 | 4.69× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 41,633.3 | 8,866.7 | 4.70× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,695.8 | 1,212.5 | 4.70× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,368.4 | 1,568.4 | 4.70× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,346.3 | 286.5 | 4.70× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,490.7 | 2,018.5 | 4.70× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 533,943.8 | 113,544.3 | 4.70× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 39,325.0 | 8,362.5 | 4.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,217.2 | 258.6 | 4.71× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,208.8 | 1,743.9 | 4.71× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,515.0 | 3,720.0 | 4.71× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 177,750.5 | 37,725.0 | 4.71× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,195.0 | 253.5 | 4.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 10,850.0 | 2,300.0 | 4.72× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 585,488.0 | 124,056.0 | 4.72× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 37,600.0 | 7,966.7 | 4.72× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,098.0 | 232.4 | 4.72× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 9,095.8 | 1,924.5 | 4.73× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 3,324.0 | 703.0 | 4.73× faster |
| repeat | 3 elements | 1,015.5 | 214.8 | 4.73× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 587,612.0 | 124,042.0 | 4.74× faster |
| argsort | 3 elements, non-monotonic | 1,175.2 | 248.0 | 4.74× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,456.2 | 4,525.8 | 4.74× faster |
| Array method: max | 3 elements | 665.0 | 140.3 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,311.7 | 276.6 | 4.74× faster |
| in-place subtract | 3 elements | 950.0 | 200.0 | 4.75× faster |
| in-place bitwise or | 3 elements | 950.0 | 200.0 | 4.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 526,120.7 | 110,746.3 | 4.75× faster |
| Output reuse: less | 8 × 3, float64 | 674.8 | 142.0 | 4.75× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,140.0 | 450.0 | 4.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,170.3 | 246.1 | 4.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,370.0 | 1,970.0 | 4.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,348.7 | 283.5 | 4.76× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,821.0 | 1,222.7 | 4.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,000.0 | 4,200.0 | 4.76× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,321.1 | 1,747.4 | 4.76× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,735.1 | 1,622.8 | 4.77× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,716.0 | 360.0 | 4.77× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,183.5 | 248.0 | 4.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,470.7 | 4,286.3 | 4.78× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 587,950.0 | 123,102.0 | 4.78× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,287.0 | 688.0 | 4.78× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,116.7 | 4,000.0 | 4.78× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,208.0 | 671.0 | 4.78× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,181.0 | 247.0 | 4.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 525,142.0 | 109,806.0 | 4.78× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,870.2 | 1,645.6 | 4.78× faster |
| Output reuse: sum | 512 × 3, float64 | 7,289.5 | 1,523.5 | 4.78× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,666.7 | 3,900.0 | 4.79× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,277.0 | 684.0 | 4.79× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,640.5 | 759.7 | 4.79× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,480.5 | 517.5 | 4.79× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,445.0 | 510.0 | 4.79× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 3,332.0 | 695.0 | 4.79× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,596.5 | 1,584.2 | 4.80× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,629,080.0 | 548,180.0 | 4.80× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,500.0 | 1,563.2 | 4.80× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 8,056.1 | 1,678.9 | 4.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,600.0 | 2,000.0 | 4.80× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,733.3 | 1,610.5 | 4.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 538,136.2 | 111,943.0 | 4.81× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,736.5 | 361.0 | 4.81× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 461,820.0 | 95,960.0 | 4.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 869,547.0 | 180,631.7 | 4.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,295.0 | 1,930.0 | 4.82× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,698.0 | 352.5 | 4.82× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,310.0 | 687.0 | 4.82× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,067.2 | 1,674.3 | 4.82× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,361.3 | 282.2 | 4.82× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 38,266.7 | 7,933.3 | 4.82× faster |
| Array method: min | 3 elements | 674.8 | 139.9 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,142.2 | 236.7 | 4.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,690.0 | 350.0 | 4.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,805.0 | 995.0 | 4.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 525,817.0 | 108,881.0 | 4.83× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,722.0 | 356.5 | 4.83× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,450.0 | 300.0 | 4.83× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,450.0 | 300.0 | 4.83× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 579,502.0 | 119,772.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,181.2 | 244.1 | 4.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,339.8 | 690.2 | 4.84× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 40,166.7 | 8,300.0 | 4.84× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 933,922.5 | 192,971.5 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,121.5 | 231.6 | 4.84× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,704.5 | 352.0 | 4.84× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 584,208.0 | 120,626.0 | 4.84× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,425.0 | 707.0 | 4.84× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,241.0 | 669.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,147.3 | 236.7 | 4.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,400.0 | 4,000.0 | 4.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.0 | 1,000.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,798.0 | 2,841.8 | 4.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,637,720.0 | 542,760.0 | 4.86× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,334.0 | 686.0 | 4.86× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,908.5 | 3,066.5 | 4.86× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,975.5 | 1,434.0 | 4.86× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 8,124.6 | 1,670.2 | 4.86× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,074.5 | 1,248.5 | 4.87× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,577.8 | 735.2 | 4.87× faster |
| coplanar: integer points | 10,000 elements | 113,867.3 | 23,370.8 | 4.87× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,156.0 | 1,673.5 | 4.87× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,666.7 | 7,933.3 | 4.87× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,221.0 | 250.5 | 4.87× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,833.3 | 7,966.7 | 4.87× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,482.5 | 509.2 | 4.87× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 41,300.0 | 8,466.7 | 4.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,200.0 | 4,550.0 | 4.88× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 869,954.0 | 178,108.0 | 4.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,800.0 | 4,050.0 | 4.89× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,049.7 | 2,054.0 | 4.89× faster |
| column stack | 3 elements | 1,990.5 | 406.8 | 4.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 1,900.0 | 4.89× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 326,314.0 | 66,632.0 | 4.90× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 41,666.7 | 8,500.0 | 4.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,201.4 | 245.0 | 4.90× faster |
| 2D vector addition | existing row, tuple as left operand | 753.2 | 153.6 | 4.90× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,796.5 | 1,589.5 | 4.91× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 46,535.3 | 9,475.5 | 4.91× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,743.5 | 355.0 | 4.91× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,009.7 | 409.0 | 4.91× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,950.9 | 1,617.5 | 4.92× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 328,772.0 | 66,886.0 | 4.92× faster |
| Output reuse: stack | 512 × 3, float64 | 7,343.5 | 1,493.3 | 4.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 591,144.5 | 120,174.5 | 4.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 544,971.2 | 110,778.5 | 4.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| integer floor divide | 1,024 elements, int64 | 7,691.9 | 1,561.5 | 4.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 594,359.3 | 120,645.0 | 4.93× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,480.8 | 706.5 | 4.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,560.0 | 1,940.0 | 4.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,835.0 | 980.0 | 4.93× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 38,200.0 | 7,733.3 | 4.94× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 579,652.0 | 117,342.0 | 4.94× faster |
| 2D vector subtraction | existing row, tuple as left operand | 759.4 | 153.7 | 4.94× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,275.5 | 662.8 | 4.94× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 580,370.0 | 117,396.0 | 4.94× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 764.8 | 154.6 | 4.95× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,193.5 | 443.3 | 4.95× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 163,721.0 | 33,054.0 | 4.95× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,310.5 | 1,475.4 | 4.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 760.0 | 153.3 | 4.96× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,157.5 | 434.8 | 4.96× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,470.2 | 1,505.3 | 4.96× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,596.8 | 724.7 | 4.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 759.2 | 153.0 | 4.96× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,333.3 | 1,678.9 | 4.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,224.2 | 4,275.8 | 4.96× faster |
| array equiv | 3 elements | 1,951.3 | 392.2 | 4.97× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 332,062.0 | 66,694.0 | 4.98× faster |
| 2D vector addition | existing row, tuple as right operand | 756.9 | 151.9 | 4.98× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,354.0 | 673.0 | 4.98× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,386.8 | 679.5 | 4.98× faster |
| Contour: bound column add | 40 × 2, float64 | 640.5 | 128.5 | 4.98× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 23,450.0 | 4,700.0 | 4.99× faster |
| vstack | 1,024 elements | 3,002.3 | 601.5 | 4.99× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 579,906.8 | 116,105.0 | 4.99× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,029.0 | 1,406.5 | 5.00× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,624.5 | 325.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 999.9 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| Arguments: fromiter count | 512 Python integers | 8,750.0 | 1,750.0 | 5.00× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| in-place add | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place add | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place subtract | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place floor divide | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,196.5 | 1,638.6 | 5.00× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,395.5 | 678.3 | 5.01× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,982.5 | 1,193.5 | 5.01× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,500.4 | 299.2 | 5.01× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,189.0 | 1,234.0 | 5.02× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,498.8 | 298.8 | 5.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 766.5 | 152.8 | 5.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 774.2 | 154.3 | 5.02× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 620,981.7 | 123,612.5 | 5.02× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 113,066.7 | 22,500.0 | 5.03× faster |
| 3D vector addition | existing row, tuple as left operand | 794.8 | 158.1 | 5.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 804.3 | 159.9 | 5.03× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 496,407.5 | 98,596.5 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 801.5 | 159.1 | 5.04× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,977.5 | 1,183.0 | 5.05× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,122.8 | 1,606.5 | 5.06× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,480.0 | 688.0 | 5.06× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,649.8 | 326.0 | 5.06× faster |
| logical and: int64 / float scalar | 576 elements | 2,128.0 | 420.5 | 5.06× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,301.3 | 652.3 | 5.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,407.0 | 671.9 | 5.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 590,633.5 | 116,366.8 | 5.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,010.0 | 790.0 | 5.08× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 114,066.7 | 22,466.7 | 5.08× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,926.0 | 1,165.5 | 5.08× faster |
| 3D vector addition | existing row, tuple as right operand | 794.7 | 156.3 | 5.09× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,590.2 | 2,082.5 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as right operand | 806.1 | 158.5 | 5.09× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 481,340.0 | 94,620.0 | 5.09× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,060,471.7 | 208,418.0 | 5.09× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,460.0 | 680.0 | 5.09× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,831.7 | 66,381.5 | 5.09× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,680.0 | 330.0 | 5.09× faster |
| logical and: int64 / float scalar first | 576 elements | 2,094.0 | 411.3 | 5.09× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,524.6 | 1,477.2 | 5.09× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,484.2 | 1,664.9 | 5.10× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,177.5 | 1,604.0 | 5.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 336,999.2 | 66,001.7 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 804.5 | 157.4 | 5.11× faster |
| full | 3 elements | 796.0 | 155.8 | 5.11× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 114,533.3 | 22,400.0 | 5.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 804.1 | 157.2 | 5.11× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,903.7 | 1,153.8 | 5.12× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 556,727.8 | 108,796.5 | 5.12× faster |
| bitwise invert | 1,024 elements | 1,024.2 | 200.1 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,507.8 | 294.5 | 5.12× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 113,900.0 | 22,233.3 | 5.12× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,224.2 | 65,797.5 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,463.7 | 285.5 | 5.13× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 576,364.3 | 112,385.8 | 5.13× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,717.8 | 3,062.0 | 5.13× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,581.5 | 502.5 | 5.14× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,601.7 | 311.7 | 5.14× faster |
| full | 1,024 elements | 1,086.2 | 211.2 | 5.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,500.0 | 875.0 | 5.14× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 164,458.5 | 31,966.2 | 5.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,418.5 | 1,053.0 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,515.6 | 294.5 | 5.15× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 337,040.8 | 65,477.8 | 5.15× faster |
| all | 1,024 elements | 2,953.0 | 573.4 | 5.15× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,259.4 | 244.5 | 5.15× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,245.3 | 629.7 | 5.15× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 23,384.5 | 4,535.8 | 5.16× faster |
| bitwise not | 1,024 elements | 1,020.0 | 197.8 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 807.8 | 156.6 | 5.16× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,069.0 | 65,323.3 | 5.18× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,800.2 | 1,120.3 | 5.18× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 112,200.0 | 21,666.7 | 5.18× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 338,071.3 | 65,282.8 | 5.18× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,962.2 | 1,537.5 | 5.18× faster |
| diff | 3 elements | 2,118.0 | 408.5 | 5.18× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 112,033.3 | 21,600.0 | 5.19× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,875.0 | 554.2 | 5.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,487.5 | 286.7 | 5.19× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 117,133.3 | 22,566.7 | 5.19× faster |
| invert | 1,024 elements | 1,031.9 | 198.5 | 5.20× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,401.3 | 65,033.7 | 5.20× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,381.7 | 649.7 | 5.20× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,496.5 | 671.1 | 5.21× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,496.5 | 1,629.8 | 5.21× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 1,401,860.0 | 268,814.0 | 5.21× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 1,406,134.0 | 269,572.0 | 5.22× faster |
| round | 1,024 elements | 1,500.6 | 287.5 | 5.22× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,297.7 | 440.3 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,750.0 | 5,700.0 | 5.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,548.4 | 679.7 | 5.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,400.0 | 1,800.0 | 5.22× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,763,080.0 | 1,103,420.0 | 5.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,550.0 | 4,700.0 | 5.22× faster |
| moveaxis | 1 × 3 | 2,479.0 | 474.5 | 5.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,495.0 | 860.0 | 5.23× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 577,348.0 | 110,458.0 | 5.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,416.0 | 3,140.2 | 5.23× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 120,800.0 | 23,100.0 | 5.23× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,859.5 | 64,988.7 | 5.23× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,048.8 | 1,538.8 | 5.23× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 512,378.0 | 97,899.0 | 5.23× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,745,700.0 | 1,095,800.0 | 5.24× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,860.3 | 1,117.0 | 5.25× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,606.7 | 2,972.5 | 5.25× faster |
| logical and: int64 / int scalar first | 576 elements | 2,250.2 | 428.5 | 5.25× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,101.0 | 1,732.7 | 5.25× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,959.6 | 563.2 | 5.26× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,329.7 | 443.0 | 5.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,098.8 | 779.3 | 5.26× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,680.0 | 318.5 | 5.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,800.0 | 4,700.0 | 5.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,300.7 | 436.0 | 5.28× faster |
| Array protocol: repr | 1,024 int64 elements | 32,090.0 | 6,073.8 | 5.28× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,812.5 | 1,100.0 | 5.28× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,104,040.0 | 586,660.0 | 5.29× faster |
| Output reuse: mean | 512 × 3, float64 | 10,349.3 | 1,953.0 | 5.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,149.2 | 3,988.7 | 5.30× faster |
| around | 1,024 elements | 1,662.5 | 313.5 | 5.30× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,135.5 | 2,098.7 | 5.31× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,875.0 | 3,740.0 | 5.31× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,552,880.0 | 291,960.0 | 5.32× faster |
| moveaxis | 16 × 64 | 2,507.5 | 471.3 | 5.32× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,475.0 | 3,660.0 | 5.32× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 23,095.0 | 4,340.0 | 5.32× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,648.0 | 497.0 | 5.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,863.5 | 349.8 | 5.33× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,954.2 | 554.2 | 5.33× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,047,283.3 | 196,432.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,492.5 | 279.5 | 5.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,595.0 | 860.0 | 5.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,168.5 | 2,088.3 | 5.35× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,928.7 | 1,479.5 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,028.8 | 1,496.8 | 5.36× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,251.7 | 1,910.5 | 5.37× faster |
| identity | 32 × 32 | 2,124.8 | 395.8 | 5.37× faster |
| fromiter | 1,024 elements | 17,750.2 | 3,303.5 | 5.37× faster |
| logical and: int64 / int scalar | 576 elements | 2,300.3 | 428.0 | 5.37× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,332.2 | 247.5 | 5.38× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,839.7 | 1,455.8 | 5.39× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,299.5 | 1,540.0 | 5.39× faster |
| take | 3 elements | 1,033.0 | 191.5 | 5.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,900.0 | 4,800.0 | 5.40× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,652.0 | 306.0 | 5.40× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 4,020.7 | 744.8 | 5.40× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 24,890.0 | 4,610.0 | 5.40× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,995.5 | 1,480.5 | 5.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,975.0 | 2,029.0 | 5.41× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,352.3 | 1,542.5 | 5.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,630.0 | 855.0 | 5.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,910.0 | 1,088.2 | 5.43× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,641.0 | 486.0 | 5.43× faster |
| diff | 1,024 elements | 3,003.3 | 552.5 | 5.44× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,951.2 | 1,094.3 | 5.44× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,795.0 | 330.0 | 5.44× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 86,296.5 | 15,863.5 | 5.44× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 230,240.0 | 42,240.0 | 5.45× faster |
| Arguments: index range | 8 × 3, float64 | 2,226.8 | 408.5 | 5.45× faster |
| identity | 2 × 2 | 1,643.5 | 301.5 | 5.45× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,651.0 | 302.5 | 5.46× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 799,200.0 | 146,366.7 | 5.46× faster |
| indices | 32 × 32 | 3,771.8 | 690.7 | 5.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,550.0 | 650.0 | 5.46× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,500.5 | 1,921.0 | 5.47× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,733.3 | 500.0 | 5.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,700.0 | 4,700.0 | 5.47× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 168,997.5 | 30,882.7 | 5.47× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,720.2 | 1,959.0 | 5.47× faster |
| searchsorted | 3 elements | 1,042.7 | 190.5 | 5.47× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,783.3 | 508.3 | 5.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,500.0 | 2,100.0 | 5.48× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 167,856.2 | 30,625.5 | 5.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,903.1 | 3,080.5 | 5.49× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 615,846.7 | 112,086.0 | 5.49× faster |
| in-place true divide | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 21,900.0 | 3,980.0 | 5.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,034.5 | 188.0 | 5.50× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,915.0 | 3,980.0 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,000.8 | 4,176.6 | 5.51× faster |
| Output reuse: std | 512 × 3, float64 | 29,426.0 | 5,342.3 | 5.51× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,285.7 | 1,503.5 | 5.51× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,948.0 | 1,078.5 | 5.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,100.0 | 1,650.0 | 5.52× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 87,210.5 | 15,804.0 | 5.52× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 166,874.3 | 30,233.5 | 5.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,978.5 | 1,444.2 | 5.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,332.8 | 1,507.5 | 5.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,081.2 | 3,991.8 | 5.53× faster |
| integer operator.invert | 1,024 elements, int64 | 1,045.8 | 189.0 | 5.53× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 166,163.8 | 30,023.0 | 5.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 616,974.3 | 111,476.5 | 5.53× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,686.0 | 304.5 | 5.54× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,334.0 | 1,142.0 | 5.55× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,116,930.7 | 201,124.5 | 5.55× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 11,690.0 | 2,105.0 | 5.55× faster |
| sum | 1,024 elements | 1,588.0 | 285.8 | 5.56× faster |
| stack | 1,024 elements | 2,851.9 | 513.1 | 5.56× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,349.5 | 1,861.8 | 5.56× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,119,712.3 | 201,419.7 | 5.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 976,484.2 | 175,324.0 | 5.57× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,648.0 | 294.5 | 5.60× faster |
| inner | 3 elements | 905.5 | 161.8 | 5.60× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 477,291.5 | 85,244.0 | 5.60× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 479,863.8 | 85,690.7 | 5.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,527.0 | 451.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 20,439.1 | 3,646.9 | 5.60× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 966,398.0 | 172,411.0 | 5.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,540.0 | 5,085.0 | 5.61× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 479,214.8 | 85,269.0 | 5.62× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,663.2 | 473.7 | 5.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,940.0 | 345.0 | 5.62× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 466,208.0 | 82,896.2 | 5.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,000.0 | 1,600.0 | 5.62× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,222.3 | 1,457.7 | 5.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,200.0 | 390.0 | 5.64× faster |
| zeros like: dtype=bool | 8 elements | 1,130.0 | 200.0 | 5.65× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 466,895.7 | 82,579.5 | 5.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 22,182.4 | 3,918.0 | 5.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,488.0 | 439.0 | 5.67× faster |
| vstack | 3 elements | 2,158.7 | 380.7 | 5.67× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 479,090.2 | 84,429.0 | 5.67× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 406,737.0 | 71,345.3 | 5.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,700.0 | 3,800.0 | 5.71× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 805,100.0 | 140,533.3 | 5.73× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,665.0 | 5,000.0 | 5.73× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 154,687.8 | 26,941.0 | 5.74× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,010.0 | 350.0 | 5.74× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,871.5 | 1,370.2 | 5.74× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,399.5 | 1,113.5 | 5.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 400.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 400.0 | 5.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 400.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 400.0 | 5.75× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 154,584.2 | 26,881.2 | 5.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,150.0 | 3,850.0 | 5.75× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,977.5 | 81,542.5 | 5.76× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 35,611.5 | 6,175.5 | 5.77× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,757.5 | 81,138.0 | 5.78× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,047.2 | 700.0 | 5.78× faster |
| Arguments: std correction | 512 × 3, float64 | 28,570.0 | 4,940.0 | 5.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,400.0 | 3,700.0 | 5.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,300.0 | 4,200.0 | 5.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,238.5 | 558.0 | 5.80× faster |
| meshgrid | two 32-element vectors | 13,007.5 | 2,238.8 | 5.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.0 | 3,800.0 | 5.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,977.0 | 1,368.0 | 5.83× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,115.0 | 1,391.2 | 5.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 553,908.0 | 94,904.0 | 5.84× faster |
| amax | 1,024 elements | 1,538.3 | 262.5 | 5.86× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 23,313.7 | 3,973.0 | 5.87× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 878,600.0 | 149,233.3 | 5.89× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,532.0 | 2,128.0 | 5.89× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 869,100.0 | 147,433.3 | 5.89× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,057.5 | 1,192.5 | 5.92× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 491,289.3 | 82,989.7 | 5.92× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 240,963.0 | 40,699.5 | 5.92× faster |
| Arguments: interp period | 512 elements | 20,190.0 | 3,410.0 | 5.92× faster |
| amin | 1,024 elements | 1,544.3 | 260.2 | 5.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,283.0 | 2,062.2 | 5.96× faster |
| Arguments: index range | 512 × 3, float64 | 28,425.0 | 4,770.0 | 5.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,650.0 | 4,300.0 | 5.97× faster |
| Output reuse: clip | 8 × 3, float64 | 2,197.5 | 368.2 | 5.97× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,166.0 | 1,368.0 | 5.97× faster |
| full like | 3 elements | 1,102.0 | 184.5 | 5.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,100.0 | 4,200.0 | 5.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 400.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 400.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 400.0 | 6.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 400.0 | 6.00× faster |
| zeros like: dtype=float | 8 elements | 1,140.0 | 190.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,128.8 | 187.7 | 6.01× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,724,733.4 | 286,833.3 | 6.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,700.0 | 4,100.0 | 6.02× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,219.5 | 1,362.8 | 6.03× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 109,833.3 | 18,200.0 | 6.03× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,420.0 | 235.0 | 6.04× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,869.2 | 1,302.0 | 6.04× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,720.0 | 450.0 | 6.04× faster |
| ones | 1,024 elements | 1,152.4 | 190.5 | 6.05× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 112,133.3 | 18,533.3 | 6.05× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,174.5 | 1,185.5 | 6.05× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,695.0 | 280.0 | 6.05× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 144,200.5 | 23,803.7 | 6.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,200.0 | 3,000.0 | 6.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,200.0 | 3,000.0 | 6.07× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 144,797.8 | 23,808.5 | 6.08× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,484.3 | 2,209.2 | 6.10× faster |
| Array method: any | 3 elements | 1,511.8 | 247.5 | 6.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,945.0 | 5,220.0 | 6.12× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 461,271.7 | 75,374.0 | 6.12× faster |
| clip | 3 elements | 2,043.3 | 333.9 | 6.12× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,450.0 | 400.0 | 6.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 3,100.0 | 6.13× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,820.0 | 460.0 | 6.13× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,042.7 | 1,311.5 | 6.13× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,679,666.7 | 273,266.7 | 6.15× faster |
| full like | 1,024 elements | 1,423.2 | 231.5 | 6.15× faster |
| around | 3 elements | 1,180.5 | 191.5 | 6.16× faster |
| Arguments: var dtype | 512 × 3, float64 | 26,555.0 | 4,305.0 | 6.17× faster |
| Output reuse: var | 512 × 3, float64 | 28,457.0 | 4,604.5 | 6.18× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 885,033.3 | 143,166.7 | 6.18× faster |
| array | 1,024 elements | 37,126.0 | 6,002.6 | 6.19× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,723,900.0 | 278,266.7 | 6.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,000.0 | 6.20× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 462,966.3 | 74,587.5 | 6.21× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,001.5 | 1,288.0 | 6.21× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,027.5 | 1,130.0 | 6.22× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 468,294.2 | 75,283.0 | 6.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,550.0 | 570.0 | 6.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,700.0 | 3,000.0 | 6.23× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,811.0 | 611.2 | 6.23× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,522.5 | 2,005.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 800.0 | 6.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 108,766.7 | 17,400.0 | 6.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,570.0 | 4,400.0 | 6.27× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,098.0 | 1,132.5 | 6.27× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 464,585.0 | 74,124.0 | 6.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,450.0 | 3,900.0 | 6.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,500.0 | 3,900.0 | 6.28× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 111,400.0 | 17,700.0 | 6.29× faster |
| Output reuse: round | 8 × 3, float64 | 1,056.0 | 167.8 | 6.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,000.0 | 6.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,655.0 | 580.0 | 6.30× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,837.5 | 608.0 | 6.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,027.3 | 1,271.5 | 6.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 486,710.0 | 77,017.3 | 6.32× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,860.8 | 1,243.5 | 6.32× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 450.0 | 6.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,119,529.2 | 176,727.0 | 6.33× faster |
| integer true divide | 3 elements, int64 | 935.2 | 147.6 | 6.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 580.0 | 6.34× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 114,133.3 | 17,966.7 | 6.35× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 114,066.7 | 17,933.3 | 6.36× faster |
| integer divide | 3 elements, int64 | 927.4 | 145.7 | 6.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,740.0 | 430.0 | 6.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,550.0 | 400.0 | 6.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 22,078.1 | 3,459.8 | 6.38× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,846.3 | 1,228.0 | 6.39× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 488,928.0 | 76,479.0 | 6.39× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,834,133.3 | 286,766.7 | 6.40× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,220.3 | 1,285.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 250.0 | 6.40× faster |
| Arguments: var correction | 512 × 3, float64 | 27,915.0 | 4,360.0 | 6.40× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,435.5 | 2,098.2 | 6.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,719.7 | 1,203.0 | 6.42× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,854,900.0 | 288,266.7 | 6.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 450.0 | 6.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,740.0 | 580.0 | 6.45× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,864,066.7 | 288,866.7 | 6.45× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,065.3 | 1,249.5 | 6.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,114.5 | 1,257.0 | 6.46× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,117,886.0 | 172,889.7 | 6.47× faster |
| ones | 3 elements | 863.2 | 133.4 | 6.47× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,105,941.5 | 170,809.3 | 6.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,140,097.0 | 176,044.5 | 6.48× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,311.5 | 202.5 | 6.48× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,351.0 | 1,287.2 | 6.49× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,859,500.0 | 286,333.3 | 6.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| floor divide | 1,024 elements | 14,659.0 | 2,250.6 | 6.51× faster |
| zeros like: dtype=int | 8 elements | 1,140.0 | 175.0 | 6.51× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,492.7 | 2,989.3 | 6.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,450.0 | 3,900.0 | 6.53× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,879,866.7 | 288,066.7 | 6.53× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,165.3 | 2,168.8 | 6.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,002.8 | 1,222.5 | 6.55× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,546,975.7 | 236,046.0 | 6.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 350.0 | 6.57× faster |
| zeros like: dtype=bool | 512 elements | 1,250.0 | 190.0 | 6.58× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,620.0 | 550.0 | 6.58× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,413.0 | 516.5 | 6.61× faster |
| ones like | 3 elements | 1,295.2 | 196.0 | 6.61× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,402.3 | 2,929.8 | 6.62× faster |
| Array method: mean | 1,024 elements | 2,750.7 | 415.2 | 6.62× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,997.3 | 1,205.8 | 6.63× faster |
| mod | 1,024 elements | 14,404.0 | 2,169.6 | 6.64× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,994.3 | 1,204.0 | 6.64× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 749,067.8 | 112,813.5 | 6.64× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,905.2 | 1,189.0 | 6.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,300.0 | 3,200.0 | 6.66× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,182.0 | 1,227.5 | 6.67× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 2,000.0 | 300.0 | 6.67× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 300.0 | 6.67× faster |
| zeros like: dtype=int | 512 elements | 1,340.0 | 200.0 | 6.70× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,397.0 | 208.5 | 6.70× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,349.0 | 1,245.2 | 6.70× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 108,733.3 | 16,200.0 | 6.71× faster |
| mean: empty rows | 576 elements | 8,052.3 | 1,198.3 | 6.72× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,890.0 | 430.0 | 6.72× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 108,300.0 | 16,100.0 | 6.73× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 479,080.0 | 71,220.0 | 6.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 9,001.2 | 1,336.0 | 6.74× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,234.5 | 1,221.5 | 6.74× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,709.0 | 1,143.2 | 6.74× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 746,682.0 | 110,706.3 | 6.74× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,235.8 | 479.5 | 6.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 399.9 | 6.75× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,906.7 | 1,170.2 | 6.76× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 478,814.7 | 70,863.5 | 6.76× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,045.5 | 1,185.5 | 6.79× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 741.7 | 109.3 | 6.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 4,000.0 | 6.80× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 476,205.3 | 70,023.5 | 6.80× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,383.2 | 496.5 | 6.81× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 780.2 | 114.5 | 6.81× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,048.5 | 1,180.0 | 6.82× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,180.7 | 1,198.0 | 6.83× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,289.8 | 481.8 | 6.83× faster |
| cross | 1,024 × 3 | 26,317.0 | 3,853.1 | 6.83× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 476,010.0 | 69,688.5 | 6.83× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,263.3 | 1,208.5 | 6.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 1,300.0 | 6.85× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,999.0 | 438.0 | 6.85× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,945.0 | 429.5 | 6.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 700.0 | 6.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 350.0 | 6.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,760.5 | 402.3 | 6.86× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,669.5 | 3,885.0 | 6.86× faster |
| broadcast to | 1,024 elements | 2,279.8 | 331.7 | 6.87× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,035.0 | 7,860.0 | 6.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 400.0 | 6.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 400.0 | 6.87× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,750.0 | 400.0 | 6.87× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,862.0 | 416.0 | 6.88× faster |
| argmin | 3 elements | 1,011.5 | 147.0 | 6.88× faster |
| argmax | 3 elements | 1,077.0 | 156.5 | 6.88× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,614.3 | 2,123.5 | 6.88× faster |
| Arguments: unique options | 512 elements | 32,340.0 | 4,695.0 | 6.89× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 896,966.7 | 130,100.0 | 6.89× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 462,403.8 | 67,024.3 | 6.90× faster |
| ones like | 1,024 elements | 1,655.0 | 239.5 | 6.91× faster |
| remainder | 1,024 elements | 14,484.0 | 2,092.8 | 6.92× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 461,149.2 | 66,521.0 | 6.93× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,033,075.0 | 148,765.0 | 6.94× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,106.6 | 303.1 | 6.95× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,999.0 | 430.0 | 6.97× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,011.0 | 1,148.3 | 6.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,000.0 | 3,150.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,450.0 | 350.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,450.0 | 350.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 1,300.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| zeros like: dtype=float | 512 elements | 1,400.0 | 200.0 | 7.00× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 461,101.5 | 65,868.8 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 461,249.5 | 65,886.7 | 7.00× faster |
| broadcast shapes | 1,024 elements | 1,319.3 | 188.2 | 7.01× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 685,998.0 | 97,826.7 | 7.01× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,382.3 | 2,050.0 | 7.02× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,787.5 | 1,110.0 | 7.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,140.0 | 7,715.0 | 7.02× faster |
| integer operator.matmul | 3 elements, int64 | 904.5 | 128.9 | 7.02× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 817,919.3 | 116,460.0 | 7.02× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,035,309.0 | 147,409.8 | 7.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,600.0 | 2,500.0 | 7.04× faster |
| broadcast to | 3 elements | 2,291.7 | 325.2 | 7.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,084.8 | 295.7 | 7.05× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,609.0 | 511.5 | 7.06× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 695,469.7 | 98,496.2 | 7.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,508.3 | 3,328.3 | 7.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,360.0 | 7,835.0 | 7.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,200.0 | 3,000.0 | 7.07× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 403,105.3 | 56,902.0 | 7.08× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 19,890.0 | 2,805.0 | 7.09× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,852.0 | 402.0 | 7.09× faster |
| expand dims | 1,024 elements | 1,533.0 | 215.5 | 7.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,978.5 | 418.2 | 7.12× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 154,727.5 | 21,716.2 | 7.12× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 818,864.5 | 114,572.5 | 7.15× faster |
| Output reuse: stack | 8 × 3, float64 | 2,592.2 | 362.2 | 7.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,900.0 | 2,500.0 | 7.16× faster |
| broadcast shapes | 3 elements | 1,469.5 | 204.7 | 7.18× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,792.0 | 389.0 | 7.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,211.8 | 3,228.7 | 7.19× faster |
| indices | 2 × 2 | 2,489.0 | 345.3 | 7.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,846.5 | 394.5 | 7.21× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 57,885.0 | 8,020.0 | 7.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,123.4 | 293.7 | 7.23× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,857.3 | 394.5 | 7.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,829.7 | 528.2 | 7.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,010.0 | 2,760.0 | 7.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,400.0 | 2,400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| round | 3 elements | 1,048.4 | 144.5 | 7.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,982.0 | 273.0 | 7.26× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,316.0 | 455.5 | 7.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,167.2 | 297.7 | 7.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,850.0 | 3,000.0 | 7.28× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,380.7 | 463.7 | 7.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,803.9 | 383.6 | 7.31× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,285.0 | 1,270.2 | 7.31× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,701.0 | 369.0 | 7.32× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,386.7 | 325.7 | 7.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 300.0 | 7.33× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,736.5 | 509.5 | 7.33× faster |
| outer | 3 elements | 2,189.3 | 298.5 | 7.33× faster |
| hstack | 3 elements | 1,552.0 | 211.0 | 7.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,635.0 | 7,830.0 | 7.36× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 55,320.0 | 7,515.0 | 7.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 400.0 | 7.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 400.0 | 7.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,950.0 | 400.0 | 7.37× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,969.8 | 1,078.5 | 7.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,830.0 | 7,820.0 | 7.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,294.5 | 445.3 | 7.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,676.0 | 1,036.8 | 7.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,500.0 | 2,900.0 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,900.0 | 1,200.0 | 7.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,958.5 | 1,073.0 | 7.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,766.0 | 371.0 | 7.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,304.7 | 308.6 | 7.47× faster |
| integer operator.true divide | 3 elements, int64 | 996.5 | 133.4 | 7.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,966.0 | 1,063.8 | 7.49× faster |
| unique: return index | 8 elements | 5,130.0 | 685.0 | 7.49× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,862.8 | 515.2 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,000.0 | 1,200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,778.0 | 62,472.0 | 7.52× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,872.8 | 514.5 | 7.53× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,590.0 | 7,775.0 | 7.54× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 155,273.0 | 20,490.0 | 7.58× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 453,521.0 | 59,841.0 | 7.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 2,400.0 | 7.58× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,777.0 | 365.0 | 7.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 482,941.8 | 63,430.0 | 7.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,100.0 | 2,900.0 | 7.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 800.0 | 7.63× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 454,380.8 | 59,578.7 | 7.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 465,895.5 | 60,783.7 | 7.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 600.0 | 7.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,250.0 | 2,900.0 | 7.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,500.0 | 2,800.0 | 7.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,850.2 | 501.3 | 7.68× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 153,285.2 | 19,950.7 | 7.68× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 455,806.0 | 59,313.5 | 7.68× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,029,691.2 | 133,910.0 | 7.69× faster |
| isclose | 1,024 elements | 20,097.0 | 2,609.5 | 7.70× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 153,939.5 | 19,974.5 | 7.71× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 487,569.0 | 63,236.0 | 7.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,248.0 | 59,103.7 | 7.72× faster |
| repeat | 1,024 elements | 6,816.5 | 882.0 | 7.73× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 800.0 | 7.75× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,716.7 | 4,350.2 | 7.75× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,945.7 | 766.0 | 7.76× faster |
| linspace: dtype=int64 | 512 samples | 7,550.0 | 970.0 | 7.78× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,976.5 | 3,979.3 | 7.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,984.5 | 1,022.0 | 7.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 600.0 | 7.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,350.0 | 300.0 | 7.83× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,007.8 | 1,020.3 | 7.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 886,847.5 | 112,950.7 | 7.85× faster |
| expand dims | 3 elements | 1,545.0 | 196.5 | 7.86× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 697,186.5 | 88,617.2 | 7.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,682.8 | 1,472.7 | 7.93× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 884,972.8 | 111,408.0 | 7.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,462.5 | 309.8 | 7.95× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,646.3 | 960.5 | 7.96× faster |
| meshgrid | two 3-element vectors | 11,445.5 | 1,437.5 | 7.96× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 460,053.2 | 57,673.0 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 600.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| tile | 1,024 elements | 3,125.5 | 390.5 | 8.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,477.7 | 309.4 | 8.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,783.2 | 1,470.3 | 8.01× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 461,645.2 | 57,378.5 | 8.05× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 476,254.7 | 59,141.2 | 8.05× faster |
| zeros like | 1,024 elements | 1,324.2 | 164.4 | 8.05× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,123.5 | 1,008.0 | 8.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,560.0 | 440.0 | 8.09× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 475,329.5 | 58,698.8 | 8.10× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 476,670.7 | 58,519.5 | 8.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 474,672.5 | 58,168.0 | 8.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 465,217.5 | 56,915.5 | 8.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,957.0 | 361.0 | 8.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 465,402.0 | 56,707.0 | 8.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,698.0 | 450.4 | 8.21× faster |
| allclose | 1,024 elements | 22,753.5 | 2,763.5 | 8.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 474,754.3 | 57,653.0 | 8.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 464,750.0 | 56,370.2 | 8.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 466,129.5 | 56,519.0 | 8.25× faster |
| operator.matmul | 3 elements | 971.5 | 117.8 | 8.25× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,020,183.2 | 123,425.0 | 8.27× faster |
| stack | 3 elements | 2,084.0 | 252.0 | 8.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,703.5 | 447.7 | 8.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,145.0 | 380.0 | 8.28× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 473,038.0 | 57,123.8 | 8.28× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 18,139.0 | 2,189.5 | 8.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,800.0 | 700.0 | 8.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,294.5 | 275.8 | 8.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 600.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,537.5 | 303.9 | 8.35× faster |
| random.uniform | 3 elements | 2,070.0 | 247.5 | 8.36× faster |
| isneginf | 3 elements | 1,487.0 | 177.5 | 8.38× faster |
| linspace: dtype=bool | 512 samples | 7,040.0 | 840.0 | 8.38× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,525.7 | 538.3 | 8.41× faster |
| cumsum | 3 elements | 1,569.8 | 186.5 | 8.42× faster |
| Output reuse: sum | 8 × 3, float64 | 1,917.0 | 227.7 | 8.42× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 748,866.7 | 88,734.3 | 8.44× faster |
| Output reuse: radians | 512 × 3, float64 | 2,637.8 | 312.5 | 8.44× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,714.8 | 321.5 | 8.44× faster |
| prod | 3 elements | 1,427.8 | 168.0 | 8.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,015,349.0 | 119,317.3 | 8.51× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,586.0 | 303.5 | 8.52× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,815.0 | 330.0 | 8.53× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 30,340.0 | 3,545.0 | 8.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,629.7 | 306.8 | 8.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,450.0 | 400.0 | 8.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 400.0 | 8.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 57,635.0 | 6,600.0 | 8.73× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,620.0 | 6,710.0 | 8.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| Arguments: interp period | 8 elements | 10,587.0 | 1,208.8 | 8.76× faster |
| matmul | 3 elements | 959.2 | 109.5 | 8.76× faster |
| outer | 1,024 elements | 16,888.0 | 1,924.8 | 8.77× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,011,946.5 | 114,807.8 | 8.81× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,725.0 | 6,650.0 | 8.83× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 2,021.0 | 227.5 | 8.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,410.0 | 8,000.0 | 8.93× faster |
| isneginf | 1,024 elements | 2,460.7 | 275.5 | 8.93× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 718,469.7 | 80,408.3 | 8.94× faster |
| Output reuse: prod | 8 × 3, float64 | 1,857.0 | 207.8 | 8.94× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,332.3 | 260.5 | 8.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,270.0 | 700.0 | 8.96× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,655.0 | 7,990.0 | 8.97× faster |
| rad2deg | 1,024 elements | 1,989.1 | 221.8 | 8.97× faster |
| degrees | 1,024 elements | 1,997.4 | 222.7 | 8.97× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,165.0 | 6,480.0 | 8.98× faster |
| radians | 1,024 elements | 2,004.7 | 223.0 | 8.99× faster |
| deg2rad | 1,024 elements | 2,011.2 | 223.6 | 9.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,716.5 | 407.0 | 9.13× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,107.2 | 1,213.5 | 9.15× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 705,072.7 | 76,988.5 | 9.16× faster |
| Array method: mean | 3 elements | 2,411.0 | 263.3 | 9.16× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,283.5 | 357.7 | 9.18× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 839,600.0 | 91,266.7 | 9.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 500.0 | 9.20× faster |
| zeros like | 3 elements | 1,048.4 | 114.0 | 9.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| Arguments: split axis | 512 × 3, float64 | 6,395.0 | 690.0 | 9.27× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,168.0 | 341.8 | 9.27× faster |
| mean | 1,024 elements | 3,179.5 | 342.5 | 9.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,862.0 | 631.0 | 9.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,600.0 | 600.0 | 9.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 450,304.2 | 48,227.3 | 9.34× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 465,859.8 | 49,728.2 | 9.37× faster |
| Output reuse: any | 8 × 3, float64 | 2,131.5 | 227.0 | 9.39× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,337.0 | 354.8 | 9.41× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 451,000.0 | 47,940.3 | 9.41× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 462,404.8 | 49,098.5 | 9.42× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 464,329.0 | 49,298.7 | 9.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 464,447.0 | 49,287.5 | 9.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| Output reuse: all | 8 × 3, float64 | 2,103.3 | 223.0 | 9.43× faster |
| Arguments: identity dtype | 512 × 512, int64 | 311,150.0 | 32,935.0 | 9.45× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 827,600.0 | 87,600.0 | 9.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 460,139.8 | 48,663.3 | 9.46× faster |
| fabs | 1,024 elements | 2,578.5 | 272.0 | 9.48× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 10,340.0 | 1,090.0 | 9.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.0 | 700.0 | 9.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| Array method: all | 3 elements | 1,264.9 | 132.9 | 9.52× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 462,846.7 | 48,573.5 | 9.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 699.9 | 9.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 500.0 | 9.60× faster |
| linspace: dtype=int64 | 8 samples | 6,080.0 | 630.0 | 9.65× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,592.0 | 268.5 | 9.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: amax | 8 × 3, float64 | 2,095.5 | 216.7 | 9.67× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 407,019.8 | 42,060.5 | 9.68× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,075.0 | 317.5 | 9.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,718.8 | 589.1 | 9.71× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 407,681.5 | 41,975.8 | 9.71× faster |
| Output reuse: amin | 8 × 3, float64 | 2,098.2 | 215.8 | 9.73× faster |
| determinant | 3 × 3 | 2,740.8 | 281.2 | 9.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,905.5 | 399.7 | 9.77× faster |
| array split | 1,024 elements | 6,832.2 | 699.3 | 9.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 500.0 | 9.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 500.0 | 9.80× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,160.0 | 6,545.0 | 9.80× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,869.3 | 292.5 | 9.81× faster |
| diagflat | 32 elements | 4,994.3 | 507.7 | 9.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linalg.det | 3 × 3 | 2,757.8 | 279.7 | 9.86× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 76,895.5 | 7,798.0 | 9.86× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 149,849.5 | 15,182.0 | 9.87× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,500.0 | 5,420.0 | 9.87× faster |
| 3D vector dot product | pre-existing rows | 641.7 | 64.8 | 9.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 69,970.0 | 7,045.0 | 9.93× faster |
| Output reuse: amax | 512 × 3, float64 | 15,518.3 | 1,559.7 | 9.95× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,792.5 | 581.8 | 9.96× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,510.0 | 6,660.0 | 9.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 500.0 | 10.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 450.0 | 10.00× faster |
| dot | 3 elements | 668.1 | 66.7 | 10.01× faster |
| 2D vector dot product | pre-existing rows | 639.9 | 63.8 | 10.03× faster |
| sum | 3 elements | 1,279.5 | 127.5 | 10.03× faster |
| Output reuse: amin | 512 × 3, float64 | 15,582.5 | 1,550.5 | 10.05× faster |
| split | 1,024 elements | 7,352.2 | 730.5 | 10.06× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,225.0 | 5,470.0 | 10.10× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 172,180.0 | 17,040.0 | 10.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,570.0 | 5,295.0 | 10.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,807.7 | 177.5 | 10.18× faster |
| in-place mod | 1,024 elements | 8,150.0 | 800.0 | 10.19× faster |
| amax | 3 elements | 1,303.6 | 127.6 | 10.22× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 692,643.0 | 67,772.0 | 10.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 400.0 | 10.25× faster |
| unique: axis=0, return counts | 512 × 2 | 220,460.0 | 21,505.0 | 10.25× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 342,535.0 | 33,315.0 | 10.28× faster |
| Arguments: split axis | 8 × 3, float64 | 6,365.7 | 617.3 | 10.31× faster |
| cumprod | 3 elements | 1,388.4 | 134.5 | 10.32× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 406,300.0 | 39,333.3 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 600.0 | 10.33× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,806.8 | 174.3 | 10.37× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 304,105.0 | 29,225.0 | 10.41× faster |
| amin | 3 elements | 1,303.1 | 125.2 | 10.41× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 407,733.3 | 39,166.7 | 10.41× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,491.3 | 142.8 | 10.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,200.0 | 400.0 | 10.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,920.0 | 5,300.0 | 10.55× faster |
| Array method: any | 1,024 elements | 2,645.7 | 250.5 | 10.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,001.5 | 283.3 | 10.60× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,572.2 | 337.0 | 10.60× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 408,766.7 | 38,500.0 | 10.62× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,785.0 | 450.0 | 10.63× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,310.0 | 6,885.0 | 10.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 450.0 | 10.67× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,572.0 | 334.8 | 10.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,940.0 | 650.0 | 10.68× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 84,765.5 | 7,931.5 | 10.69× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,641.5 | 338.5 | 10.76× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 163,264.0 | 15,139.0 | 10.78× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,740.5 | 342.5 | 10.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,200.0 | 1,300.0 | 10.92× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,950.0 | 270.0 | 10.93× faster |
| diagflat | 3 elements | 4,476.5 | 408.3 | 10.97× faster |
| interp.periodic | 3 elements | 10,494.0 | 954.2 | 11.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 704,822.8 | 63,982.2 | 11.02× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,286,340.0 | 479,560.0 | 11.02× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 402,133.3 | 36,466.7 | 11.03× faster |
| isposinf | 3 elements | 1,994.0 | 180.7 | 11.03× faster |
| isposinf | 1,024 elements | 3,011.7 | 272.3 | 11.06× faster |
| 3D vector squared length | pre-existing rows | 725.1 | 65.5 | 11.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,655.0 | 420.0 | 11.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 77,620.0 | 6,995.0 | 11.10× faster |
| squared length | 3 elements | 719.9 | 64.8 | 11.11× faster |
| unique: axis=0, return index | 512 × 2 | 238,220.0 | 21,380.0 | 11.14× faster |
| array split | 3 elements | 5,924.2 | 531.5 | 11.15× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 697,786.2 | 62,506.2 | 11.16× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,350.0 | 300.0 | 11.17× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,545.0 | 1,116.0 | 11.24× faster |
| 2D vector squared length | pre-existing rows | 726.3 | 64.6 | 11.25× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 697,563.7 | 61,933.5 | 11.26× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 391,466.7 | 34,700.0 | 11.28× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,640.0 | 410.0 | 11.32× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,826,380.0 | 954,860.0 | 11.34× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,610.5 | 1,111.5 | 11.35× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 404,500.0 | 35,500.0 | 11.39× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 413,000.0 | 36,233.3 | 11.40× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,110.0 | 6,930.0 | 11.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,048.3 | 178.0 | 11.51× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 415,333.3 | 36,000.0 | 11.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 23,135.0 | 2,005.0 | 11.54× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 36,964.5 | 3,188.5 | 11.59× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,047.3 | 519.5 | 11.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,048.3 | 261.8 | 11.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 600.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,850.0 | 500.0 | 11.70× faster |
| split | 3 elements | 6,632.5 | 565.5 | 11.73× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,763.0 | 235.5 | 11.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 400.0 | 11.75× faster |
| argwhere | 3 elements | 2,320.3 | 197.4 | 11.75× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,574.0 | 304.0 | 11.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,180.0 | 1,880.0 | 11.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,700.0 | 1,500.0 | 11.80× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 30,083.5 | 2,539.5 | 11.85× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,672,840.0 | 478,620.0 | 11.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 400.0 | 11.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,910.0 | 2,350.0 | 11.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 13,244.5 | 1,115.0 | 11.88× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,306.5 | 277.7 | 11.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,510.0 | 1,890.0 | 11.91× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 12,630.0 | 1,060.0 | 11.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| tile | 3 elements | 2,520.2 | 209.7 | 12.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,935.0 | 410.0 | 12.04× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 260,030.0 | 21,460.0 | 12.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,000.0 | 1,400.0 | 12.14× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,185.7 | 180.0 | 12.14× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,154.3 | 177.2 | 12.15× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,406.5 | 1,100.0 | 12.19× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,375.0 | 440.0 | 12.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,020.0 | 490.0 | 12.29× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,707,360.0 | 950,580.0 | 12.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,950.0 | 400.0 | 12.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,253.2 | 178.7 | 12.61× faster |
| linspace: dtype=bool | 8 samples | 5,685.0 | 450.0 | 12.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| nanmin | 1,024 elements, finite/NaN | 3,405.3 | 264.0 | 12.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,791.2 | 138.2 | 12.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,845.7 | 141.2 | 13.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| any | 3 elements | 2,134.7 | 161.5 | 13.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,200.0 | 1,300.0 | 13.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,600.0 | 1,300.0 | 13.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,366.7 | 172.8 | 13.70× faster |
| linspace: endpoint=False | 512 samples | 4,820.0 | 350.0 | 13.77× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,659.0 | 264.5 | 13.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,260.0 | 380.0 | 13.84× faster |
| nanmax | 1,024 elements, finite/NaN | 3,487.0 | 247.5 | 14.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,100.0 | 1,000.0 | 14.10× faster |
| Arguments: size axis | 8 × 3, float64 | 2,097.7 | 148.5 | 14.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,500.0 | 800.0 | 14.37× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 8,373.5 | 582.3 | 14.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,910.0 | 340.0 | 14.44× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,946.0 | 619.0 | 14.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,380.0 | 440.0 | 14.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.0 | 1,000.0 | 14.50× faster |
| Arguments: size axis | 512 × 3, float64 | 2,340.0 | 160.0 | 14.62× faster |
| squared distance | 3 elements | 1,166.8 | 79.6 | 14.66× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,244.3 | 1,580.0 | 14.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 571,460.0 | 38,680.0 | 14.77× faster |
| linspace: retstep=True | 512 samples | 5,615.0 | 380.0 | 14.78× faster |
| roll | 1,024 elements | 7,584.5 | 513.2 | 14.78× faster |
| Arguments: unique equal nan | 8 elements | 9,454.0 | 639.2 | 14.79× faster |
| mean | 3 elements | 2,671.2 | 180.2 | 14.82× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 194,261.7 | 13,104.0 | 14.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 350.0 | 14.86× faster |
| distance | 3 elements | 1,988.4 | 133.8 | 14.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 800.0 | 14.87× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,105.0 | 410.0 | 14.89× faster |
| 3D vector distance | pre-existing rows | 1,910.4 | 128.3 | 14.89× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 577,720.0 | 38,540.0 | 14.99× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 491,920.0 | 32,780.0 | 15.01× faster |
| var | 1,024 elements | 11,384.5 | 758.0 | 15.02× faster |
| 2D vector squared distance | pre-existing rows | 1,193.1 | 79.2 | 15.06× faster |
| nansum | 1,024 elements, finite/NaN | 9,767.0 | 648.5 | 15.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 3D vector squared distance | pre-existing rows | 1,220.2 | 79.7 | 15.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,250.0 | 800.0 | 15.31× faster |
| linspace | 1,024 elements | 5,734.9 | 373.4 | 15.36× faster |
| 2D vector distance | pre-existing rows | 1,935.3 | 125.5 | 15.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,500.0 | 1,000.0 | 15.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 496,700.0 | 31,980.0 | 15.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,650.0 | 1,000.0 | 15.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,600.0 | 800.0 | 15.75× faster |
| linspace: dtype=float64 | 512 samples | 5,935.0 | 370.0 | 16.04× faster |
| 3D vector length (norm) | pre-existing rows | 1,294.1 | 80.7 | 16.04× faster |
| std | 1,024 elements | 12,197.2 | 759.2 | 16.06× faster |
| linspace: endpoint=False | 8 samples | 4,350.0 | 270.0 | 16.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,300.0 | 700.0 | 16.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,265.3 | 697.5 | 16.15× faster |
| nanmin | 3 elements, finite/NaN | 2,921.5 | 180.2 | 16.21× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,298.3 | 264.3 | 16.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,700.0 | 350.0 | 16.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,390.0 | 330.0 | 16.33× faster |
| all | 3 elements | 1,953.1 | 118.9 | 16.42× faster |
| linalg.norm | 3 elements | 1,305.6 | 79.0 | 16.53× faster |
| nanmax | 3 elements, finite/NaN | 2,885.2 | 174.5 | 16.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,800.0 | 350.0 | 16.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 300.0 | 16.67× faster |
| 2D vector length (norm) | pre-existing rows | 1,305.2 | 78.2 | 16.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| Arguments: randint dtype | 8 Boolean elements | 5,368.2 | 319.0 | 16.83× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,070.0 | 420.0 | 16.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,500.0 | 800.0 | 16.87× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,972.5 | 646.7 | 16.97× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,656.5 | 333.3 | 16.97× faster |
| linspace: retstep=True | 8 samples | 4,760.0 | 280.0 | 17.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,850.0 | 400.0 | 17.12× faster |
| random.seed | seed value | 1,387.2 | 80.5 | 17.23× faster |
| roll | 3 elements | 6,799.0 | 385.0 | 17.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,150.0 | 800.0 | 17.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,330.0 | 920.0 | 17.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,650.0 | 700.0 | 18.07× faster |
| sum | 128 values, packed bool | 2,680.0 | 148.0 | 18.11× faster |
| normalize | 3 elements | 2,063.5 | 113.4 | 18.19× faster |
| Output reuse: var | 8 × 3, float64 | 10,679.7 | 585.7 | 18.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,200.0 | 600.0 | 18.67× faster |
| 3D vector normalization | pre-existing rows | 2,157.5 | 114.4 | 18.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 700.0 | 18.86× faster |
| Arguments: unique options | 8 elements | 18,035.2 | 952.2 | 18.94× faster |
| allclose | 16 × 16, strided float64, broadcast column | 24,754.0 | 1,306.0 | 18.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,400.0 | 600.0 | 19.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,700.0 | 300.0 | 19.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,400.0 | 600.0 | 19.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,400.0 | 600.0 | 19.00× faster |
| Arguments: var correction | 8 × 3, float64 | 10,666.8 | 560.3 | 19.04× faster |
| linspace: dtype=float64 | 8 samples | 5,170.0 | 270.0 | 19.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,450.0 | 700.0 | 19.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,500.0 | 700.0 | 19.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,650.0 | 600.0 | 19.42× faster |
| Output reuse: mean | 8 × 3, float64 | 4,480.7 | 230.0 | 19.48× faster |
| 2D vector normalization | pre-existing rows | 2,177.2 | 110.8 | 19.65× faster |
| any | 1,024 elements | 3,208.7 | 162.5 | 19.75× faster |
| Arguments: std correction | 8 × 3, float64 | 11,180.5 | 564.7 | 19.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.0 | 600.0 | 19.83× faster |
| unique: return counts | 8 elements | 9,745.0 | 490.0 | 19.89× faster |
| Output reuse: std | 8 × 3, float64 | 11,605.5 | 583.5 | 19.89× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,965.8 | 299.7 | 19.90× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,606.8 | 532.2 | 19.93× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,353.5 | 1,118.0 | 19.99× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,215.0 | 910.0 | 20.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,200.0 | 700.0 | 20.29× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,162.0 | 303.7 | 20.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,200.0 | 600.0 | 20.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,350.0 | 600.0 | 20.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,500.0 | 650.0 | 20.77× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,189.2 | 537.5 | 20.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,500.0 | 600.0 | 20.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,500.0 | 600.0 | 20.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 600.0 | 21.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 550.0 | 21.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,000.0 | 600.0 | 21.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 550.0 | 21.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 600.0 | 21.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,200.0 | 650.0 | 21.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,200.0 | 600.0 | 22.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 600.0 | 22.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 600.0 | 22.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,350.0 | 600.0 | 22.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,450.0 | 600.0 | 22.42× faster |
| random.randint | 3 elements | 4,734.5 | 209.0 | 22.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,600.0 | 600.0 | 22.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,350.0 | 500.0 | 22.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,600.0 | 550.0 | 22.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,900.0 | 600.0 | 23.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,900.0 | 599.9 | 23.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,050.0 | 600.0 | 23.42× faster |
| sum | 16,384 values, packed bool | 15,314.3 | 651.3 | 23.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 550.0 | 23.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,365.7 | 226.0 | 23.74× faster |
| nansum | 3 elements, finite/NaN | 4,161.7 | 175.3 | 23.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,350.0 | 600.0 | 23.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 500.0 | 25.40× faster |
| linspace | 3 elements | 4,668.7 | 181.8 | 25.67× faster |
| Array protocol: contains | 3 int64 elements | 1,680.8 | 64.1 | 26.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 500.0 | 26.80× faster |
| coplanar: integer points | 576 elements | 36,961.5 | 1,371.0 | 26.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,250.0 | 600.0 | 27.08× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 54,080.0 | 1,980.0 | 27.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,345.0 | 500.0 | 30.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,649.7 | 147.8 | 31.47× faster |
| Arguments: allclose atol | 8 × 3, float64 | 16,648.5 | 521.5 | 31.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,600.0 | 790.0 | 32.41× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 16,689.0 | 509.2 | 32.77× faster |
| unique | 3 elements | 7,600.0 | 214.5 | 35.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 201,660.0 | 5,680.0 | 35.50× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 18,536.0 | 522.0 | 35.51× faster |
| allclose | 3 elements | 17,434.0 | 468.7 | 37.19× faster |
| var | 3 elements | 9,614.3 | 257.7 | 37.30× faster |
| std | 3 elements | 10,327.5 | 258.8 | 39.91× faster |
| Arguments: isclose atol | 8 × 3, float64 | 14,875.5 | 358.5 | 41.49× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 14,941.7 | 349.5 | 42.75× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 16,776.5 | 370.5 | 45.28× faster |
| unique: axis=0, return index | 8 × 2 | 31,990.0 | 700.0 | 45.70× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,916.2 | 889.0 | 46.03× faster |
| isclose | 3 elements | 15,327.3 | 322.0 | 47.60× faster |
| unique: axis=0, return counts | 8 × 2 | 38,185.0 | 790.0 | 48.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,065.0 | 940.0 | 52.20× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 126,124.7 | 2,143.0 | 58.85× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 168,500.0 | 2,600.0 | 64.81× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 33,146.2 | 260.5 | 127.24× faster |
| 3D vector cross product | pre-existing rows | 16,674.5 | 114.5 | 145.63× faster |
| cross | 3 elements | 17,125.5 | 117.5 | 145.74× faster |
| Array protocol: repr | 3 int64 elements | 21,324.0 | 97.0 | 219.81× faster |
| coplanar | 4 points | 23,046.7 | 102.2 | 225.40× faster |
| coplanar | 1,024 points | 1,391,105.8 | 2,243.2 | 620.13× faster |
| get vector math | Python setting | — | 68.7 | — |
| set vector math | Python setting | — | 49.2 | — |
| vector math | Python setting | — | 1,386.5 | — |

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
`tolistoftuples` and `totuples` compare with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. The NumPy coplanarity expression
and nvarray use an absolute tolerance of `1e-12`.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.

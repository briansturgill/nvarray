# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-28 15:42 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4802/5042**
Output reuse at or above 2.0× NumPy: **878/1372**
Median nvarray vs NumPy: **3.04× faster** · Average nvarray vs NumPy: **4.54× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,940.0 | 55,220.0 | 1.91× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,320.0 | 55,440.0 | 1.89× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,720.0 | 49,340.0 | 1.85× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,366.7 | 79,766.7 | 1.84× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,300.0 | 46,460.0 | 1.84× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 45,233.3 | 80,100.0 | 1.77× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 10,710.0 | 17,555.0 | 1.64× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 39,658.7 | 64,916.3 | 1.64× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,240.0 | 34,660.0 | 1.63× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,280.0 | 31,320.0 | 1.62× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,480.0 | 36,420.0 | 1.62× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 10,920.0 | 17,690.0 | 1.62× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,920.0 | 33,740.0 | 1.61× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,080.0 | 33,520.0 | 1.59× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,860.0 | 29,920.0 | 1.59× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 146,766.7 | 232,066.7 | 1.58× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,480.0 | 33,760.0 | 1.57× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,500.0 | 30,620.0 | 1.57× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,520.0 | 30,280.0 | 1.55× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,400.0 | 36,060.0 | 1.54× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,960.0 | 33,820.0 | 1.54× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 150,566.7 | 231,233.3 | 1.54× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 170,300.0 | 261,220.0 | 1.53× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,233.3 | 230,100.0 | 1.53× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 150,500.0 | 229,466.7 | 1.52× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,180.0 | 32,040.0 | 1.51× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 153,300.0 | 231,466.7 | 1.51× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 153,133.3 | 231,166.7 | 1.51× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,060.0 | 34,800.0 | 1.51× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,912.5 | 16,387.5 | 1.50× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,840.0 | 37,200.0 | 1.50× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,360.0 | 34,840.0 | 1.49× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,140.0 | 34,260.0 | 1.48× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 440.0 | 650.0 | 1.48× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,420.0 | 36,020.0 | 1.48× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 11,275.0 | 16,512.5 | 1.46× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,800.0 | 31,860.0 | 1.46× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,400.0 | 35,600.0 | 1.46× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,080.0 | 33,340.0 | 1.44× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 44,066.7 | 63,333.3 | 1.44× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,440.0 | 35,100.0 | 1.44× slower |
| interp **NumPy wins** | 1,024 elements | 8,373.2 | 11,922.3 | 1.42× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 44,666.7 | 63,566.7 | 1.42× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,060.0 | 32,440.0 | 1.41× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,720.0 | 33,360.0 | 1.41× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 19,195.4 | 26,788.9 | 1.40× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,920.0 | 33,300.0 | 1.39× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,740.0 | 37,120.0 | 1.39× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,580.0 | 32,700.0 | 1.39× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,860.0 | 37,220.0 | 1.39× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,180.0 | 33,440.0 | 1.38× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,800.0 | 35,540.0 | 1.38× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,645.5 | 11,863.6 | 1.37× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 8,827.3 | 12,027.3 | 1.36× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,880.0 | 33,860.0 | 1.36× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 8,596.5 | 11,653.5 | 1.36× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,500.0 | 34,400.0 | 1.35× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 482.5 | 647.0 | 1.34× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,700.0 | 33,080.0 | 1.34× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,760.0 | 34,480.0 | 1.34× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,100.0 | 35,800.0 | 1.32× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,980.0 | 36,740.0 | 1.31× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,200.0 | 36,980.0 | 1.31× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,520.0 | 35,840.0 | 1.30× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,900.0 | 35,700.0 | 1.28× slower |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 27,766.6 | 35,430.8 | 1.28× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,560.0 | 23,580.0 | 1.27× slower |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,948.5 | 32,952.0 | 1.27× slower |
| Column-major output: logical or **NumPy wins** | 99 × 331, float64, transposed | 26,191.2 | 33,108.8 | 1.26× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 18,840.0 | 23,640.0 | 1.25× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,520.0 | 23,220.0 | 1.25× slower |
| Column-major output: logical or **NumPy wins** | 128 × 256, float64, transposed | 26,029.4 | 32,220.8 | 1.24× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,040.0 | 27,080.0 | 1.23× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,240.0 | 23,600.0 | 1.23× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,680.0 | 26,560.0 | 1.23× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,840.0 | 27,860.0 | 1.22× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,860.0 | 34,900.0 | 1.21× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,720.0 | 34,340.0 | 1.20× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,460.0 | 24,420.0 | 1.19× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 3,575.0 | 4,243.0 | 1.19× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 10,987.5 | 12,987.5 | 1.18× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,220.0 | 3,805.0 | 1.18× slower |
| hstack: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 15,562.0 | 18,246.5 | 1.17× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,460.0 | 25,100.0 | 1.17× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,360.0 | 27,260.0 | 1.17× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,080.0 | 29,260.0 | 1.17× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,200.0 | 14,150.0 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,060.0 | 27,860.0 | 1.16× slower |
| stack: rank 2, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 | 11,400.0 | 13,100.0 | 1.15× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,060.0 | 27,500.0 | 1.14× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 17,840.0 | 20,380.0 | 1.14× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,620.0 | 27,900.0 | 1.13× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,540.0 | 24,360.0 | 1.13× slower |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 2 × 3 × 3 | 146,219.0 | 165,297.5 | 1.13× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,940.0 | 25,920.0 | 1.13× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,080.0 | 32,840.0 | 1.13× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,520.0 | 25,420.0 | 1.13× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,380.0 | 22,820.0 | 1.12× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 13,654.7 | 15,216.0 | 1.11× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 20,820.0 | 23,200.0 | 1.11× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 2,124.4 | 2,364.2 | 1.11× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,480.0 | 21,620.0 | 1.11× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,625.0 | 4,010.0 | 1.11× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,960.0 | 23,140.0 | 1.10× slower |
| bincount **NumPy wins** | 1,024 elements | 1,453.8 | 1,603.7 | 1.10× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 2,000.0 | 2,200.0 | 1.10× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 2,127.8 | 2,339.4 | 1.10× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 35,380.0 | 38,880.0 | 1.10× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 35,020.0 | 38,440.0 | 1.10× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,433.3 | 55,100.0 | 1.09× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 50,833.3 | 55,433.3 | 1.09× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,560.0 | 22,420.0 | 1.09× slower |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 3 × 3 | 76,198.5 | 83,033.5 | 1.09× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,760.0 | 23,700.0 | 1.09× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,518.2 | 9,254.5 | 1.09× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,760.0 | 26,840.0 | 1.08× slower |
| stack: rank 3, int64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 51,233.3 | 55,533.3 | 1.08× slower |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 32,217.3 | 34,910.0 | 1.08× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 51,200.0 | 55,300.0 | 1.08× slower |
| Column-major output: logical and **NumPy wins** | 99 × 331, float64, transposed | 30,287.5 | 32,704.1 | 1.08× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,700.0 | 12,600.0 | 1.08× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,935.8 | 6,386.7 | 1.08× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 24,960.0 | 26,840.0 | 1.08× slower |
| stack: rank 1, bool, inner step, axis=0 **NumPy wins** | 4,097 elements | 5,612.5 | 6,020.8 | 1.07× slower |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 31,883.9 | 34,189.8 | 1.07× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,322.0 | 15,341.0 | 1.07× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,020.0 | 28,940.0 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 35,360.0 | 37,860.0 | 1.07× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 3 × 5 | 8,800.0 | 9,418.2 | 1.07× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 720.0 | 770.0 | 1.07× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,433.3 | 5,808.3 | 1.07× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,540.0 | 29,440.0 | 1.07× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,080.0 | 24,640.0 | 1.07× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 29,818.7 | 31,831.7 | 1.07× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,100.0 | 23,580.0 | 1.07× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,120.0 | 20,360.0 | 1.06× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 396,703.5 | 422,400.5 | 1.06× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 39,400.0 | 41,920.0 | 1.06× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,409.0 | 12,131.7 | 1.06× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 41,160.0 | 43,760.0 | 1.06× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,020.0 | 20,220.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 141,366.7 | 150,266.7 | 1.06× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 141,500.0 | 150,266.7 | 1.06× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 834,044.5 | 884,568.8 | 1.06× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,960.0 | 28,580.0 | 1.06× slower |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 8,646.7 | 9,165.0 | 1.06× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,660.0 | 31,400.0 | 1.06× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 38,640.0 | 40,780.0 | 1.06× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 38,400.0 | 40,520.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 142,600.0 | 150,466.7 | 1.06× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 74,740.0 | 78,860.0 | 1.06× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,100.0 | 28,580.0 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,200.0 | 18,100.0 | 1.05× slower |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 2 × 3 × 3 | 156,909.0 | 165,117.5 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 39,340.0 | 41,380.0 | 1.05× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,300.0 | 38,180.0 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 73,120.0 | 76,880.0 | 1.05× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,820.0 | 23,940.0 | 1.05× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 24,460.0 | 25,640.0 | 1.05× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 34,680.0 | 36,340.0 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 46,433.3 | 48,500.0 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 47,400.0 | 49,500.0 | 1.04× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,037.5 | 13,612.5 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 52,200.0 | 54,500.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 141,533.3 | 147,633.3 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 47,466.7 | 49,500.0 | 1.04× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,024.7 | 22,945.8 | 1.04× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,100.0 | 25,080.0 | 1.04× slower |
| isclose **NumPy wins** | 128 × 128, strided int64, broadcast column | 70,916.0 | 73,767.8 | 1.04× slower |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,183.0 | 9,551.8 | 1.04× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,860.0 | 23,760.0 | 1.04× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 36,140.0 | 37,520.0 | 1.04× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,320.0 | 24,200.0 | 1.04× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 44,600.0 | 46,260.0 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 46,766.7 | 48,500.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 81.0 | 84.0 | 1.04× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 6,969.5 | 7,227.0 | 1.04× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 844,280.7 | 874,083.8 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,400.0 | 18,000.0 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 34,680.0 | 35,820.0 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 419,599.5 | 433,194.0 | 1.03× slower |
| Contour: minimum identical **NumPy wins** | 16,384 elements | 4,783.3 | 4,933.3 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 34,780.0 | 35,840.0 | 1.03× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,063.5 | 10,369.5 | 1.03× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 633,620.0 | 651,700.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 81.5 | 83.8 | 1.03× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 27,900.0 | 28,660.0 | 1.03× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 36,980.0 | 37,960.0 | 1.03× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 66.3 | 68.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 81.8 | 83.7 | 1.02× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 1,311.0 | 1,343.0 | 1.02× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,275.0 | 10,519.0 | 1.02× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,200.0 | 17,600.0 | 1.02× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,675.0 | 3,760.0 | 1.02× slower |
| unique **NumPy wins** | 1,024 elements | 12,707.0 | 13,000.5 | 1.02× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 853,624.5 | 872,900.3 | 1.02× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,960.0 | 25,520.0 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,680.0 | 37,500.0 | 1.02× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 25,477.8 | 26,008.5 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,200.0 | 26,740.0 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 53,400.0 | 54,500.0 | 1.02× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,720.0 | 25,200.0 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,680.0 | 25,140.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 81.0 | 82.5 | 1.02× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 18,642.9 | 18,985.7 | 1.02× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 174,801.7 | 177,903.3 | 1.02× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,820.0 | 23,220.0 | 1.02× slower |
| Contour: minimum identical **NumPy wins** | 10,000 elements | 2,660.0 | 2,705.0 | 1.02× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 71,540.0 | 72,700.0 | 1.02× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 70,020.0 | 71,120.0 | 1.02× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 66.7 | 67.8 | 1.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 33,480.0 | 33,960.0 | 1.01× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 415,951.0 | 421,892.3 | 1.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 66,960.0 | 67,900.0 | 1.01× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 420,327.2 | 426,200.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 18,742.9 | 19,000.0 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,200.0 | 15,400.0 | 1.01× slower |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 **NumPy wins** | 576 × 3 × 3 | 82,262.0 | 83,341.0 | 1.01× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,280.0 | 29,660.0 | 1.01× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 41,820.0 | 42,360.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 18,757.1 | 18,985.7 | 1.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,440.0 | 28,740.0 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 67,600.0 | 68,220.0 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 83,840.0 | 84,580.0 | 1.01× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,960.0 | 25,180.0 | 1.01× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 68,740.0 | 69,340.0 | 1.01× slower |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,152.5 | 12,248.0 | 1.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 81,620.0 | 82,260.0 | 1.01× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,060.0 | 23,240.0 | 1.01× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 39,840.0 | 40,120.0 | 1.01× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 11,402.0 | 11,480.7 | 1.01× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 894,648.2 | 899,672.2 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,560.0 | 33,720.0 | 1.00× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 36,720.0 | 36,880.0 | 1.00× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,000.0 | 23,100.0 | 1.00× slower |
| pow **NumPy wins** | 1,024 elements | 18,470.0 | 18,546.0 | 1.00× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,100.0 | 25,200.0 | 1.00× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 78,980.0 | 79,220.0 | 1.00× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 37,100.0 | 37,140.0 | 1.00× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,560.0 | 20,580.0 | 1.00× slower |
| power | 1,024 elements | 16,919.5 | 16,875.0 | 1.00× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 37,640.0 | 37,540.0 | 1.00× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 21,480.0 | 21,420.0 | 1.00× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 14,772.0 | 14,728.5 | 1.00× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,350.0 | 14,300.0 | 1.00× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,160.0 | 21,080.0 | 1.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 24,400.0 | 1.00× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 748.0 | 744.5 | 1.00× faster |
| arcsin | 1,024 elements | 6,400.7 | 6,368.2 | 1.01× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 33,480.0 | 33,300.0 | 1.01× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 67,820.0 | 67,420.0 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 24,900.0 | 24,740.0 | 1.01× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 27,980.0 | 27,800.0 | 1.01× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 116,733.7 | 115,944.0 | 1.01× faster |
| argsort | 64 × 64, bool, strided axis 0 | 25,821.7 | 25,639.5 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 41,600.0 | 41,300.0 | 1.01× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 116,773.3 | 115,894.5 | 1.01× faster |
| arcsinh | 1,024 elements | 17,532.5 | 17,400.5 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,081.7 | 9,995.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 50.2 | 49.8 | 1.01× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 37,980.0 | 37,620.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,550.0 | 14,400.0 | 1.01× faster |
| minimum | 35,937 × 1, float64 | 15,703.3 | 15,536.3 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,778.3 | 7,693.5 | 1.01× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 31,440.0 | 31,080.0 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 7,372.2 | 7,287.5 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 8,523.2 | 8,422.5 | 1.01× faster |
| integer operator.power | 1,024 elements, int64 | 2,226.0 | 2,199.7 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 49.5 | 48.9 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 14,900.0 | 1.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 19,542.9 | 19,271.4 | 1.01× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 78,920.0 | 77,800.0 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 7,743.0 | 7,629.0 | 1.01× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 728.5 | 717.5 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 28,520.0 | 28,080.0 | 1.02× faster |
| arccos | 1,024 elements | 6,449.4 | 6,343.9 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 76,940.0 | 75,660.0 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 717.0 | 705.0 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 42,520.0 | 41,800.0 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 72,820.0 | 71,500.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,036.3 | 24,537.5 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,500.0 | 14,200.0 | 1.02× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 35,540.0 | 34,800.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,500.0 | 18,100.0 | 1.02× faster |
| sin out **Below 2.0×** | 512 elements | 2,840.0 | 2,775.0 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,064.0 | 12,762.0 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 747.5 | 728.0 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,088.0 | 12,744.0 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,328.0 | 10,056.0 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,683.5 | 4,553.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,650.0 | 19,100.0 | 1.03× faster |
| log2 | 1,024 elements | 8,654.5 | 8,409.2 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 39,160.0 | 38,040.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 11,584.5 | 11,251.5 | 1.03× faster |
| Array method: tobytes | 3 elements | 100.2 | 97.3 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 73,420.0 | 71,300.0 | 1.03× faster |
| divide: rank 2, same shape, in-place | 2,048 × 3, float64 | 3,126.0 | 3,026.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 9,000.0 | 1.03× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 719.5 | 696.0 | 1.03× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 12,920.0 | 12,498.0 | 1.03× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 9,538.0 | 9,218.0 | 1.03× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 753.5 | 728.0 | 1.04× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,340,000.0 | 5,158,660.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,300.0 | 19,600.0 | 1.04× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,323.2 | 1,277.5 | 1.04× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 13,070.0 | 12,618.0 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 67,380.0 | 65,020.0 | 1.04× faster |
| tan | 1,024 elements | 6,022.9 | 5,800.9 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 18,600.0 | 17,913.8 | 1.04× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,182.0 | 9,800.0 | 1.04× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 40,620.0 | 39,080.0 | 1.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 6,966.7 | 6,700.0 | 1.04× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,804.3 | 9,420.7 | 1.04× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 13,312.0 | 12,784.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,650.0 | 8,300.0 | 1.04× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 41,860.0 | 40,160.0 | 1.04× faster |
| arctan | 1,024 elements | 5,498.5 | 5,273.0 | 1.04× faster |
| sinh | 1,024 elements | 8,087.5 | 7,755.8 | 1.04× faster |
| arctan2 | 1,024 elements | 13,263.5 | 12,714.0 | 1.04× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 25,040.0 | 24,000.0 | 1.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,152.4 | 6,852.4 | 1.04× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 770.0 | 737.5 | 1.04× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,300.0 | 9,856.0 | 1.05× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 720.5 | 689.0 | 1.05× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 737.5 | 705.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 15,100.0 | 1.05× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 696.0 | 665.0 | 1.05× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 724.5 | 692.0 | 1.05× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 728.0 | 695.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,028.6 | 6,709.5 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 44,000.0 | 42,000.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,700.0 | 24,500.0 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 12,742.0 | 12,132.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,209.5 | 6,857.1 | 1.05× faster |
| exp | 1,024 elements | 5,331.5 | 5,070.0 | 1.05× faster |
| log1p | 1,024 elements | 7,153.5 | 6,799.8 | 1.05× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,128.0 | 12,476.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 15,300.0 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,042.0 | 9,540.0 | 1.05× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 729.5 | 692.0 | 1.05× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 12,908.0 | 12,242.0 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,038.0 | 9,520.0 | 1.05× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,241.5 | 13,499.5 | 1.05× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,612.1 | 4,370.7 | 1.06× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 40,955.6 | 38,800.0 | 1.06× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,666.8 | 14,841.2 | 1.06× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,338.0 | 12,618.0 | 1.06× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 63,700.0 | 60,233.3 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 17,100.0 | 1.06× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,975,420.0 | 10,368,900.0 | 1.06× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 722.5 | 682.0 | 1.06× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 727.0 | 686.0 | 1.06× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 748.0 | 704.0 | 1.06× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 13,040.0 | 12,248.0 | 1.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,592.8 | 14,643.5 | 1.06× faster |
| log10 | 1,024 elements | 5,729.2 | 5,379.5 | 1.07× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,706.1 | 3,477.6 | 1.07× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 742.5 | 696.5 | 1.07× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 83,362.5 | 78,187.5 | 1.07× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,178.0 | 9,546.0 | 1.07× faster |
| expm1 | 1,024 elements | 6,037.2 | 5,660.2 | 1.07× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 747.0 | 699.0 | 1.07× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,570.0 | 9,886.0 | 1.07× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 743.0 | 694.5 | 1.07× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,990.0 | 9,328.0 | 1.07× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 19,975.5 | 18,638.0 | 1.07× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 13,098.0 | 12,220.0 | 1.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,418.4 | 3,189.1 | 1.07× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 13,134.0 | 12,252.0 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 37,220.0 | 34,720.0 | 1.07× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 10,130.0 | 9,448.0 | 1.07× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,834.0 | 9,158.0 | 1.07× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 71,700.0 | 66,733.3 | 1.07× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 13,220.0 | 12,302.0 | 1.07× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 71,566.7 | 66,566.7 | 1.08× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 13,166.0 | 12,234.0 | 1.08× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,650.0 | 9,896.0 | 1.08× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,441.7 | 4,124.5 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 61,366.7 | 56,900.0 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,079.3 | 19,541.0 | 1.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,632.4 | 4,288.7 | 1.08× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,714.0 | 9,900.0 | 1.08× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 13,282.0 | 12,270.0 | 1.08× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 708.0 | 654.0 | 1.08× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,670.0 | 12,626.0 | 1.08× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 60,300.0 | 55,633.3 | 1.08× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 24,393.3 | 22,493.8 | 1.08× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 60,633.3 | 55,900.0 | 1.08× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 13,526.0 | 12,468.0 | 1.08× faster |
| log | 1,024 elements | 5,487.5 | 5,052.5 | 1.09× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 60,633.3 | 55,800.0 | 1.09× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 4,182.5 | 3,849.0 | 1.09× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 38,820.0 | 35,720.0 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 9,200.0 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 16,100.0 | 1.09× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,676.0 | 12,580.0 | 1.09× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 38,640.0 | 35,520.0 | 1.09× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,600.0 | 22,600.0 | 1.09× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,486.0 | 12,378.0 | 1.09× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,114.0 | 9,280.0 | 1.09× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 815.5 | 748.0 | 1.09× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 498.5 | 457.0 | 1.09× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 13,354.0 | 12,240.0 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 60,333.3 | 55,300.0 | 1.09× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,100.0 | 9,254.0 | 1.09× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 31,820.0 | 29,140.0 | 1.09× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,374.0 | 1,258.0 | 1.09× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 21,794.7 | 19,949.3 | 1.09× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 10,318.0 | 9,444.0 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 27,560.0 | 25,220.0 | 1.09× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,060.0 | 28,420.0 | 1.09× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 30,866.7 | 28,233.3 | 1.09× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,873.0 | 28,238.8 | 1.09× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 21,414.8 | 19,584.8 | 1.09× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,772.0 | 12,590.0 | 1.09× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 813.0 | 743.0 | 1.09× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 60,733.3 | 55,433.3 | 1.10× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,681,420.0 | 5,178,220.0 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,228.9 | 5,673.4 | 1.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,455.5 | 3,144.9 | 1.10× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 10,578.0 | 9,622.0 | 1.10× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,694.0 | 12,452.0 | 1.10× faster |
| cos | 1,024 elements | 4,126.1 | 3,749.7 | 1.10× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 814.0 | 739.5 | 1.10× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 10,374.0 | 9,412.0 | 1.10× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 735.5 | 666.5 | 1.10× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 4,149.0 | 3,757.0 | 1.10× faster |
| hypot | 1,024 elements | 5,250.3 | 4,747.8 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 21,957.8 | 19,844.9 | 1.11× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 71,700.0 | 64,733.3 | 1.11× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 808.0 | 729.0 | 1.11× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,665.5 | 6,012.5 | 1.11× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,670.0 | 9,622.0 | 1.11× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 733.0 | 661.0 | 1.11× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 60,566.7 | 54,600.0 | 1.11× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,639.8 | 5,981.2 | 1.11× faster |
| Array method: tolist | 3 elements | 131.2 | 118.1 | 1.11× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 13,608.0 | 12,242.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,100.0 | 39,666.7 | 1.11× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 16,829.8 | 15,131.5 | 1.11× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,133.3 | 18,100.0 | 1.11× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,214.0 | 2,888.0 | 1.11× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 57,833.3 | 51,966.7 | 1.11× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,364.0 | 9,312.0 | 1.11× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 58,333.3 | 52,400.0 | 1.11× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 7,316.2 | 6,572.0 | 1.11× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,514.0 | 9,442.0 | 1.11× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,873.3 | 6,172.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 43,333.3 | 38,900.0 | 1.11× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,650.0 | 11,350.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,433.3 | 39,866.7 | 1.11× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,222.0 | 2,888.0 | 1.12× faster |
| sin | 1,024 elements | 4,182.9 | 3,746.9 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,206.6 | 5,557.4 | 1.12× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 13,722.0 | 12,286.0 | 1.12× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,599,720.0 | 10,379,440.0 | 1.12× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,700.0 | 11,362.5 | 1.12× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 813.5 | 727.8 | 1.12× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 744.5 | 665.5 | 1.12× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 10,346.0 | 9,246.0 | 1.12× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,246.0 | 2,900.0 | 1.12× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,936.0 | 9,770.0 | 1.12× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 60,766.7 | 54,233.3 | 1.12× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,738.0 | 9,582.0 | 1.12× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 44,800.0 | 39,966.7 | 1.12× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 45,033.3 | 40,166.7 | 1.12× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,033.3 | 56,166.7 | 1.12× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 63,300.0 | 56,400.0 | 1.12× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 30,433.3 | 27,100.0 | 1.12× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 45,800.0 | 40,766.7 | 1.12× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 45,100.0 | 40,133.3 | 1.12× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 31,166.7 | 27,733.3 | 1.12× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 13,774.0 | 12,256.0 | 1.12× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 20,133.3 | 17,900.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 20,979.7 | 18,646.9 | 1.13× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,918.8 | 9,704.0 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 21,110.2 | 18,737.9 | 1.13× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,704.0 | 9,500.0 | 1.13× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,433.3 | 56,266.7 | 1.13× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 46,200.0 | 40,966.7 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,991.5 | 74,468.3 | 1.13× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 13,826.0 | 12,256.0 | 1.13× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 45,300.0 | 40,100.0 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,500.0 | 8,400.0 | 1.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,950.0 | 14,100.0 | 1.13× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 11,279.7 | 9,946.5 | 1.13× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 63,533.3 | 55,933.3 | 1.14× faster |
| sort | 64 × 64, bool, strided axis 0 | 22,913.7 | 20,161.7 | 1.14× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,033.3 | 27,266.7 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 257.8 | 226.4 | 1.14× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 10,530.0 | 9,242.0 | 1.14× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,110.8 | 8,867.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 125.5 | 110.0 | 1.14× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 59,633.3 | 52,266.7 | 1.14× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 756.5 | 663.0 | 1.14× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,333.3 | 4,670.8 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,256.2 | 66,702.5 | 1.14× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,818.7 | 5,961.7 | 1.14× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 21,962.9 | 19,197.7 | 1.14× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 13,162.5 | 11,500.0 | 1.14× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,871.0 | 10,337.5 | 1.15× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,848.0 | 9,446.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,856.5 | 57,168.7 | 1.15× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 30,800.0 | 26,733.3 | 1.15× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 153,859.0 | 133,373.0 | 1.15× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 101,966.7 | 88,333.3 | 1.15× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 29,766.7 | 25,766.7 | 1.16× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 64,366.7 | 55,700.0 | 1.16× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,266.2 | 9,739.2 | 1.16× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 13,250.0 | 11,450.0 | 1.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 34,433.3 | 29,733.3 | 1.16× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 12,222.5 | 10,550.5 | 1.16× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 11,352.8 | 9,797.7 | 1.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 34,533.3 | 29,800.0 | 1.16× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,244.8 | 18,292.0 | 1.16× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 24,932.5 | 21,440.0 | 1.16× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 7,128.2 | 6,125.2 | 1.16× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 74,800.0 | 64,266.7 | 1.16× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 816.5 | 701.5 | 1.16× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 827.0 | 710.5 | 1.16× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 819.5 | 703.0 | 1.17× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,787.5 | 5,821.3 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,000.0 | 1.17× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 61,900.0 | 53,000.0 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 130.3 | 111.5 | 1.17× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 145,400.0 | 124,433.3 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,580.3 | 9,042.3 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 267.5 | 228.5 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 35,333.3 | 30,166.7 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 34,633.3 | 29,566.7 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 920.0 | 1.17× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,943.3 | 5,913.2 | 1.17× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 102,000.0 | 86,833.3 | 1.17× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 5,537.5 | 4,708.3 | 1.18× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,006.0 | 854.2 | 1.18× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 20,133.9 | 17,092.0 | 1.18× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,804.0 | 13,414.0 | 1.18× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 836.0 | 709.5 | 1.18× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,852.0 | 12,572.0 | 1.18× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,901.0 | 11,747.0 | 1.18× faster |
| Arguments: bincount minlength | 512 elements | 1,030.0 | 870.0 | 1.18× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,636.4 | 8,136.4 | 1.18× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 80,003.5 | 67,519.5 | 1.18× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 146,800.0 | 123,666.7 | 1.19× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,687.5 | 8,995.2 | 1.19× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 21,694.3 | 18,256.6 | 1.19× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 40,629.6 | 34,145.4 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 326.3 | 274.0 | 1.19× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 85,566.7 | 71,800.0 | 1.19× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,527.3 | 7,990.9 | 1.19× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,488.0 | 1,248.0 | 1.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,931.0 | 5,812.3 | 1.19× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,609.5 | 8,883.5 | 1.19× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 20,545.8 | 17,196.8 | 1.19× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 20,136.4 | 16,827.3 | 1.20× faster |
| Array method: tolist | 1,024 elements | 14,674.5 | 12,241.0 | 1.20× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 13,078.5 | 10,903.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,460.0 | 1,216.0 | 1.20× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 20,136.4 | 16,763.6 | 1.20× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 64,366.7 | 53,566.7 | 1.20× faster |
| Array method: transpose | 3 elements | 278.7 | 231.7 | 1.20× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,732.5 | 1,437.0 | 1.21× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 40,297.5 | 33,377.3 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,630.7 | 46,901.8 | 1.21× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 43,336.6 | 35,833.4 | 1.21× faster |
| Contour: read-only buffer | 100 × 2, float64 | 576.5 | 475.5 | 1.21× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 558,130.3 | 459,118.0 | 1.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 140,566.7 | 115,466.7 | 1.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 12,212.5 | 10,012.5 | 1.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,154.5 | 8,318.2 | 1.22× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 49,766.7 | 40,733.3 | 1.22× faster |
| ravel multi index | 3 elements | 1,211.7 | 989.5 | 1.22× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 594.0 | 485.0 | 1.22× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 40,764.2 | 33,261.3 | 1.23× faster |
| Array method: reshape | 1,024 elements | 210.0 | 171.2 | 1.23× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,291.5 | 16,540.5 | 1.23× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 83,766.7 | 68,266.7 | 1.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,094,100.0 | 4,143,540.0 | 1.23× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,872.8 | 453,584.0 | 1.23× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 33,333.3 | 27,100.0 | 1.23× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,644.2 | 1,336.2 | 1.23× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 12,325.0 | 10,012.5 | 1.23× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 33,466.7 | 27,133.3 | 1.23× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 10,109.1 | 8,181.8 | 1.24× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,733.0 | 1,401.0 | 1.24× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 16,905.5 | 13,659.5 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,641.8 | 2,133.6 | 1.24× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 47,366.7 | 38,166.7 | 1.24× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 26,812.0 | 21,600.0 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 141,800.0 | 113,866.7 | 1.25× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 47,533.3 | 38,166.7 | 1.25× faster |
| squared length | 16,384 values, packed bool | 817.5 | 656.3 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 193.8 | 155.2 | 1.25× faster |
| logical or | 1,024 elements | 1,539.3 | 1,231.9 | 1.25× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,242.5 | 20,197.5 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,440,840.0 | 8,350,700.0 | 1.25× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 67,400.0 | 53,833.3 | 1.25× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 142,100.0 | 113,400.0 | 1.25× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 52,200.0 | 41,600.0 | 1.25× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,587.5 | 13,212.5 | 1.26× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 14,242.9 | 11,328.6 | 1.26× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,200.0 | 11,285.7 | 1.26× faster |
| Contour: read-only buffer | 36 × 2, float64 | 564.5 | 448.5 | 1.26× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 49,266.7 | 39,133.3 | 1.26× faster |
| Contour: read-only buffer | 12 × 2, float64 | 564.5 | 448.0 | 1.26× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,421.0 | 2,708.2 | 1.26× faster |
| Arguments: interp boundaries | 512 elements | 3,185.0 | 2,520.0 | 1.26× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,575.0 | 13,112.5 | 1.26× faster |
| Arguments: tobytes order | 8 × 3, float64 | 375.0 | 296.5 | 1.26× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 18,614.3 | 14,714.3 | 1.27× faster |
| squared length | 16,384 values, stepped bool | 7,291.3 | 5,762.3 | 1.27× faster |
| count nonzero | 16,384 values, packed bool | 807.0 | 637.7 | 1.27× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 77,300.0 | 61,033.3 | 1.27× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 49,733.3 | 39,266.7 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 90,900.0 | 71,700.0 | 1.27× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 76,700.0 | 60,433.3 | 1.27× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,218.2 | 16,709.1 | 1.27× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 11,622.9 | 9,152.6 | 1.27× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,741.3 | 3,726.2 | 1.27× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 168,580.0 | 132,460.0 | 1.27× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,281.8 | 16,718.2 | 1.27× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,767.0 | 1,387.2 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 138,966.7 | 109,100.0 | 1.27× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 143,333.3 | 112,300.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 137,600.0 | 107,766.7 | 1.28× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,156.0 | 16,536.0 | 1.28× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,616.5 | 9,853.5 | 1.28× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 139,433.3 | 108,866.7 | 1.28× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 77,900.0 | 60,666.7 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 79,000.0 | 61,400.0 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 140,400.0 | 108,900.0 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 140,366.7 | 108,766.7 | 1.29× faster |
| logical and | 1,024 elements | 1,516.6 | 1,175.0 | 1.29× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,776.8 | 4,475.5 | 1.29× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,487.5 | 10,437.5 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 46,966.7 | 36,300.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 47,866.7 | 36,866.7 | 1.30× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 86,700.0 | 66,766.7 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,833.3 | 8,333.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 47,166.7 | 36,266.7 | 1.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,210.0 | 930.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 48,066.7 | 36,900.0 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,434.8 | 1,101.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 19,157.1 | 14,700.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 47,466.7 | 36,400.0 | 1.30× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,875.0 | 10,637.5 | 1.30× faster |
| Contour: minimum identical | 4,096 elements | 1,560.4 | 1,193.7 | 1.31× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 861.5 | 658.5 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 48,333.3 | 36,933.3 | 1.31× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 48,466.7 | 37,033.3 | 1.31× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 595.0 | 454.5 | 1.31× faster |
| arange: integer step float dtype | 10,000 elements | 5,038.8 | 3,845.2 | 1.31× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,710.0 | 2,830.0 | 1.31× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,900.0 | 13,650.0 | 1.31× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,849.0 | 1,405.3 | 1.32× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,950.0 | 13,600.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,643.5 | 10,335.3 | 1.32× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 724.3 | 548.5 | 1.32× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 838.0 | 634.0 | 1.32× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,852.8 | 1,400.7 | 1.32× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 508.6 | 384.4 | 1.32× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,838.2 | 1,388.0 | 1.32× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 146,266.7 | 110,366.7 | 1.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 6,857.1 | 5,171.4 | 1.33× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,664.5 | 1,253.3 | 1.33× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 48,233.3 | 36,300.0 | 1.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,176.2 | 5,395.2 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,648.4 | 2,741.8 | 1.33× faster |
| Array method: transpose | 1,024 elements | 270.3 | 202.8 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| in-place power | 1,024 elements | 1,200.0 | 900.0 | 1.33× faster |
| integer maximum | 1,024 elements, int64 | 812.9 | 609.2 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,758.7 | 10,306.8 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 136.5 | 102.0 | 1.34× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 14,750.0 | 11,012.5 | 1.34× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 10,900.0 | 8,133.3 | 1.34× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,678.0 | 9,441.0 | 1.34× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 5,717.2 | 4,256.6 | 1.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 507.8 | 377.3 | 1.35× faster |
| searchsorted | 1,024 elements | 14,720.5 | 10,929.0 | 1.35× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,662.5 | 10,875.0 | 1.35× faster |
| arange: float stop | 10,000 elements | 5,099.7 | 3,781.3 | 1.35× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 68,600.0 | 50,833.3 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.5 | 133.7 | 1.35× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,233.3 | 51,266.7 | 1.35× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 18,766.7 | 13,866.7 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,672.7 | 2,710.9 | 1.35× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 18,666.7 | 13,766.7 | 1.36× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 22,527.3 | 16,609.1 | 1.36× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 11,075.0 | 8,162.5 | 1.36× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,894.7 | 2,866.7 | 1.36× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,887.5 | 8,012.5 | 1.36× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 22,690.9 | 16,690.9 | 1.36× faster |
| arange: integer step | 10,000 elements | 3,689.0 | 2,713.5 | 1.36× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 872.5 | 641.0 | 1.36× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 629.0 | 461.2 | 1.36× faster |
| integer minimum | 1,024 elements, int64 | 814.6 | 597.3 | 1.36× faster |
| arange: fractional step | 10,000 elements | 5,152.3 | 3,774.0 | 1.37× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,212.5 | 8,212.5 | 1.37× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 69,000.0 | 50,533.3 | 1.37× faster |
| Array method: reshape | 3 elements | 210.2 | 153.7 | 1.37× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 868.0 | 634.5 | 1.37× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 833.5 | 609.0 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 477.8 | 348.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 143,666.7 | 104,833.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,528.6 | 14,242.9 | 1.37× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 480.0 | 350.0 | 1.37× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,547.3 | 6,957.5 | 1.37× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 640,586.5 | 466,792.7 | 1.37× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 143,000.0 | 104,133.3 | 1.37× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 143,033.3 | 103,966.7 | 1.38× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 13,862.5 | 10,075.0 | 1.38× faster |
| arange: float dtype | 10,000 elements | 5,025.0 | 3,650.8 | 1.38× faster |
| arange: descending float | 10,000 elements | 5,207.7 | 3,780.0 | 1.38× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,466.7 | 3,966.7 | 1.38× faster |
| random.rand | 1,024 elements | 7,353.0 | 5,333.3 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 19,642.9 | 14,228.6 | 1.38× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,700.0 | 6,290.9 | 1.38× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,418.5 | 1,025.5 | 1.38× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,448.0 | 6,830.3 | 1.38× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 71,566.7 | 51,733.3 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 141,866.7 | 102,500.0 | 1.38× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 848.0 | 612.5 | 1.38× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 837.0 | 604.5 | 1.38× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 11,825.0 | 8,537.5 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 19,371.4 | 13,985.7 | 1.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 5,414.3 | 3,900.0 | 1.39× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 65,666.7 | 47,300.0 | 1.39× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 13,000.0 | 9,362.5 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 137,666.7 | 99,133.3 | 1.39× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,514.3 | 14,042.9 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,500.0 | 14,028.6 | 1.39× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 643,473.5 | 462,903.7 | 1.39× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 259.8 | 186.8 | 1.39× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 11,637.5 | 8,362.5 | 1.39× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 11,837.5 | 8,500.0 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 5,452.4 | 3,914.3 | 1.39× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,940.0 | 1,390.0 | 1.40× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 836.0 | 598.5 | 1.40× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,100.0 | 14,371.4 | 1.40× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,800.0 | 6,290.9 | 1.40× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 5,452.4 | 3,895.2 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,600.0 | 4,000.0 | 1.40× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,662.5 | 10,462.5 | 1.40× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 139,700.0 | 99,666.7 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 47,233.3 | 33,600.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 138,466.7 | 98,466.7 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,714.3 | 14,014.3 | 1.41× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,250.0 | 10,125.0 | 1.41× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 15,025.0 | 10,662.5 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 19,900.0 | 14,114.3 | 1.41× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 792.7 | 562.2 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,267.8 | 1,605.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,269.2 | 1,605.5 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 47,766.7 | 33,766.7 | 1.41× faster |
| Arguments: empty dtype | 8 × 3, int64 | 264.0 | 186.5 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,618.4 | 2,555.9 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,595.9 | 6,772.3 | 1.42× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,719.3 | 2,622.8 | 1.42× faster |
| arange: integer step float dtype | 576 elements | 697.7 | 491.7 | 1.42× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,709.1 | 7,545.5 | 1.42× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,433.3 | 12,966.7 | 1.42× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,750.0 | 10,375.0 | 1.42× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,044.0 | 8,468.5 | 1.42× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 140,487.5 | 98,759.0 | 1.42× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 64,700.0 | 45,466.7 | 1.42× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 142,733.3 | 100,300.0 | 1.42× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 5,716.7 | 4,016.7 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 47,133.3 | 33,100.0 | 1.42× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,151.5 | 8,531.0 | 1.42× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 98,933.3 | 69,400.0 | 1.43× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,745.5 | 7,536.4 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 98,900.0 | 69,333.3 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 99,833.3 | 69,900.0 | 1.43× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,676.0 | 1,172.3 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 98,966.7 | 69,166.7 | 1.43× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 32,866.7 | 22,966.7 | 1.43× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 977.5 | 683.0 | 1.43× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 977.5 | 683.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 100,166.7 | 69,933.3 | 1.43× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 12,574.0 | 8,776.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 47,033.3 | 32,800.0 | 1.43× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,987.5 | 10,450.0 | 1.43× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,150.0 | 9,862.5 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 98,600.0 | 68,700.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 100,333.3 | 69,833.3 | 1.44× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 9,209.1 | 6,409.1 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 48,233.3 | 33,566.7 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 48,666.7 | 33,866.7 | 1.44× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 8,563.6 | 5,954.5 | 1.44× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,133.5 | 2,177.7 | 1.44× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 675.0 | 468.8 | 1.44× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 146,033.3 | 101,333.3 | 1.44× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,600.0 | 12,900.0 | 1.44× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 629.7 | 436.8 | 1.44× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 634.2 | 439.8 | 1.44× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,190.0 | 11,212.0 | 1.44× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 8,600.0 | 5,945.5 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 49,566.7 | 34,266.7 | 1.45× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 9,236.4 | 6,381.8 | 1.45× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 33,500.0 | 23,133.3 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,656.2 | 2,523.4 | 1.45× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,244.5 | 2,239.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 143,966.7 | 99,266.7 | 1.45× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 557.8 | 384.4 | 1.45× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,862.5 | 10,237.5 | 1.45× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 9,045.5 | 6,227.3 | 1.45× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 15,087.5 | 10,375.0 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,361.5 | 1,623.0 | 1.46× faster |
| float64 | scalar 1,024 | 139.5 | 95.8 | 1.46× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,770.8 | 3,958.3 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 100,266.7 | 68,733.3 | 1.46× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 72,981.5 | 50,017.0 | 1.46× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,212.5 | 10,425.0 | 1.46× faster |
| allclose | 128 × 128, strided float64, broadcast column | 75,159.3 | 51,452.5 | 1.46× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 990.0 | 676.0 | 1.46× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 11,163.6 | 7,609.1 | 1.47× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 11,190.9 | 7,618.2 | 1.47× faster |
| isclose | 128 × 128, strided float64, broadcast column | 72,958.5 | 49,654.8 | 1.47× faster |
| float64 | scalar 3 | 139.0 | 94.5 | 1.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,413.5 | 2,319.0 | 1.47× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,729.2 | 3,891.7 | 1.47× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 10,466.7 | 7,100.0 | 1.47× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 9,145.5 | 6,200.0 | 1.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,681.8 | 5,881.8 | 1.48× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 973.5 | 659.5 | 1.48× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 556.3 | 376.6 | 1.48× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,940.0 | 1,990.0 | 1.48× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,351.5 | 2,268.5 | 1.48× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 15,700.0 | 10,612.5 | 1.48× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 10,366.7 | 7,000.0 | 1.48× faster |
| Arguments: ravel multi index modes | 8 elements | 1,062.3 | 717.2 | 1.48× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,863.6 | 5,981.8 | 1.48× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 18,700.0 | 12,600.0 | 1.48× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 9,227.3 | 6,209.1 | 1.49× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 18,500.0 | 12,433.3 | 1.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,445.3 | 3,655.5 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,481.0 | 5,019.0 | 1.49× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 564.3 | 378.3 | 1.49× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,590.9 | 5,754.5 | 1.49× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,349.2 | 2,912.5 | 1.49× faster |
| sqrt | 1,024 elements | 1,153.7 | 772.2 | 1.49× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,391.8 | 3,605.5 | 1.50× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,350.0 | 12,916.7 | 1.50× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,183.3 | 12,783.3 | 1.50× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,090.9 | 8,054.5 | 1.50× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,440.5 | 6,952.2 | 1.50× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 10,691.2 | 7,118.7 | 1.50× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,563.6 | 8,363.6 | 1.50× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 9,300.0 | 6,190.9 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 49,766.7 | 33,100.0 | 1.50× faster |
| Contour: minimum identical | 2,048 elements | 989.7 | 657.7 | 1.50× faster |
| Array method: prod | 1,024 elements | 1,862.5 | 1,237.2 | 1.51× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 641.5 | 426.0 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,085.7 | 12,671.4 | 1.51× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 810.2 | 536.3 | 1.51× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 812.0 | 536.5 | 1.51× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 16,025.0 | 10,587.5 | 1.51× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,628.6 | 5,038.1 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 19,400.0 | 12,800.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,557.1 | 4,985.7 | 1.52× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,872.7 | 8,481.8 | 1.52× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,979.2 | 3,933.3 | 1.52× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 11,687.2 | 7,677.3 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 19,671.4 | 12,900.0 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,071.4 | 13,157.1 | 1.53× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,513.8 | 988.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,714.3 | 5,038.1 | 1.53× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,740,320.0 | 3,093,160.0 | 1.53× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,409.1 | 9,400.0 | 1.53× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,145.5 | 9,222.0 | 1.53× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 819.2 | 534.0 | 1.53× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,556.6 | 2,968.0 | 1.54× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 6,050.0 | 3,937.5 | 1.54× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,003.0 | 652.5 | 1.54× faster |
| where(condition): 1d | 8 elements | 400.0 | 260.0 | 1.54× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,033.5 | 671.5 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,742.9 | 5,028.6 | 1.54× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 834.2 | 541.0 | 1.54× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 747,082.2 | 483,616.7 | 1.54× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 9,533.3 | 6,166.7 | 1.55× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 14,863.6 | 9,600.0 | 1.55× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,709.1 | 9,490.9 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 35,300.0 | 22,733.3 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,848.0 | 3,764.1 | 1.55× faster |
| count nonzero | 1,024 elements | 988.3 | 636.0 | 1.55× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 673.2 | 433.2 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Contour: isfinite all | 16,384 elements | 4,591.7 | 2,950.0 | 1.56× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,772.7 | 6,909.1 | 1.56× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 695.8 | 446.0 | 1.56× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 523.0 | 335.3 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,971.4 | 5,109.5 | 1.56× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,645.5 | 6,818.2 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,557.1 | 12,514.3 | 1.56× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,819.0 | 5,000.0 | 1.56× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 804.0 | 513.5 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,485.7 | 12,442.9 | 1.57× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,072.7 | 9,609.1 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,040.5 | 662.0 | 1.57× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,427.3 | 7,900.0 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 35,666.7 | 22,633.3 | 1.58× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,022.0 | 648.0 | 1.58× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,725,320.0 | 6,162,300.0 | 1.58× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,408.6 | 3,425.0 | 1.58× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,463.6 | 2,190.9 | 1.58× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 748,732.0 | 473,454.0 | 1.58× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,971.4 | 3,771.4 | 1.58× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 1,222.7 | 771.5 | 1.58× faster |
| greater equal | 1,024 elements | 691.4 | 435.5 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 35,100.0 | 22,100.0 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 8,061.9 | 5,071.4 | 1.59× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 13,706.5 | 8,621.5 | 1.59× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 815.0 | 512.5 | 1.59× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,350.0 | 12,166.7 | 1.59× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,421.1 | 3,408.6 | 1.59× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,971.4 | 3,742.9 | 1.60× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 684.5 | 429.0 | 1.60× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 514.8 | 322.5 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 19,800.0 | 12,400.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,813.3 | 3,012.5 | 1.60× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 35,366.7 | 22,133.3 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 498.4 | 311.7 | 1.60× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,404.5 | 8,382.5 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Arguments: empty dtype | 512 × 3, int64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,290.9 | 6,400.0 | 1.61× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,790.9 | 6,709.1 | 1.61× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,481.8 | 8,381.8 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,014.3 | 12,442.9 | 1.61× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,100.0 | 8,754.5 | 1.61× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,545.5 | 6,545.5 | 1.61× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 9,400.0 | 5,833.3 | 1.61× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,981.0 | 3,709.5 | 1.61× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,818.2 | 6,709.1 | 1.61× faster |
| less equal | 1,024 elements | 702.8 | 435.3 | 1.61× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 848.5 | 525.5 | 1.61× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,418.2 | 8,309.1 | 1.61× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,687.5 | 5,375.0 | 1.62× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 6,076.2 | 3,752.4 | 1.62× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,884.5 | 1,163.7 | 1.62× faster |
| logical not | 1,024 elements | 1,184.7 | 731.4 | 1.62× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,890.9 | 6,718.2 | 1.62× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,433.3 | 6,433.3 | 1.62× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,470.5 | 8,297.5 | 1.62× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 25,125.0 | 15,475.0 | 1.62× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 542.0 | 333.7 | 1.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 73,033.3 | 44,966.7 | 1.62× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,014.1 | 2,471.1 | 1.62× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,225.0 | 7,525.0 | 1.62× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 25,700.0 | 15,812.5 | 1.63× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 478.3 | 294.2 | 1.63× faster |
| Output reuse: positive **Below 2.0×** | 512 × 3, float64 | 859.7 | 528.2 | 1.63× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 490.0 | 301.0 | 1.63× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 478.3 | 293.7 | 1.63× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 78,533.3 | 48,200.0 | 1.63× faster |
| sqrt out **Below 2.0×** | 512 elements | 815.0 | 500.0 | 1.63× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 675.5 | 414.2 | 1.63× faster |
| arange: float stop | 576 elements | 736.2 | 451.3 | 1.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 3,800.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 34,433.3 | 21,100.0 | 1.63× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 25,787.5 | 15,800.0 | 1.63× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,036.4 | 7,372.7 | 1.63× faster |
| Arguments: sort axis | 512 × 3, float64 | 27,975.0 | 17,135.0 | 1.63× faster |
| iterable | 1,024 elements | 132.7 | 81.2 | 1.63× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 11,081.8 | 6,781.8 | 1.63× faster |
| Array method: ravel | 3 elements | 145.1 | 88.8 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 35,366.7 | 21,633.3 | 1.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 75,500.0 | 46,166.7 | 1.64× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.5 | 285.2 | 1.64× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,849.5 | 7,242.7 | 1.64× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 365,977.8 | 223,604.0 | 1.64× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 890.5 | 544.0 | 1.64× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 12,015.0 | 7,339.5 | 1.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 35,266.7 | 21,533.3 | 1.64× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 210,520.0 | 128,480.0 | 1.64× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 706.5 | 431.0 | 1.64× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,747.4 | 2,286.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 145.5 | 88.7 | 1.64× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 559.7 | 340.8 | 1.64× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 10,428.6 | 6,347.6 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 35,300.0 | 21,466.7 | 1.64× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,366.7 | 6,300.0 | 1.65× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 21,831.5 | 13,266.0 | 1.65× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,290.9 | 8,672.7 | 1.65× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 34,866.7 | 21,133.3 | 1.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 36,133.3 | 21,900.0 | 1.65× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 25,575.0 | 15,487.5 | 1.65× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,350.0 | 4,450.0 | 1.65× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,775.0 | 5,312.5 | 1.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 10,509.5 | 6,361.9 | 1.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 74,466.7 | 45,033.3 | 1.65× faster |
| Contour: bound column add | 1,000 × 2, float64 | 895.5 | 541.5 | 1.65× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 18,523.0 | 11,199.7 | 1.65× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,963.6 | 6,627.3 | 1.65× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 857.5 | 518.0 | 1.66× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,575.0 | 4,575.0 | 1.66× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 709.5 | 428.5 | 1.66× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,463.6 | 6,318.2 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 35,000.0 | 21,133.3 | 1.66× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 830.0 | 501.0 | 1.66× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 869.0 | 524.5 | 1.66× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 680.0 | 410.0 | 1.66× faster |
| arange | 1,024 elements | 761.5 | 458.8 | 1.66× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,466.7 | 5,700.0 | 1.66× faster |
| logical xor | 1,024 elements | 2,098.6 | 1,263.1 | 1.66× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 10,538.1 | 6,342.9 | 1.66× faster |
| squared length | 128 values, stepped bool | 325.3 | 195.7 | 1.66× faster |
| arange: bool | 1 elements | 270.5 | 162.8 | 1.66× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,171.0 | 704.5 | 1.66× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 75,233.3 | 45,233.3 | 1.66× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,545.8 | 3,333.3 | 1.66× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 35,233.3 | 21,166.7 | 1.66× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 350.0 | 210.0 | 1.67× faster |
| iterable | 3 elements | 133.7 | 80.3 | 1.67× faster |
| in-place power | 3 elements | 500.0 | 300.0 | 1.67× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,519.0 | 4,509.5 | 1.67× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 79,933.3 | 47,933.3 | 1.67× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 115,459.0 | 69,232.7 | 1.67× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 10,604.8 | 6,352.4 | 1.67× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,400.0 | 2,036.4 | 1.67× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,418.2 | 7,436.4 | 1.67× faster |
| greater | 1,024 elements | 716.2 | 428.4 | 1.67× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,361.3 | 3,804.3 | 1.67× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,154.5 | 7,263.6 | 1.67× faster |
| equal | 1,024 elements | 718.3 | 429.1 | 1.67× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,731.5 | 2,228.5 | 1.67× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 115,956.2 | 69,242.2 | 1.67× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 724.0 | 432.0 | 1.68× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 855.0 | 509.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,500.0 | 4,466.7 | 1.68× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 472.2 | 281.2 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 543.0 | 323.2 | 1.68× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,295.3 | 771.0 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,011.7 | 3,576.2 | 1.68× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,866.7 | 4,083.3 | 1.68× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,150.0 | 4,837.5 | 1.68× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,164.5 | 690.5 | 1.69× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 81,800.0 | 48,500.0 | 1.69× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,333.3 | 5,533.3 | 1.69× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,018.8 | 602.8 | 1.69× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 81,466.7 | 48,200.0 | 1.69× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 373,681.2 | 221,063.2 | 1.69× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 420.0 | 1.69× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,536.4 | 2,090.9 | 1.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 557.8 | 329.7 | 1.69× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 7,333.3 | 4,333.3 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,069.1 | 3,584.4 | 1.69× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 563.2 | 332.5 | 1.69× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 375,154.2 | 221,297.0 | 1.70× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 678.8 | 400.2 | 1.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,264.6 | 2,512.3 | 1.70× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 901.0 | 530.5 | 1.70× faster |
| arange: bool | 2 elements | 277.0 | 163.0 | 1.70× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,290.9 | 7,227.3 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,604.8 | 4,471.4 | 1.70× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,167.5 | 685.5 | 1.70× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,166.7 | 11,250.0 | 1.70× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 664.5 | 390.0 | 1.70× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,712.5 | 5,112.5 | 1.70× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 636.0 | 373.0 | 1.71× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 450.0 | 263.5 | 1.71× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,133.3 | 5,933.3 | 1.71× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,625.0 | 5,044.7 | 1.71× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,296.9 | 2,512.3 | 1.71× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 379,248.7 | 221,654.5 | 1.71× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,645.5 | 3,881.8 | 1.71× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 463.7 | 270.8 | 1.71× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 680.0 | 397.0 | 1.71× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 746.0 | 435.5 | 1.71× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,766.7 | 3,950.0 | 1.71× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 34,333.3 | 20,033.3 | 1.71× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,205.5 | 2,453.5 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,700.0 | 4,490.5 | 1.71× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,160.5 | 676.5 | 1.72× faster |
| nvarray | 3 elements | 180.4 | 105.1 | 1.72× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 672.0 | 391.5 | 1.72× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 3,705.3 | 2,157.9 | 1.72× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 736.3 | 428.7 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,671.4 | 4,466.7 | 1.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,307.7 | 2,507.7 | 1.72× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 380,052.5 | 221,197.5 | 1.72× faster |
| less | 1,024 elements | 726.8 | 423.0 | 1.72× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 35,233.3 | 20,500.0 | 1.72× faster |
| Arguments: unique equal nan | 512 elements | 12,900.0 | 7,500.0 | 1.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,727.8 | 12,627.8 | 1.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,320.0 | 2,507.7 | 1.72× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,152.5 | 669.0 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,766.7 | 4,504.8 | 1.72× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,039.1 | 2,920.7 | 1.73× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 458.5 | 265.8 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,374.6 | 1,955.9 | 1.73× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,854.5 | 3,972.7 | 1.73× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,871.0 | 4,559.5 | 1.73× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 740.0 | 428.5 | 1.73× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,933.6 | 3,435.2 | 1.73× faster |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,482.8 | 858.2 | 1.73× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 442.7 | 256.2 | 1.73× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,969.0 | 10,399.5 | 1.73× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 510.0 | 295.0 | 1.73× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,178.5 | 681.5 | 1.73× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 764.0 | 441.5 | 1.73× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 602.8 | 348.2 | 1.73× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 834.5 | 482.0 | 1.73× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 35,666.7 | 20,600.0 | 1.73× faster |
| not equal | 1,024 elements | 773.2 | 446.4 | 1.73× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 811.0 | 468.0 | 1.73× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,515.3 | 1,451.2 | 1.73× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 560.3 | 323.2 | 1.73× faster |
| fmin.different | 1,024 elements | 991.0 | 571.2 | 1.73× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,066.7 | 5,800.0 | 1.74× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,167.5 | 672.5 | 1.74× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,934.0 | 3,418.0 | 1.74× faster |
| integer absolute | 1,024 elements, int64 | 992.4 | 571.5 | 1.74× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 762.5 | 439.0 | 1.74× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 815.5 | 469.5 | 1.74× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,223.4 | 704.3 | 1.74× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,250.0 | 719.5 | 1.74× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 746.5 | 429.5 | 1.74× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 439.8 | 253.0 | 1.74× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 438,840.0 | 252,440.0 | 1.74× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,679.2 | 3,266.7 | 1.74× faster |
| integer abs | 1,024 elements, int64 | 994.3 | 571.6 | 1.74× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 750.5 | 431.0 | 1.74× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,155.5 | 10,419.0 | 1.74× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 547.0 | 313.8 | 1.74× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 754.0 | 432.0 | 1.75× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,368.0 | 783.8 | 1.75× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 748.0 | 428.5 | 1.75× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,535.8 | 879.8 | 1.75× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 606.7 | 347.5 | 1.75× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,537.0 | 3,170.7 | 1.75× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,347.0 | 3,633.5 | 1.75× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 777.5 | 445.0 | 1.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 35,500.0 | 20,300.0 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,938.1 | 4,538.1 | 1.75× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 579.0 | 331.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 560.3 | 320.0 | 1.75× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 788.0 | 450.0 | 1.75× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,341.0 | 2,477.7 | 1.75× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 334.8 | 191.0 | 1.75× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,733.3 | 3,841.7 | 1.75× faster |
| Column-major output: less | 15 × 9, float64, transposed | 503.0 | 286.8 | 1.75× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,447.3 | 8,802.7 | 1.75× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 8,014.3 | 4,566.7 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,446.5 | 1,961.7 | 1.76× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 768.0 | 437.0 | 1.76× faster |
| where | 1,024 elements | 1,941.4 | 1,104.6 | 1.76× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 773.5 | 440.0 | 1.76× faster |
| fmax | 1,024 elements | 987.5 | 561.5 | 1.76× faster |
| integer power | 3 elements, int64 | 408.2 | 232.0 | 1.76× faster |
| random.uniform | 1,024 elements | 9,550.0 | 5,427.0 | 1.76× faster |
| true divide | 1,024 elements | 1,136.9 | 646.0 | 1.76× faster |
| zeros | 1,024 elements | 285.2 | 161.9 | 1.76× faster |
| arange: fractional step | 576 elements | 783.5 | 444.2 | 1.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 38,366.5 | 21,744.0 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,590.8 | 1,467.7 | 1.77× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 876.5 | 496.5 | 1.77× faster |
| fmin | 1,024 elements | 1,076.0 | 609.5 | 1.77× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 555.3 | 314.5 | 1.77× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 544.8 | 308.5 | 1.77× faster |
| arange: integer step | 576 elements | 687.0 | 389.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,360.0 | 770.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,663.7 | 3,205.1 | 1.77× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 17,937.5 | 10,137.5 | 1.77× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,850.0 | 5,000.0 | 1.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,598.5 | 1,467.7 | 1.77× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 556.8 | 314.2 | 1.77× faster |
| integer pow | 3 elements, int64 | 407.2 | 229.7 | 1.77× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,372.5 | 3,594.5 | 1.77× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,041.0 | 4,532.5 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 585.0 | 328.5 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,300.0 | 1.78× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 855.5 | 479.5 | 1.78× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,179.5 | 661.0 | 1.78× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,482.8 | 8,670.5 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,960.9 | 2,216.4 | 1.79× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 540.0 | 302.0 | 1.79× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 7,033.3 | 3,933.3 | 1.79× faster |
| Arguments: argsort axis | 512 × 3, float64 | 33,760.0 | 18,860.0 | 1.79× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 864.0 | 482.5 | 1.79× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 558.7 | 312.0 | 1.79× faster |
| zeros | 3 elements | 168.4 | 94.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,391.4 | 1,892.6 | 1.79× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 9,012.5 | 5,025.0 | 1.79× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 11,936.4 | 6,654.5 | 1.79× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 567.0 | 316.0 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 777.6 | 433.4 | 1.79× faster |
| Column-major output: less | 16 × 8, float64, transposed | 498.5 | 277.0 | 1.80× faster |
| vecdot | 1,024 elements | 1,068.3 | 593.5 | 1.80× faster |
| divide | 1,024 elements | 1,015.3 | 564.0 | 1.80× faster |
| arange: descending float | 576 elements | 777.2 | 431.8 | 1.80× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 542.5 | 301.3 | 1.80× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 297,540.0 | 164,960.0 | 1.80× faster |
| sin out **Below 2.0×** | 8 elements | 415.0 | 230.0 | 1.80× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 2,300.0 | 1.80× faster |
| arcsinh | 3 elements | 448.7 | 248.5 | 1.81× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 515,680.0 | 285,560.0 | 1.81× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 819.5 | 453.5 | 1.81× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,243.7 | 687.5 | 1.81× faster |
| determinant | 32 × 32 | 10,414.0 | 5,755.0 | 1.81× faster |
| power | 3 elements | 486.6 | 268.9 | 1.81× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,383.3 | 2,970.8 | 1.81× faster |
| integer equal | 1,024 elements, int64 | 760.0 | 419.3 | 1.81× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,366.7 | 1,304.8 | 1.81× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 11,845.5 | 6,527.3 | 1.81× faster |
| pow | 3 elements | 486.0 | 267.6 | 1.82× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,237.5 | 6,737.5 | 1.82× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,527.3 | 6,345.5 | 1.82× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 5,291.7 | 2,912.5 | 1.82× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,610.0 | 3,637.8 | 1.82× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,383.3 | 2,962.5 | 1.82× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 5,304.2 | 2,916.7 | 1.82× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,875.0 | 3,775.0 | 1.82× faster |
| Contour: isfinite all | 10,000 elements | 3,370.0 | 1,850.0 | 1.82× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 70,474.2 | 38,684.7 | 1.82× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 54,266.7 | 29,766.7 | 1.82× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 1,056.8 | 578.5 | 1.83× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,002.2 | 2,189.0 | 1.83× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,590.9 | 6,336.4 | 1.83× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 54,400.0 | 29,733.3 | 1.83× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 1,019.8 | 557.2 | 1.83× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 553.7 | 302.5 | 1.83× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 5,462.5 | 2,983.3 | 1.83× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 716.5 | 391.0 | 1.83× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 5,354.2 | 2,920.8 | 1.83× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,000.0 | 1.83× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 54,400.0 | 29,666.7 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,250.8 | 682.0 | 1.83× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 949,980.0 | 517,680.0 | 1.84× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,387.5 | 6,750.0 | 1.84× faster |
| linalg.det | 32 × 32 | 10,623.5 | 5,776.9 | 1.84× faster |
| empty | 3 elements | 185.3 | 100.8 | 1.84× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,866.7 | 3,733.3 | 1.84× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 904.5 | 491.7 | 1.84× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,429.2 | 2,950.0 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 487.0 | 264.5 | 1.84× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,980.0 | 6,500.0 | 1.84× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 131,966.7 | 71,566.7 | 1.84× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 54,833.3 | 29,733.3 | 1.84× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,408.3 | 4,016.7 | 1.84× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 554.3 | 300.5 | 1.84× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 5,495.8 | 2,979.2 | 1.84× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 1,082.2 | 586.5 | 1.85× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 4,800.0 | 2,600.0 | 1.85× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 676.5 | 366.0 | 1.85× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 4,900.0 | 2,650.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,285.2 | 694.5 | 1.85× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 737.5 | 398.5 | 1.85× faster |
| Array method: astype | 3 elements | 364.7 | 196.9 | 1.85× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 399.0 | 215.3 | 1.85× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 944.0 | 508.5 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 742.0 | 399.5 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,035.4 | 557.2 | 1.86× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 567.3 | 305.0 | 1.86× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 747.0 | 401.5 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,997.7 | 2,148.4 | 1.86× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 132,000.0 | 70,933.3 | 1.86× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 591.0 | 317.5 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,257.0 | 675.0 | 1.86× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 744.0 | 399.5 | 1.86× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 927.0 | 497.5 | 1.86× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,200.0 | 4,400.0 | 1.86× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,928.1 | 2,643.4 | 1.86× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,727.0 | 2,532.0 | 1.87× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 843.0 | 451.5 | 1.87× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 566.7 | 303.2 | 1.87× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,508.3 | 4,016.7 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 1,062.5 | 568.2 | 1.87× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,871.6 | 2,070.3 | 1.87× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,648.8 | 881.3 | 1.87× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 566.0 | 302.5 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 14,814.3 | 7,914.3 | 1.87× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,739.1 | 2,531.6 | 1.87× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,389.1 | 3,412.9 | 1.87× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,150.0 | 2,750.0 | 1.87× faster |
| dot | 1,024 elements | 823.9 | 439.8 | 1.87× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.87× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,774.2 | 2,546.1 | 1.88× faster |
| take | 1,024 elements | 4,656.5 | 2,483.3 | 1.88× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,987.9 | 2,657.4 | 1.88× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 570.7 | 304.0 | 1.88× faster |
| integer less | 1,024 elements, int64 | 801.5 | 426.8 | 1.88× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 762.5 | 406.0 | 1.88× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 751.5 | 400.0 | 1.88× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 767.5 | 408.5 | 1.88× faster |
| nvarray | 1,024 elements | 300.3 | 159.8 | 1.88× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 463,326.0 | 246,506.0 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 421.6 | 224.2 | 1.88× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,970.0 | 2,110.0 | 1.88× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 765.5 | 406.5 | 1.88× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 751.5 | 399.0 | 1.88× faster |
| count nonzero | 3 elements | 297.8 | 158.0 | 1.88× faster |
| integer greater | 1,024 elements, int64 | 796.2 | 422.4 | 1.88× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 14,585.7 | 7,728.6 | 1.89× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 571.0 | 302.5 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 14,514.3 | 7,685.7 | 1.89× faster |
| in-place true divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 757.5 | 401.0 | 1.89× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 658.2 | 348.3 | 1.89× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 424,871.0 | 224,701.8 | 1.89× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 571.2 | 302.0 | 1.89× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 424,415.8 | 224,364.7 | 1.89× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 298,700.0 | 157,840.0 | 1.89× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 971.7 | 513.3 | 1.89× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 836.0 | 441.2 | 1.89× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 572.2 | 301.8 | 1.90× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,931.5 | 6,817.0 | 1.90× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,691.7 | 3,525.0 | 1.90× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 469,472.0 | 247,294.0 | 1.90× faster |
| isfinite | 3 elements | 402.0 | 211.8 | 1.90× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 399.2 | 210.3 | 1.90× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 301,120.0 | 158,560.0 | 1.90× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 298,500.0 | 157,140.0 | 1.90× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,039.5 | 546.0 | 1.90× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 974,800.0 | 511,540.0 | 1.91× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,641.7 | 2,958.3 | 1.91× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,691.7 | 3,508.3 | 1.91× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 76,382.7 | 40,030.2 | 1.91× faster |
| log1p | 3 elements | 401.8 | 210.5 | 1.91× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,100.0 | 1.91× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 15,085.7 | 7,900.0 | 1.91× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,904.2 | 3,091.7 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,459.0 | 1,809.4 | 1.91× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 73,100.0 | 38,233.3 | 1.91× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 25,125.0 | 13,125.0 | 1.91× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 508.8 | 265.8 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 15,400.0 | 8,042.9 | 1.91× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 10,495.2 | 5,481.0 | 1.91× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,300.0 | 2,766.7 | 1.92× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,053.8 | 3,681.2 | 1.92× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 10,495.2 | 5,476.2 | 1.92× faster |
| integer greater equal | 1,024 elements, int64 | 813.1 | 424.2 | 1.92× faster |
| integer less equal | 1,024 elements, int64 | 814.0 | 424.6 | 1.92× faster |
| arange: float dtype | 576 elements | 683.0 | 356.3 | 1.92× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,545.5 | 7,063.6 | 1.92× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 9,801.5 | 5,110.5 | 1.92× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,083.3 | 2,650.0 | 1.92× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 4,820.0 | 2,510.0 | 1.92× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,590.2 | 2,388.7 | 1.92× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 131,433.3 | 68,366.7 | 1.92× faster |
| exp | 3 elements | 430.8 | 224.0 | 1.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,853.1 | 2,003.5 | 1.92× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 25,675.0 | 13,350.0 | 1.92× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,675.2 | 6,068.5 | 1.92× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,783.3 | 3,525.0 | 1.92× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,237.5 | 1,162.5 | 1.92× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 474,344.0 | 246,382.0 | 1.93× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,650.0 | 2,933.3 | 1.93× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 657.8 | 341.3 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 14,657.1 | 7,600.0 | 1.93× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,800.0 | 3,525.0 | 1.93× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 557.3 | 288.8 | 1.93× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 21,943.5 | 11,362.5 | 1.93× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 73,866.7 | 38,233.3 | 1.93× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 477,040.0 | 246,898.5 | 1.93× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,883.3 | 3,041.7 | 1.93× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,681.8 | 7,072.7 | 1.93× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 5,935.5 | 3,067.6 | 1.93× faster |
| expm1 | 3 elements | 418.0 | 216.0 | 1.94× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 807.0 | 417.0 | 1.94× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 524.5 | 271.0 | 1.94× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,910.0 | 2,020.0 | 1.94× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 478.5 | 247.0 | 1.94× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,062.5 | 3,129.2 | 1.94× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 590.0 | 304.5 | 1.94× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 130,733.3 | 67,466.7 | 1.94× faster |
| signbit | 1,024 elements | 679.8 | 350.8 | 1.94× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 15,042.9 | 7,757.1 | 1.94× faster |
| log | 3 elements | 425.7 | 219.5 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 529.0 | 272.5 | 1.94× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,992.0 | 3,086.5 | 1.94× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 566.0 | 291.5 | 1.94× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 593.0 | 305.3 | 1.94× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 960.5 | 494.0 | 1.94× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,383.3 | 2,766.7 | 1.95× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 551,460.0 | 283,380.0 | 1.95× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 972.0 | 499.0 | 1.95× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 602.5 | 309.2 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,266.4 | 650.0 | 1.95× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,310.8 | 2,212.3 | 1.95× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 14,072.7 | 7,218.2 | 1.95× faster |
| log10 | 3 elements | 427.0 | 219.0 | 1.95× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,304.6 | 2,207.7 | 1.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 928.2 | 476.0 | 1.95× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,840.6 | 2,480.9 | 1.95× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 500.5 | 256.5 | 1.95× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 813.0 | 416.5 | 1.95× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,916.7 | 3,029.2 | 1.95× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 495.5 | 253.5 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 563.0 | 288.0 | 1.95× faster |
| sinh | 3 elements | 434.0 | 222.0 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,776.5 | 3,465.0 | 1.96× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 14,100.0 | 7,209.1 | 1.96× faster |
| Arguments: bincount minlength | 8 elements | 456.0 | 233.0 | 1.96× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 508.5 | 259.5 | 1.96× faster |
| size | 1,024 elements | 246.0 | 125.5 | 1.96× faster |
| log2 | 3 elements | 420.5 | 214.5 | 1.96× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 933.5 | 476.0 | 1.96× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 15,414.3 | 7,857.1 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 910.5 | 464.0 | 1.96× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 49,295.0 | 25,085.5 | 1.97× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,951.0 | 13,205.0 | 1.97× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 429,541.5 | 218,521.2 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 3,000.0 | 1.97× faster |
| size | 3 elements | 247.0 | 125.5 | 1.97× faster |
| arctan | 3 elements | 403.3 | 204.7 | 1.97× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 49,445.5 | 25,093.5 | 1.97× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 529.2 | 268.5 | 1.97× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,979.2 | 3,033.3 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,722.3 | 2,393.0 | 1.97× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,402,080.5 | 709,981.3 | 1.97× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 431,099.2 | 218,280.7 | 1.97× faster |
| isscalar | 1,024 elements | 672.5 | 340.5 | 1.98× faster |
| isscalar | 3 elements | 696.3 | 352.5 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.2 | 197.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,406.3 | 3,748.0 | 1.98× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,125.0 | 2,087.5 | 1.98× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 460.0 | 232.7 | 1.98× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,283.3 | 3,179.2 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 936.5 | 473.5 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 922.0 | 465.0 | 1.98× faster |
| arctan2 | 3 elements | 445.4 | 224.6 | 1.98× faster |
| integer operator.power | 3 elements, int64 | 421.8 | 212.6 | 1.98× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,400,807.5 | 705,664.0 | 1.99× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 341.8 | 172.0 | 1.99× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,658.2 | 833.2 | 1.99× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,235.0 | 620.5 | 1.99× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 832.0 | 418.0 | 1.99× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,054.0 | 529.5 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 913.0 | 457.7 | 1.99× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 632.0 | 316.7 | 2.00× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 7,975.5 | 3,993.8 | 2.00× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 41,083.0 | 20,568.0 | 2.00× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 912.5 | 456.5 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,400.0 | 3,700.0 | 2.00× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,309.1 | 3,154.5 | 2.00× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,041.5 | 520.5 | 2.00× faster |
| integer operator.not equal | 1,024 elements, int64 | 780.7 | 390.0 | 2.00× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 940.0 | 469.5 | 2.00× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 781,871.8 | 390,480.7 | 2.00× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 833.0 | 416.0 | 2.00× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,831.3 | 3,409.3 | 2.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,104.7 | 4,044.8 | 2.00× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,286.0 | 1,639.0 | 2.00× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,137.5 | 2,062.5 | 2.01× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 42,844.0 | 21,355.5 | 2.01× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,633.3 | 10,283.3 | 2.01× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 785,519.3 | 390,537.5 | 2.01× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,064.0 | 3,013.0 | 2.01× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 1,030.5 | 512.0 | 2.01× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,882.0 | 934.7 | 2.01× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 775.5 | 385.0 | 2.01× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,948.0 | 3,448.7 | 2.01× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 567,920.0 | 281,880.0 | 2.01× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,330.0 | 660.0 | 2.02× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 625.5 | 310.2 | 2.02× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,897.8 | 3,418.3 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,287.1 | 637.1 | 2.02× faster |
| arcsin | 3 elements | 441.5 | 218.5 | 2.02× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,420.8 | 3,175.0 | 2.02× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,933.3 | 1,450.0 | 2.02× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,363.6 | 3,145.5 | 2.02× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 2,850.0 | 1,408.3 | 2.02× faster |
| Output reuse: floor | 512 × 3, float64 | 728.3 | 359.8 | 2.02× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 1,004.5 | 496.0 | 2.03× faster |
| Column-major output: square | 16 × 8, float64, transposed | 589.7 | 290.7 | 2.03× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,195.8 | 3,054.2 | 2.03× faster |
| Column-major output: square | 15 × 9, float64, transposed | 595.5 | 293.5 | 2.03× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 578.5 | 285.0 | 2.03× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 20,750.0 | 10,216.7 | 2.03× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,081.5 | 3,978.2 | 2.03× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,690.9 | 3,290.9 | 2.03× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 733.0 | 360.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 3,000.0 | 2.03× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 948.0 | 466.0 | 2.03× faster |
| Column-major output: add | 16 × 8, float64, transposed | 575.3 | 282.7 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,900.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 2,850.0 | 2.04× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 33,900.0 | 16,637.5 | 2.04× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 857.5 | 420.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,500.0 | 2.04× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,333.3 | 1,142.9 | 2.04× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,470.0 | 720.0 | 2.04× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,316.7 | 3,087.5 | 2.05× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,500.0 | 3,175.0 | 2.05× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 814.0 | 397.0 | 2.05× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,394,870.8 | 680,104.5 | 2.05× faster |
| Column-major output: add | 15 × 9, float64, transposed | 638.5 | 311.2 | 2.05× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 792.0 | 386.0 | 2.05× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 760.0 | 370.0 | 2.05× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,397,051.0 | 679,986.0 | 2.05× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 791.0 | 385.0 | 2.05× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 601.7 | 292.8 | 2.06× faster |
| squared length | 128 values, packed bool | 263.7 | 128.3 | 2.06× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 20,783.3 | 10,100.0 | 2.06× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 866.5 | 421.0 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 970.8 | 471.5 | 2.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,820.0 | 5,740.0 | 2.06× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,170.8 | 1,054.2 | 2.06× faster |
| Array protocol: unpickle | 3 int64 elements | 3,565.5 | 1,731.0 | 2.06× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 20,600.0 | 10,000.0 | 2.06× faster |
| integer operator.greater | 1,024 elements, int64 | 799.1 | 387.7 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,245.3 | 2,544.9 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,252.0 | 2,548.0 | 2.06× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 864.0 | 419.0 | 2.06× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 858.0 | 416.0 | 2.06× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 791,823.8 | 383,104.2 | 2.07× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 860.0 | 416.0 | 2.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,750.0 | 1,330.0 | 2.07× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,926.3 | 1,898.2 | 2.07× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 795,526.8 | 384,528.2 | 2.07× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 34,062.5 | 16,462.5 | 2.07× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 563.0 | 272.0 | 2.07× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 52,033.3 | 25,133.3 | 2.07× faster |
| where(condition): 2d | 512 × 2 | 6,255.0 | 3,020.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,159.0 | 2,007.0 | 2.07× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,337.5 | 3,058.3 | 2.07× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 942.0 | 454.5 | 2.07× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,175.0 | 2,012.5 | 2.07× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,150.0 | 2,000.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,487.1 | 3,605.1 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,242.2 | 597.7 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,481.3 | 3,599.2 | 2.08× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,308.3 | 3,033.3 | 2.08× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 553.5 | 266.0 | 2.08× faster |
| Arguments: tile reps | 512 × 3, float64 | 10,845.0 | 5,210.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,280.5 | 2,535.9 | 2.08× faster |
| empty | 1,024 elements | 223.9 | 107.5 | 2.08× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 965.5 | 463.0 | 2.09× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 51,800.0 | 24,833.3 | 2.09× faster |
| Contour: same column | 10,000 × 2, float64 | 240.0 | 115.0 | 2.09× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,957.9 | 1,896.5 | 2.09× faster |
| square | 3 elements | 400.2 | 191.8 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| maximum | 1,024 elements | 811.2 | 387.9 | 2.09× faster |
| frombuffer.writable | 3 elements | 276.2 | 132.0 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 1,109.7 | 530.1 | 2.09× faster |
| bincount | 3 elements | 406.5 | 194.0 | 2.10× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 27,228.0 | 12,991.0 | 2.10× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 939.5 | 448.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 987.0 | 470.5 | 2.10× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,809.1 | 3,245.5 | 2.10× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 52,400.0 | 24,966.7 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,156.6 | 2,455.5 | 2.10× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,341.7 | 3,495.8 | 2.10× faster |
| integer operator.equal | 1,024 elements, int64 | 930.7 | 443.1 | 2.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 984.5 | 468.5 | 2.10× faster |
| integer operator.greater equal | 1,024 elements, int64 | 811.2 | 385.9 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 998.3 | 474.8 | 2.10× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 114,966.7 | 54,666.7 | 2.10× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,862.5 | 4,687.5 | 2.10× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,213.8 | 3,901.2 | 2.11× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 27,230.5 | 12,918.5 | 2.11× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,483.0 | 4,024.0 | 2.11× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 870.2 | 412.5 | 2.11× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,883.3 | 1,366.7 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,225.0 | 2,002.3 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,218.8 | 1,525.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,654.7 | 2,203.9 | 2.11× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 124,233.3 | 58,800.0 | 2.11× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 629.8 | 298.0 | 2.11× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,414.0 | 3,507.5 | 2.11× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 529.5 | 250.5 | 2.11× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 588.3 | 278.3 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,806.2 | 854.3 | 2.11× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 575.8 | 272.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,102.0 | 2,409.8 | 2.12× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 599.0 | 282.8 | 2.12× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 551.5 | 260.0 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,252.7 | 2,004.7 | 2.12× faster |
| Output reuse: assign int to bool | 10,000 elements | 574.8 | 270.5 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,247.3 | 1,998.4 | 2.13× faster |
| Arguments: astype dtype | 8 × 3, float64 | 371.0 | 174.5 | 2.13× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 10,000.0 | 4,700.0 | 2.13× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 52,400.0 | 24,600.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 632.8 | 296.9 | 2.13× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 551.3 | 258.5 | 2.13× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 437,340.0 | 205,080.0 | 2.13× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 866.0 | 406.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,267.2 | 2,000.4 | 2.13× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 127,000.0 | 59,533.3 | 2.13× faster |
| Output reuse: assign bool to bool | 10,000 elements | 572.0 | 268.0 | 2.13× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,150.9 | 1,943.9 | 2.14× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 887.5 | 415.5 | 2.14× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 890.0 | 416.0 | 2.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,577.7 | 737.2 | 2.14× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 9,850.0 | 4,600.0 | 2.14× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,245.6 | 1,980.7 | 2.14× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,983.3 | 1,391.7 | 2.14× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,762.5 | 4,550.0 | 2.15× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,297.3 | 2,934.9 | 2.15× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 9,712.5 | 4,525.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,647.7 | 2,164.5 | 2.15× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 9,800.0 | 4,562.5 | 2.15× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 828.5 | 385.5 | 2.15× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 115,066.7 | 53,500.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,225.0 | 569.5 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,273.5 | 1,057.0 | 2.15× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,687,400.0 | 1,712,740.0 | 2.15× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 124,966.7 | 58,033.3 | 2.15× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,900.0 | 3,204.2 | 2.15× faster |
| Contour: isfinite all | 4,096 elements | 2,068.7 | 960.4 | 2.15× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 603.8 | 280.0 | 2.16× faster |
| Output reuse: square | 512 × 3, float64 | 723.5 | 335.0 | 2.16× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,598.5 | 3,516.5 | 2.16× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 114,200.0 | 52,833.3 | 2.16× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 623.2 | 288.3 | 2.16× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 662.5 | 306.3 | 2.16× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 110,133.3 | 50,900.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,362.9 | 1,553.9 | 2.16× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 585.8 | 270.5 | 2.17× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 9,937.5 | 4,587.5 | 2.17× faster |
| sqrt out | 8 elements | 390.0 | 180.0 | 2.17× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 766.0 | 353.5 | 2.17× faster |
| squared length | 1,024 elements | 830.7 | 383.3 | 2.17× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 600,220.0 | 276,620.0 | 2.17× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 671.2 | 309.3 | 2.17× faster |
| Output reuse: assign float to bool | 10,000 elements | 579.7 | 267.0 | 2.17× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,107.0 | 509.7 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,148.0 | 1,447.7 | 2.17× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 838.0 | 385.0 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,027.7 | 472.0 | 2.18× faster |
| Column-major output: add | 15 × 9, int64, transposed | 674.8 | 309.7 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,325.0 | 1,985.2 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,546.1 | 2,085.9 | 2.18× faster |
| minimum | 1,024 elements | 836.3 | 383.7 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 991.9 | 454.9 | 2.18× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,317.3 | 603.7 | 2.18× faster |
| 2D power with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,518.7 | 696.1 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 569.5 | 260.9 | 2.18× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,205.8 | 3,298.8 | 2.18× faster |
| Column-major output: add | 16 × 8, int64, transposed | 672.5 | 307.8 | 2.19× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 928.0 | 424.5 | 2.19× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,210.5 | 5,126.3 | 2.19× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 844.5 | 386.0 | 2.19× faster |
| frombuffer.writable | 1,024 elements | 303.8 | 138.8 | 2.19× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 890.0 | 406.5 | 2.19× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 675.7 | 308.5 | 2.19× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 441,040.0 | 201,240.0 | 2.19× faster |
| integer mod | 3 elements, int64 | 425.8 | 194.2 | 2.19× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 619.7 | 282.5 | 2.19× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 10,012.5 | 4,562.5 | 2.19× faster |
| Arguments: bincount weights | 8 elements | 531.2 | 242.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,363.7 | 1,987.5 | 2.20× faster |
| cumprod | 1,024 elements | 4,852.8 | 2,208.6 | 2.20× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 115,733.3 | 52,666.7 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 423.3 | 192.6 | 2.20× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 619.8 | 282.0 | 2.20× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,729,220.0 | 1,695,080.0 | 2.20× faster |
| frombuffer | 1,024 elements | 283.5 | 128.8 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,912.9 | 1,776.6 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,527.7 | 2,055.5 | 2.20× faster |
| mod | 3 elements | 444.7 | 201.7 | 2.20× faster |
| arccos | 3 elements | 395.4 | 179.3 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,847.7 | 837.5 | 2.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 538.5 | 244.0 | 2.21× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 541,020.0 | 245,140.0 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,730.0 | 1,235.0 | 2.21× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 855.5 | 387.0 | 2.21× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 686.8 | 310.5 | 2.21× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,723,760.0 | 1,683,480.0 | 2.21× faster |
| tan | 3 elements | 381.3 | 172.3 | 2.21× faster |
| positive | 1,024 elements | 832.4 | 376.0 | 2.21× faster |
| empty like | 3 elements | 297.3 | 134.3 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,937.1 | 1,778.1 | 2.21× faster |
| Array method: astype | 1,024 elements | 1,010.5 | 456.2 | 2.22× faster |
| sin | 3 elements | 375.6 | 169.5 | 2.22× faster |
| Contour: same column | 40 × 2, float64 | 230.5 | 104.0 | 2.22× faster |
| Contour: same column | 1,000 × 2, float64 | 225.0 | 101.5 | 2.22× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 146,400.0 | 66,000.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,796.5 | 2,612.5 | 2.22× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,379.2 | 1,522.9 | 2.22× faster |
| around.decimals | 1,024 elements | 4,148.2 | 1,869.5 | 2.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 126,866.7 | 57,166.7 | 2.22× faster |
| integer remainder | 3 elements, int64 | 428.9 | 193.2 | 2.22× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 855.5 | 385.0 | 2.22× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 6,666.7 | 3,000.0 | 2.22× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: square | 8 × 3, float64 | 346.2 | 155.8 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,417.6 | 1,536.7 | 2.22× faster |
| floor divide | 3 elements | 442.2 | 198.8 | 2.22× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 6,729.2 | 3,025.0 | 2.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,805.0 | 1,260.0 | 2.23× faster |
| cos | 3 elements | 378.5 | 169.7 | 2.23× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,781,840.0 | 1,695,760.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,953.9 | 1,772.3 | 2.23× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 44,413.5 | 19,892.0 | 2.23× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,269.0 | 3,255.0 | 2.23× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,227.0 | 10,825.0 | 2.24× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 845.5 | 377.5 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,175.8 | 1,863.3 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,007.0 | 1,786.3 | 2.24× faster |
| floor | 1,024 elements | 723.9 | 322.6 | 2.24× faster |
| remainder | 3 elements | 445.7 | 198.6 | 2.24× faster |
| prod | 1,024 elements | 2,327.5 | 1,037.0 | 2.24× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 589.7 | 262.7 | 2.24× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,431.0 | 220,669.5 | 2.25× faster |
| count nonzero | 128 values, packed bool | 278.5 | 124.0 | 2.25× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 794.0 | 353.5 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.8 | 1,780.1 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 638.7 | 284.0 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| frombuffer | 3 elements | 286.5 | 127.2 | 2.25× faster |
| integer operator.less equal | 1,024 elements, int64 | 1,005.3 | 446.4 | 2.25× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 409,181.0 | 181,619.0 | 2.25× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 44,745.5 | 19,845.5 | 2.25× faster |
| copysign | 3 elements | 473.0 | 209.7 | 2.26× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 409,807.5 | 181,697.2 | 2.26× faster |
| round.decimals | 1,024 elements | 4,089.8 | 1,812.5 | 2.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,852.4 | 2,590.5 | 2.26× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 607.8 | 268.7 | 2.26× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 150,766.7 | 66,666.7 | 2.26× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,312.5 | 3,233.3 | 2.26× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 111,033.3 | 49,066.7 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,984.4 | 1,759.8 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,127.3 | 2,262.9 | 2.27× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 420,192.8 | 185,186.0 | 2.27× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 858.0 | 378.0 | 2.27× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,114.4 | 490.7 | 2.27× faster |
| fabs | 3 elements | 407.3 | 179.0 | 2.28× faster |
| Array method: flatten | 3 elements | 273.4 | 120.1 | 2.28× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 898.5 | 394.5 | 2.28× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 881.5 | 387.0 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,205.9 | 1,844.9 | 2.28× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 9,597.7 | 4,205.7 | 2.28× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,304.4 | 3,636.5 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,466.4 | 1,955.5 | 2.28× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 800.3 | 350.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,099.2 | 1,792.2 | 2.29× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 38,975.0 | 17,037.5 | 2.29× faster |
| inner | 1,024 elements | 1,088.0 | 475.5 | 2.29× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.5 | 253.5 | 2.29× faster |
| ravel multi index | 1,024 elements | 6,520.5 | 2,847.2 | 2.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 13,175.0 | 5,750.0 | 2.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,842.9 | 2,547.6 | 2.29× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 581.2 | 253.0 | 2.30× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,204.7 | 3,570.5 | 2.30× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 426,722.8 | 185,648.3 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,082.4 | 1,775.8 | 2.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,589.5 | 2,426.6 | 2.30× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 12,700.0 | 5,512.5 | 2.30× faster |
| Output reuse: logical and: rank 2, same shape, left | 2,048 × 3, bool | 530.0 | 230.0 | 2.30× faster |
| 2D power with broadcast output | 8 × 3, float64/float64, contiguous | 1,547.3 | 671.1 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,648.4 | 2,014.1 | 2.31× faster |
| Output reuse: concatenate | 8 × 3, float64 | 821.7 | 356.0 | 2.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 629.7 | 272.8 | 2.31× faster |
| rint | 3 elements | 454.0 | 196.5 | 2.31× faster |
| Output reuse: isnan | 512 × 3, float64 | 596.0 | 257.7 | 2.31× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,647.0 | 712.2 | 2.31× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,466,700.0 | 1,066,620.0 | 2.31× faster |
| Output reuse: isfinite | 512 × 3, float64 | 633.0 | 273.5 | 2.31× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,388.5 | 3,621.4 | 2.32× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,884.2 | 2,538.4 | 2.32× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 590.7 | 254.0 | 2.33× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 931.5 | 400.5 | 2.33× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,947.6 | 2,557.1 | 2.33× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 12,800.0 | 5,500.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,894.5 | 2,531.6 | 2.33× faster |
| Output reuse: logical and: rank 2, same shape, right | 2,048 × 3, bool | 536.0 | 230.0 | 2.33× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,364.6 | 1,443.7 | 2.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 38,075.0 | 16,337.5 | 2.33× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,070.8 | 3,033.3 | 2.33× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 428.0 | 183.5 | 2.33× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 210.0 | 2.33× faster |
| unravel index | 3 elements | 966.3 | 414.0 | 2.33× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,372.8 | 3,157.3 | 2.34× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,838.1 | 2,500.0 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,803.5 | 2,484.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 932.5 | 399.0 | 2.34× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 450.8 | 192.8 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,257.4 | 1,820.3 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 928.3 | 396.5 | 2.34× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 111,233.3 | 47,500.0 | 2.34× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,154.2 | 3,054.2 | 2.34× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,100.0 | 7,300.0 | 2.34× faster |
| interp.unordered | 1,024 elements | 40,141.0 | 17,134.7 | 2.34× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,227.0 | 3,083.5 | 2.34× faster |
| signbit | 3 elements | 410.7 | 175.3 | 2.34× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 6,028.6 | 2,571.4 | 2.34× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 449,092.0 | 191,524.0 | 2.34× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,325.0 | 1,416.7 | 2.35× faster |
| mean: empty rows | 10,000 elements | 14,233.8 | 6,064.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 929.7 | 396.0 | 2.35× faster |
| trunc | 3 elements | 413.3 | 176.0 | 2.35× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 11,023.6 | 4,694.6 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,814.8 | 2,476.2 | 2.35× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 445,434.0 | 189,666.0 | 2.35× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,150.0 | 7,300.0 | 2.35× faster |
| where(condition): 1d | 512 elements | 1,950.0 | 830.0 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 587.5 | 250.0 | 2.35× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,332.8 | 3,541.0 | 2.35× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 699.7 | 297.3 | 2.35× faster |
| nonzero | 3 elements | 565.0 | 240.0 | 2.35× faster |
| fmin | 3 elements | 507.5 | 215.5 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,134.8 | 2,180.1 | 2.36× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 110,166.7 | 46,766.7 | 2.36× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 6,195.2 | 2,628.6 | 2.36× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 7,624.0 | 3,230.5 | 2.36× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,370.0 | 580.0 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 685.2 | 289.8 | 2.36× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 8,423.4 | 3,563.2 | 2.36× faster |
| isnan | 3 elements | 402.5 | 170.2 | 2.36× faster |
| Output reuse: logical or: rank 2, same shape, separate | 2,048 × 3, bool | 596.0 | 252.0 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 685.5 | 289.8 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 943.8 | 399.0 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 886.0 | 374.2 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,185.5 | 500.5 | 2.37× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 433,110.0 | 182,770.0 | 2.37× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,334.8 | 563.0 | 2.37× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,600.0 | 1,518.2 | 2.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,962.1 | 2,091.0 | 2.37× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 933.5 | 393.3 | 2.37× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 430,154.0 | 181,170.0 | 2.37× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 800.0 | 2.37× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 6,119.0 | 2,576.2 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,251.6 | 1,789.8 | 2.38× faster |
| Contour: fill rows | 40 × 2, float64 | 736.5 | 310.0 | 2.38× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,086.5 | 7,609.5 | 2.38× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,761.9 | 2,423.8 | 2.38× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 197.5 | 2.38× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,455.5 | 3,132.8 | 2.38× faster |
| Output reuse: assign float to bool | 576 elements | 475.0 | 199.5 | 2.38× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,410.6 | 3,530.9 | 2.38× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,600.1 | 3,610.1 | 2.38× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,400.5 | 3,523.7 | 2.38× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,672,020.0 | 701,240.0 | 2.38× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,364.6 | 1,410.4 | 2.39× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,791.6 | 2,427.7 | 2.39× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,465.5 | 1,032.0 | 2.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 12,875.0 | 5,387.5 | 2.39× faster |
| ndim | 3 elements | 208.0 | 87.0 | 2.39× faster |
| hypot | 3 elements | 422.7 | 176.8 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,136.0 | 10,090.5 | 2.39× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 24,087.5 | 10,070.0 | 2.39× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,461.3 | 3,535.8 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,540.6 | 1,477.7 | 2.40× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 55,860.2 | 23,311.3 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 12,650.0 | 5,275.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,154.7 | 2,148.4 | 2.40× faster |
| isinf | 3 elements | 406.8 | 169.5 | 2.40× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 480.0 | 200.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 642.3 | 267.5 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 13,750.0 | 5,725.0 | 2.40× faster |
| Output reuse: logical or: rank 2, same shape, left | 2,048 × 3, bool | 548.0 | 228.0 | 2.40× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 606.0 | 252.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,050.0 | 2,100.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,577.7 | 2,319.1 | 2.41× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,900.0 | 1,205.0 | 2.41× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,112.5 | 1,708.3 | 2.41× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 636.7 | 264.5 | 2.41× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,579,400.0 | 1,069,480.0 | 2.41× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,146,800.0 | 889,580.0 | 2.41× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,515.2 | 3,527.8 | 2.41× faster |
| fmax | 3 elements | 504.3 | 208.7 | 2.42× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 6,352.4 | 2,628.6 | 2.42× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,690.9 | 1,527.3 | 2.42× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,256.8 | 933.2 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,995.3 | 2,065.6 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,749.5 | 723.3 | 2.42× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 474.8 | 196.3 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 3,100.0 | 2.42× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,723.8 | 3,604.6 | 2.42× faster |
| Array method: copy | 3 elements | 268.0 | 110.7 | 2.42× faster |
| Output reuse: logical or: rank 2, same shape, right | 2,048 × 3, bool | 552.0 | 228.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,519.1 | 1,865.2 | 2.42× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 7,675.0 | 3,164.5 | 2.43× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 74,066.7 | 30,533.3 | 2.43× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 6,057.1 | 2,495.2 | 2.43× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 210.0 | 2.43× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 472.0 | 194.3 | 2.43× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 6,157.1 | 2,533.3 | 2.43× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,565.8 | 3,524.2 | 2.43× faster |
| operator.matmul | 1,024 elements | 984.5 | 405.0 | 2.43× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,315.0 | 25,216.5 | 2.43× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,992.0 | 25,075.0 | 2.43× faster |
| degrees | 3 elements | 375.2 | 154.2 | 2.43× faster |
| deg2rad | 3 elements | 372.3 | 153.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| minimum | 512 × 1, float64 | 740.2 | 304.0 | 2.44× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,950.9 | 1,621.1 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,850.0 | 2,400.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,564.8 | 1,462.5 | 2.44× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 486.5 | 199.5 | 2.44× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,066,080.0 | 1,257,180.0 | 2.44× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,170.3 | 479.8 | 2.44× faster |
| Output reuse: logical and: rank 2, same shape, separate | 2,048 × 3, bool | 566.0 | 232.0 | 2.44× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 29,734.5 | 12,187.8 | 2.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 13,337.5 | 5,462.5 | 2.44× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 6,390.5 | 2,614.3 | 2.44× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 19,890.9 | 8,136.4 | 2.44× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 73,266.7 | 29,966.7 | 2.44× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,485,780.0 | 1,425,580.0 | 2.45× faster |
| rad2deg | 3 elements | 374.1 | 153.0 | 2.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 6,128.6 | 2,504.8 | 2.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 13,037.5 | 5,325.0 | 2.45× faster |
| Output reuse: trunc | 512 × 3, float64 | 718.2 | 293.3 | 2.45× faster |
| transpose | 1 × 3 | 395.3 | 161.2 | 2.45× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 19,900.0 | 8,118.2 | 2.45× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,553.0 | 3,077.0 | 2.45× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 20,596.5 | 8,385.5 | 2.46× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,056.0 | 2,871.0 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 729.7 | 296.9 | 2.46× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 21,318.2 | 8,672.7 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,400.0 | 2.46× faster |
| ndim | 1,024 elements | 209.0 | 85.0 | 2.46× faster |
| variable-count repeat | 512 elements, int64, reversed | 17,950.0 | 7,300.0 | 2.46× faster |
| Output reuse: vecdot | 8 × 3, float64 | 988.5 | 401.8 | 2.46× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,961.4 | 1,608.8 | 2.46× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,118,800.0 | 1,266,500.0 | 2.46× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 20,872.7 | 8,472.7 | 2.46× faster |
| transpose | 16 × 64 | 403.7 | 163.8 | 2.47× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,715.0 | 2,315.0 | 2.47× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,630.0 | 660.0 | 2.47× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 21,645.5 | 8,763.6 | 2.47× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 74,166.7 | 30,000.0 | 2.47× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,050.0 | 7,300.0 | 2.47× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,028.1 | 1,628.1 | 2.47× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 398,340.0 | 160,980.0 | 2.47× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,196.8 | 483.5 | 2.48× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,673.3 | 3,503.9 | 2.48× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,015,980.0 | 410,320.0 | 2.48× faster |
| Array protocol: pickle | 3 int64 elements | 5,226.1 | 2,106.2 | 2.48× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 197,819,766.7 | 79,706,883.3 | 2.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 6,052.4 | 2,438.1 | 2.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,700.0 | 3,100.0 | 2.48× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 413,196.0 | 166,316.0 | 2.48× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 411,162.0 | 165,414.0 | 2.49× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,050.0 | 2.49× faster |
| Contour: readonly view | 12 × 2, float64 | 287.5 | 115.5 | 2.49× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,105.5 | 2,853.5 | 2.49× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,383.3 | 1,358.3 | 2.49× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,533.5 | 1,017.0 | 2.49× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 9,590.2 | 3,847.5 | 2.49× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 400,557.0 | 160,669.8 | 2.49× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 9,529.8 | 3,822.3 | 2.49× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,833.3 | 15,566.7 | 2.49× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,991.2 | 1,598.2 | 2.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 74,533.3 | 29,833.3 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,250.0 | 1,700.0 | 2.50× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,533.3 | 15,400.0 | 2.50× faster |
| Contour: readonly view | 100 × 2, float64 | 281.5 | 112.5 | 2.50× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 73,333.3 | 29,300.0 | 2.50× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 4,020.0 | 1,606.0 | 2.50× faster |
| Output reuse: assign bool to bool | 576 elements | 482.5 | 192.7 | 2.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 74,966.7 | 29,933.3 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,791.0 | 714.5 | 2.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 74,900.0 | 29,866.7 | 2.51× faster |
| radians | 3 elements | 383.5 | 152.8 | 2.51× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,044.3 | 415.3 | 2.51× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 9,170.3 | 3,646.5 | 2.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 6,271.4 | 2,490.5 | 2.52× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 5,082.0 | 2,017.6 | 2.52× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 871.3 | 345.8 | 2.52× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 401,022.3 | 159,128.5 | 2.52× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,877.0 | 1,141.0 | 2.52× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 9,856.2 | 3,907.7 | 2.52× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 400,740.0 | 158,760.0 | 2.52× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,313.2 | 519.7 | 2.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 6,128.6 | 2,423.8 | 2.53× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,412.3 | 558.5 | 2.53× faster |
| Contour: readonly view | 36 × 2, float64 | 284.5 | 112.5 | 2.53× faster |
| matmul | 1,024 elements | 1,034.4 | 409.0 | 2.53× faster |
| Output reuse: radians | 8 × 3, float64 | 356.7 | 141.0 | 2.53× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 420,109.7 | 165,970.5 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,635.9 | 2,226.2 | 2.53× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 21,381.8 | 8,445.5 | 2.53× faster |
| Output reuse: assign bool to float | 576 elements | 523.5 | 206.7 | 2.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 76,133.3 | 30,066.7 | 2.53× faster |
| Contour: readonly view | 1,000 × 2, float64 | 292.5 | 115.5 | 2.53× faster |
| not equal | 3 elements | 428.0 | 169.0 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 735.5 | 290.2 | 2.53× faster |
| Output reuse: isfinite | 8 × 3, float64 | 346.0 | 136.5 | 2.53× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 9,440.9 | 3,724.5 | 2.53× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 32,886.0 | 12,971.5 | 2.54× faster |
| Output reuse: positive | 8 × 3, float64 | 338.5 | 133.5 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,044.9 | 1,989.5 | 2.54× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,254,360.0 | 1,283,020.0 | 2.54× faster |
| Output reuse: degrees | 8 × 3, float64 | 364.0 | 143.5 | 2.54× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 584.0 | 230.0 | 2.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 346.7 | 136.5 | 2.54× faster |
| Output reuse: assign int to bool | 576 elements | 503.3 | 198.0 | 2.54× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,086,580.0 | 1,214,300.0 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 735.2 | 289.1 | 2.54× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 580.0 | 228.0 | 2.54× faster |
| reshape | 1,024 elements | 692.7 | 272.2 | 2.54× faster |
| Output reuse: isinf | 8 × 3, float64 | 355.0 | 139.5 | 2.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 26,200.0 | 10,287.5 | 2.55× faster |
| squeeze | 1 × 16 × 64 | 378.2 | 148.5 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,074.2 | 1,990.6 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.8 | 2,510.5 | 2.55× faster |
| integer divide | 1,024 elements, int64 | 2,570.9 | 1,006.2 | 2.56× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 396,494.0 | 155,120.0 | 2.56× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,081.0 | 5,894.5 | 2.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,620.5 | 633.0 | 2.56× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,129.2 | 1,612.5 | 2.56× faster |
| Array method: readonly_view | 1,024 elements | 272.2 | 106.3 | 2.56× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 123,600.0 | 48,233.3 | 2.56× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,141,020.0 | 1,225,220.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 354.0 | 138.0 | 2.57× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 526,580.0 | 205,240.0 | 2.57× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,360.0 | 530.0 | 2.57× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,119.3 | 1,605.3 | 2.57× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,952.5 | 12,840.5 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 901.9 | 351.3 | 2.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,538.2 | 988.5 | 2.57× faster |
| empty like | 1,024 elements | 336.5 | 131.0 | 2.57× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 47,966.7 | 18,666.7 | 2.57× faster |
| array | 3 elements | 386.0 | 150.2 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,111.7 | 1,988.3 | 2.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 715.2 | 278.0 | 2.57× faster |
| fromiter | 3 elements | 695.0 | 269.8 | 2.58× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,870.2 | 1,501.8 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,114.1 | 1,984.4 | 2.58× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,853.5 | 2,658.8 | 2.58× faster |
| Output reuse: assign bool to int | 576 elements | 548.0 | 212.5 | 2.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,280.5 | 496.1 | 2.58× faster |
| reshape | 3 elements | 679.3 | 263.0 | 2.58× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,386.2 | 1,696.9 | 2.58× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 422,715.5 | 163,500.3 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 384,268.0 | 148,388.7 | 2.59× faster |
| integer true divide | 1,024 elements, int64 | 2,606.2 | 1,006.2 | 2.59× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 9,287.5 | 3,585.2 | 2.59× faster |
| Output reuse: assign int to float | 576 elements | 534.5 | 206.2 | 2.59× faster |
| isfinite | 1,024 elements | 720.0 | 277.8 | 2.59× faster |
| Arguments: fromiter count | 8 Python integers | 735.0 | 283.5 | 2.59× faster |
| true divide | 3 elements | 418.2 | 161.1 | 2.60× faster |
| Array method: readonly_view | 3 elements | 272.0 | 104.8 | 2.60× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 399,826.0 | 153,944.0 | 2.60× faster |
| Output reuse: add | 1,024 elements, packed float64 | 724.7 | 279.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,538.3 | 1,361.7 | 2.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 12,597.5 | 4,845.5 | 2.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 26,075.0 | 10,025.0 | 2.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 26,150.0 | 10,037.5 | 2.61× faster |
| integer positive | 3 elements, int64 | 348.1 | 133.5 | 2.61× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,472.5 | 1,714.0 | 2.61× faster |
| isinf | 1,024 elements | 706.7 | 270.8 | 2.61× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,435.3 | 549.5 | 2.61× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,743.9 | 1,433.3 | 2.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 26,037.5 | 9,962.5 | 2.61× faster |
| isnan | 1,024 elements | 672.5 | 256.7 | 2.62× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,150.0 | 820.8 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 73,533.3 | 28,066.7 | 2.62× faster |
| divide | 3 elements | 401.5 | 153.2 | 2.62× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 141,166.7 | 53,866.7 | 2.62× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 12,018.5 | 4,586.0 | 2.62× faster |
| logical or | 3 elements | 413.2 | 157.6 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 75,666.7 | 28,833.3 | 2.62× faster |
| add | 3 elements | 410.0 | 156.2 | 2.63× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 127,900.0 | 48,700.0 | 2.63× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 9,373.4 | 3,568.4 | 2.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 26,675.0 | 10,150.0 | 2.63× faster |
| Arguments: full array fill | 8 × 3, float64 | 777.0 | 295.5 | 2.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 26,362.5 | 10,025.0 | 2.63× faster |
| Output reuse: rint | 512 × 3, float64 | 714.8 | 271.8 | 2.63× faster |
| Output reuse: abs | 512 × 3, float64 | 720.3 | 273.8 | 2.63× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,583.3 | 1,741.7 | 2.63× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 156,533.3 | 59,433.3 | 2.63× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 9,599.6 | 3,643.9 | 2.63× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,771.9 | 1,431.6 | 2.63× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,343,900.0 | 1,268,980.0 | 2.64× faster |
| floor | 3 elements | 382.0 | 144.9 | 2.64× faster |
| concatenate | 3 elements | 709.8 | 269.3 | 2.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,407.7 | 1,670.8 | 2.64× faster |
| fmin.different | 3 elements | 479.5 | 181.8 | 2.64× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 438,169.7 | 165,970.0 | 2.64× faster |
| logical and | 3 elements | 413.8 | 156.5 | 2.64× faster |
| multiply | 3 elements | 410.8 | 155.3 | 2.64× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 142,666.7 | 53,933.3 | 2.65× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 157,533.3 | 59,533.3 | 2.65× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 657,310.5 | 248,266.0 | 2.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,110.5 | 2,307.8 | 2.65× faster |
| Output reuse: negative | 512 × 3, float64 | 686.5 | 259.3 | 2.65× faster |
| Output reuse: abs | 8 × 3, float64 | 343.0 | 129.5 | 2.65× faster |
| concatenate | 1,024 elements | 1,182.0 | 446.3 | 2.65× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,666.7 | 629.2 | 2.65× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,381.5 | 898.5 | 2.65× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,035.5 | 4,161.2 | 2.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 74,433.3 | 28,066.7 | 2.65× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,440.0 | 920.0 | 2.65× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,080.7 | 1,538.6 | 2.65× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,328.1 | 1,631.6 | 2.65× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 142,733.3 | 53,800.0 | 2.65× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,515.8 | 1,701.8 | 2.65× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,419.0 | 911.5 | 2.65× faster |
| interp.periodic | 1,024 elements | 51,913.5 | 19,561.0 | 2.65× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 155,700.0 | 58,666.7 | 2.65× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 74,866.7 | 28,200.0 | 2.65× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 9,121.0 | 3,435.5 | 2.65× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,637.7 | 3,252.0 | 2.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 76,533.3 | 28,800.0 | 2.66× faster |
| integer operator.remainder | 3 elements, int64 | 453.2 | 170.5 | 2.66× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 66,746.0 | 25,113.3 | 2.66× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,108.8 | 1,545.6 | 2.66× faster |
| left shift | 3 elements | 404.2 | 152.0 | 2.66× faster |
| Output reuse: fabs | 8 × 3, float64 | 365.8 | 137.5 | 2.66× faster |
| integer maximum | 3 elements, int64 | 408.6 | 153.6 | 2.66× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,655.0 | 2,125.0 | 2.66× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 9,867.7 | 3,706.3 | 2.66× faster |
| bitwise xor | 3 elements | 407.3 | 153.0 | 2.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 332.8 | 125.0 | 2.66× faster |
| positive | 3 elements | 378.4 | 142.1 | 2.66× faster |
| trunc | 1,024 elements | 771.2 | 289.5 | 2.66× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,515.8 | 1,694.7 | 2.66× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,420.8 | 1,658.3 | 2.67× faster |
| invert | 3 elements | 371.5 | 139.3 | 2.67× faster |
| Output reuse: negative | 8 × 3, float64 | 344.8 | 129.3 | 2.67× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,473.7 | 1,677.2 | 2.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 76,766.7 | 28,766.7 | 2.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,333.0 | 499.5 | 2.67× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 9,260.0 | 3,469.0 | 2.67× faster |
| sqrt | 3 elements | 376.3 | 140.9 | 2.67× faster |
| Output reuse: invert | 8 × 3, int64 | 352.5 | 132.0 | 2.67× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 9,174.2 | 3,434.3 | 2.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 27,225.0 | 10,187.5 | 2.67× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 6,200.0 | 2,320.0 | 2.67× faster |
| logical xor | 3 elements | 411.1 | 153.8 | 2.67× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,693.6 | 3,622.5 | 2.68× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 73,866.7 | 27,600.0 | 2.68× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 10,923.8 | 4,081.0 | 2.68× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 12,951.5 | 4,838.0 | 2.68× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 9,430.8 | 3,521.6 | 2.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,941.4 | 2,591.4 | 2.68× faster |
| Output reuse: assign float to int | 576 elements | 571.5 | 213.3 | 2.68× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,387.7 | 1,636.8 | 2.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,433.8 | 1,653.8 | 2.68× faster |
| 2D vector absolute value | pre-existing rows | 407.0 | 151.8 | 2.68× faster |
| 3D vector subtraction | pre-existing rows | 422.3 | 157.4 | 2.68× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 8,841.7 | 3,295.8 | 2.68× faster |
| Output reuse: sign | 8 × 3, float64 | 355.5 | 132.5 | 2.68× faster |
| integer minimum | 3 elements, int64 | 411.6 | 153.4 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| integer subtract | 3 elements, int64 | 407.0 | 151.6 | 2.68× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 572,989.2 | 213,343.2 | 2.69× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,330.5 | 2,728.8 | 2.69× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 975.5 | 363.0 | 2.69× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,863.5 | 2,552.8 | 2.69× faster |
| Output reuse: signbit | 8 × 3, float64 | 345.5 | 128.5 | 2.69× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 11,940.0 | 4,440.0 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 433.8 | 161.3 | 2.69× faster |
| 3D vector absolute value | pre-existing rows | 413.0 | 153.5 | 2.69× faster |
| right shift | 3 elements | 408.3 | 151.7 | 2.69× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 572,958.3 | 212,879.5 | 2.69× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,425.5 | 901.0 | 2.69× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 48,366.7 | 17,966.7 | 2.69× faster |
| Output reuse: sqrt | 8 × 3, float64 | 362.2 | 134.5 | 2.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,335.3 | 495.5 | 2.69× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 47,900.0 | 17,766.7 | 2.70× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 332.8 | 123.4 | 2.70× faster |
| integer add | 3 elements, int64 | 408.9 | 151.6 | 2.70× faster |
| logical not | 3 elements | 378.9 | 140.5 | 2.70× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 320.3 | 118.7 | 2.70× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 9,372.9 | 3,470.6 | 2.70× faster |
| atleast 1d | 3 elements | 276.2 | 102.2 | 2.70× faster |
| Output reuse: rint | 8 × 3, float64 | 332.5 | 123.0 | 2.70× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,376.0 | 4,207.0 | 2.70× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 48,766.7 | 18,033.3 | 2.70× faster |
| integer absolute | 3 elements, int64 | 353.1 | 130.6 | 2.70× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 27,187.5 | 10,050.0 | 2.71× faster |
| integer abs | 3 elements, int64 | 353.3 | 130.6 | 2.71× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 850.0 | 2.71× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 156,400.0 | 57,800.0 | 2.71× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,413.0 | 891.5 | 2.71× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 128,400.0 | 47,400.0 | 2.71× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,692,280.0 | 624,620.0 | 2.71× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 26,487.5 | 9,775.0 | 2.71× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 48,533.3 | 17,900.0 | 2.71× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 138,033.3 | 50,900.0 | 2.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,490.8 | 1,655.4 | 2.71× faster |
| atleast 1d | 1,024 elements | 277.5 | 102.3 | 2.71× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 78,266.7 | 28,833.3 | 2.71× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 5,865.0 | 2,160.0 | 2.72× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 48,066.7 | 17,700.0 | 2.72× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,540.4 | 1,671.9 | 2.72× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 9,059.0 | 3,335.0 | 2.72× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 35,762.5 | 13,162.5 | 2.72× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 36,137.5 | 13,300.0 | 2.72× faster |
| integer multiply | 3 elements, int64 | 407.3 | 149.9 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,476.6 | 543.4 | 2.72× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 580,095.5 | 213,379.5 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,596.1 | 1,321.9 | 2.72× faster |
| bitwise not | 3 elements | 377.7 | 138.8 | 2.72× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,266.7 | 1,566.7 | 2.72× faster |
| subtract | 3 elements | 421.6 | 154.8 | 2.72× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 753.3 | 276.5 | 2.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,730.5 | 1,002.2 | 2.72× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 454,781.8 | 166,870.7 | 2.73× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,504.8 | 919.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,618.7 | 1,327.7 | 2.73× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 579,082.0 | 212,421.5 | 2.73× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 77,920.0 | 28,582.0 | 2.73× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 10,838.1 | 3,971.4 | 2.73× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 48,500.0 | 17,766.7 | 2.73× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 138,900.0 | 50,866.7 | 2.73× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 4,638.5 | 1,698.5 | 2.73× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 138,466.7 | 50,666.7 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 609.5 | 223.0 | 2.73× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,292.5 | 4,862.0 | 2.73× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 60,884.2 | 22,265.5 | 2.73× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 530,180.0 | 193,840.0 | 2.74× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,098.2 | 4,057.5 | 2.74× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 36,962.5 | 13,512.5 | 2.74× faster |
| Output reuse: floor | 8 × 3, float64 | 342.0 | 125.0 | 2.74× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 48,066.7 | 17,566.7 | 2.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 316.4 | 115.6 | 2.74× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,734.3 | 2,095.3 | 2.74× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,123,660.0 | 1,141,260.0 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,968.0 | 2,545.3 | 2.74× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,204.5 | 2,630.5 | 2.74× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 666,263.5 | 243,179.7 | 2.74× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,370.0 | 500.0 | 2.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 4,658.5 | 1,700.0 | 2.74× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 132,733.3 | 48,433.3 | 2.74× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,414.3 | 881.0 | 2.74× faster |
| minimum | 3 elements | 425.2 | 155.2 | 2.74× faster |
| integer negative | 3 elements, int64 | 345.9 | 126.2 | 2.74× faster |
| Output reuse: assign int to int | 576 elements | 556.5 | 203.0 | 2.74× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,233.3 | 1,543.9 | 2.74× faster |
| maximum | 3 elements | 426.5 | 155.6 | 2.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,435.5 | 1,616.4 | 2.74× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,371.9 | 1,593.0 | 2.74× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,345.0 | 490.0 | 2.74× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 759,140.0 | 276,540.0 | 2.75× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 35,862.5 | 13,062.5 | 2.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,050.0 | 9,850.0 | 2.75× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,220.8 | 808.3 | 2.75× faster |
| bitwise invert | 3 elements | 377.8 | 137.5 | 2.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 143,066.7 | 52,033.3 | 2.75× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,458.5 | 1,621.5 | 2.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 141,600.0 | 51,433.3 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 314.1 | 114.1 | 2.75× faster |
| ceil | 3 elements | 389.8 | 141.6 | 2.75× faster |
| 3D vector component-wise division | pre-existing rows | 428.3 | 155.5 | 2.75× faster |
| nonzero | 1,024 elements | 4,372.8 | 1,586.5 | 2.76× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 335.9 | 121.9 | 2.76× faster |
| atleast 2d | 3 elements | 496.2 | 180.0 | 2.76× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 9,017.5 | 3,270.0 | 2.76× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,274,420.0 | 461,920.0 | 2.76× faster |
| column stack | 1,024 elements | 3,098.5 | 1,123.0 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,025.8 | 734.0 | 2.76× faster |
| sign | 3 elements | 382.8 | 138.6 | 2.76× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,259.0 | 817.5 | 2.76× faster |
| bitwise and | 3 elements | 421.4 | 152.3 | 2.77× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,955,360.0 | 705,080.0 | 2.77× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,176,560.0 | 424,220.0 | 2.77× faster |
| atleast 2d | 1,024 elements | 502.0 | 181.0 | 2.77× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,357.1 | 4,090.5 | 2.78× faster |
| Output reuse: assign float to float | 576 elements | 546.0 | 196.5 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,365.2 | 1,570.7 | 2.78× faster |
| square | 1,024 elements | 799.8 | 287.8 | 2.78× faster |
| Output reuse: trunc | 8 × 3, float64 | 344.0 | 123.7 | 2.78× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 459,361.5 | 165,207.5 | 2.78× faster |
| result type | 1,024 elements | 210.8 | 75.8 | 2.78× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,291.0 | 2,619.3 | 2.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 26,487.5 | 9,512.5 | 2.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 26,487.5 | 9,512.5 | 2.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,338.1 | 4,071.4 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 11,557.1 | 4,147.6 | 2.79× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,691.7 | 1,683.3 | 2.79× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,746.2 | 984.6 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| shape | 3 elements | 226.8 | 81.3 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 11,019.0 | 3,947.6 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 11,338.1 | 4,061.9 | 2.79× faster |
| shape | 1,024 elements | 231.0 | 82.7 | 2.79× faster |
| Array protocol: contains | 1,024 int64 elements | 2,127.6 | 761.8 | 2.79× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,312.2 | 2,617.5 | 2.79× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 10,957.1 | 3,919.0 | 2.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 13,330.0 | 4,766.0 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,475.8 | 527.3 | 2.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,650.8 | 1,661.5 | 2.80× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 51,383.5 | 18,351.5 | 2.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 4,738.5 | 1,692.3 | 2.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 26,675.0 | 9,525.0 | 2.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,974.8 | 2,490.0 | 2.80× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,293,320.0 | 461,400.0 | 2.80× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,713.5 | 2,750.7 | 2.80× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,177,780.0 | 1,132,940.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,971.0 | 702.5 | 2.81× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,014.7 | 2,142.7 | 2.81× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,526.3 | 1,612.3 | 2.81× faster |
| Output reuse: sign | 512 × 3, float64 | 1,413.2 | 503.2 | 2.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 4,669.2 | 1,661.5 | 2.81× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,142.1 | 1,473.7 | 2.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 351.0 | 124.8 | 2.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 26,450.0 | 9,400.0 | 2.81× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,262,100.0 | 448,520.0 | 2.81× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,028.5 | 2,497.2 | 2.81× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 9,555.2 | 3,394.5 | 2.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 11,276.2 | 4,004.8 | 2.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 26,762.5 | 9,500.0 | 2.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,562.9 | 554.7 | 2.82× faster |
| result type | 3 elements | 210.5 | 74.7 | 2.82× faster |
| Contour: isfinite all | 2,048 elements | 1,675.3 | 592.8 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,208.2 | 1,842.2 | 2.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 26,200.0 | 9,262.5 | 2.83× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,041,460.0 | 1,428,540.0 | 2.83× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,645.8 | 1,641.7 | 2.83× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,379.7 | 487.5 | 2.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 4,890.8 | 1,727.7 | 2.83× faster |
| bitwise or | 3 elements | 431.0 | 152.2 | 2.83× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 51,468.5 | 18,176.5 | 2.83× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,759.6 | 1,678.9 | 2.83× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,137,440.0 | 1,105,260.0 | 2.84× faster |
| Output reuse: hypot | 8 × 3, float64 | 693.5 | 244.3 | 2.84× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 11,293.2 | 3,977.0 | 2.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 4,907.7 | 1,727.7 | 2.84× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,923.0 | 1,029.0 | 2.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 4,712.3 | 1,658.5 | 2.84× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,903.0 | 3,483.3 | 2.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 26,550.0 | 9,337.5 | 2.84× faster |
| Arguments: array dtype | 512 × 3, int64 | 118,025.0 | 41,495.0 | 2.84× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 78,594.0 | 27,630.0 | 2.84× faster |
| operator.floordiv | 3 elements | 470.3 | 165.3 | 2.84× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,320,680.0 | 464,240.0 | 2.84× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 6,643.7 | 2,334.8 | 2.85× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,560.0 | 547.7 | 2.85× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,271.4 | 3,957.1 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,265.2 | 1,848.0 | 2.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,495.2 | 4,033.3 | 2.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 4,713.8 | 1,653.8 | 2.85× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,942.7 | 3,488.0 | 2.85× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,878,920.0 | 659,140.0 | 2.85× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,342.9 | 3,976.2 | 2.85× faster |
| around.decimals | 3 elements | 2,844.5 | 996.5 | 2.85× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,285.7 | 3,952.4 | 2.86× faster |
| negative | 3 elements | 392.9 | 137.6 | 2.86× faster |
| abs | 3 elements | 397.5 | 139.1 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| rint | 1,024 elements | 868.8 | 304.0 | 2.86× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,377.8 | 481.5 | 2.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 11,276.2 | 3,938.1 | 2.86× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 10,234.4 | 3,574.1 | 2.86× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 4,921.5 | 1,718.5 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,005.1 | 1,744.1 | 2.87× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 20,245.5 | 7,045.5 | 2.87× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,450.0 | 1,200.0 | 2.87× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 11,500.0 | 4,000.0 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,557.8 | 541.4 | 2.88× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,646.7 | 1,614.5 | 2.88× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,625.0 | 564.6 | 2.88× faster |
| operator.divmod | 3 elements | 1,140.5 | 395.9 | 2.88× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 41,482.8 | 14,389.5 | 2.88× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 13,216.7 | 4,583.3 | 2.88× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,494.7 | 1,557.9 | 2.89× faster |
| multiply | 1,024 elements | 804.0 | 278.6 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,594.9 | 1,245.3 | 2.89× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,085.0 | 375.7 | 2.89× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,330.8 | 2,537.8 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,794.1 | 1,659.4 | 2.89× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,974.0 | 3,452.2 | 2.89× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,969.0 | 3,103.0 | 2.89× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,752.0 | 1,298.0 | 2.89× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 10,174.0 | 3,519.0 | 2.89× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,967.5 | 3,101.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| divmod | 3 elements | 1,093.8 | 377.7 | 2.90× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,042.9 | 6,571.4 | 2.90× faster |
| absolute | 3 elements | 394.2 | 136.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,672.0 | 1,266.0 | 2.90× faster |
| integer divmod | 3 elements, int64 | 1,063.6 | 366.4 | 2.90× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,087.5 | 374.5 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,228.5 | 1,110.9 | 2.91× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,466.0 | 3,597.8 | 2.91× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,145.8 | 2,455.2 | 2.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 4,926.2 | 1,692.3 | 2.91× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,297.7 | 445.7 | 2.91× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 20,963.6 | 7,200.0 | 2.91× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,971.4 | 6,857.1 | 2.91× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 84,929.2 | 29,146.5 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 437.6 | 150.1 | 2.91× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,116.7 | 4,500.0 | 2.91× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,294.1 | 1,814.1 | 2.92× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 20,014.3 | 6,857.1 | 2.92× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 524,940.0 | 179,840.0 | 2.92× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,537.5 | 1,554.2 | 2.92× faster |
| add | 1,024 elements | 799.1 | 273.5 | 2.92× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,114.3 | 6,542.9 | 2.92× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,071.5 | 2,420.5 | 2.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,063.7 | 1,732.4 | 2.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 19,885.7 | 6,800.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,731.2 | 1,616.8 | 2.93× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 20,436.4 | 6,981.8 | 2.93× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 82,270.0 | 28,098.0 | 2.93× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,737.7 | 2,641.5 | 2.93× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 20,045.5 | 6,836.4 | 2.93× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,372,760.0 | 809,020.0 | 2.93× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,216,820.0 | 1,096,100.0 | 2.93× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,083.3 | 4,450.0 | 2.94× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,078.0 | 3,424.7 | 2.94× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 12,900.0 | 4,383.3 | 2.94× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 558,100.0 | 189,620.0 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,747.7 | 1,612.1 | 2.94× faster |
| round.decimals | 3 elements | 2,742.3 | 930.3 | 2.95× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,235.3 | 419.0 | 2.95× faster |
| ceil | 1,024 elements | 746.0 | 253.0 | 2.95× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 699.0 | 237.0 | 2.95× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,700.0 | 1,593.0 | 2.95× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,415.8 | 1,496.5 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,040.2 | 691.0 | 2.95× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,848.0 | 964.0 | 2.95× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 19,757.1 | 6,685.7 | 2.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,482.8 | 501.6 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,601.2 | 1,218.0 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,116.4 | 715.6 | 2.96× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 13,016.7 | 4,400.0 | 2.96× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,000.0 | 6,757.1 | 2.96× faster |
| subtract | 1,024 elements | 872.3 | 294.7 | 2.96× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 94,906.5 | 32,055.8 | 2.96× faster |
| flatnonzero | 1,024 elements | 4,862.5 | 1,642.0 | 2.96× faster |
| Array method: copy | 1,024 elements | 527.4 | 178.1 | 2.96× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 11,147.6 | 3,761.9 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,072.3 | 1,709.4 | 2.97× faster |
| Array method: flatten | 1,024 elements | 536.3 | 180.7 | 2.97× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,716.9 | 915.4 | 2.97× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,512.5 | 2,867.0 | 2.97× faster |
| squared distance | 1,024 elements | 1,835.9 | 617.6 | 2.97× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,338.1 | 2,466.7 | 2.97× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 19,771.4 | 6,642.9 | 2.98× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 87,603.7 | 29,426.2 | 2.98× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 6,904.9 | 2,319.3 | 2.98× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,583.0 | 4,561.3 | 2.98× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,847.4 | 1,626.3 | 2.98× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 13,016.7 | 4,366.7 | 2.98× faster |
| Array method: prod | 3 elements | 797.5 | 267.5 | 2.98× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,333.3 | 4,466.7 | 2.99× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 32,175.0 | 10,775.0 | 2.99× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,638.1 | 2,557.1 | 2.99× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,012.0 | 1,008.0 | 2.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,483.6 | 496.1 | 2.99× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,582.5 | 1,531.6 | 2.99× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,296.0 | 4,108.6 | 2.99× faster |
| integer not equal | 3 elements, int64 | 410.8 | 137.1 | 3.00× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 13,233.3 | 4,416.7 | 3.00× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,116.5 | 2,374.8 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,714.5 | 1,573.0 | 3.00× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,403,680.0 | 801,820.0 | 3.00× faster |
| in-place multiply | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,510.2 | 503.1 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,487.9 | 495.7 | 3.00× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 49,994.5 | 16,644.2 | 3.00× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,635.0 | 1,210.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,523.4 | 507.0 | 3.00× faster |
| 2D vector component-wise division | pre-existing rows | 464.1 | 154.4 | 3.01× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,946.0 | 980.0 | 3.01× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,772,060.0 | 1,254,140.0 | 3.01× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,755.4 | 915.4 | 3.01× faster |
| arange | 3 elements | 467.4 | 155.2 | 3.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,609.5 | 2,523.8 | 3.02× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,050.7 | 6,649.7 | 3.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,468.4 | 486.7 | 3.02× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 14,157.5 | 4,691.0 | 3.02× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,507.0 | 1,493.0 | 3.02× faster |
| integer equal | 3 elements, int64 | 409.6 | 135.7 | 3.02× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 542,200.0 | 179,560.0 | 3.02× faster |
| integer greater | 3 elements, int64 | 409.2 | 135.4 | 3.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,535.2 | 507.8 | 3.02× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,129.0 | 1,365.8 | 3.02× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,385.8 | 4,089.8 | 3.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 350.0 | 3.03× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,613.5 | 532.8 | 3.03× faster |
| Output reuse: divide: rank 1, same shape, separate | 300,000, float64 | 139,656.0 | 46,108.0 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,926.2 | 1,625.8 | 3.03× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,833.3 | 35,900.0 | 3.03× faster |
| Array method: sum | 1,024 elements | 931.7 | 307.2 | 3.03× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 184,957.3 | 60,919.3 | 3.04× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,604.8 | 2,504.8 | 3.04× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 32,037.5 | 10,550.0 | 3.04× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 20,172.7 | 6,636.4 | 3.04× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 565,320.0 | 185,940.0 | 3.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,650.0 | 9,750.0 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,377.0 | 1,438.7 | 3.04× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 962.8 | 316.3 | 3.04× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,700.0 | 35,700.0 | 3.04× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,010.0 | 988.0 | 3.05× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 7,010.0 | 2,300.0 | 3.05× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,942.0 | 965.3 | 3.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 478.5 | 157.0 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,517.6 | 497.7 | 3.05× faster |
| integer less | 3 elements, int64 | 409.9 | 134.4 | 3.05× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,024.6 | 1,647.4 | 3.05× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,631.2 | 5,121.2 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,000.0 | 3,600.0 | 3.06× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,643.1 | 864.6 | 3.06× faster |
| integer negative | 1,024 elements, int64 | 635.8 | 207.9 | 3.06× faster |
| integer greater equal | 3 elements, int64 | 412.3 | 134.7 | 3.06× faster |
| 2D vector subtraction | pre-existing rows | 481.6 | 157.3 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,534.4 | 3.06× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 464,640.0 | 151,680.0 | 3.06× faster |
| Output reuse: divide: rank 2, same shape, separate | 100,000 × 3, float64 | 141,494.0 | 46,188.0 | 3.06× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,445.3 | 1,123.3 | 3.07× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,954.0 | 2,266.5 | 3.07× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 11,845.7 | 3,857.9 | 3.07× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,524.5 | 9,287.5 | 3.07× faster |
| frombuffer.offset | 3 elements | 582.2 | 189.5 | 3.07× faster |
| flip | 1,024 elements | 457.7 | 148.8 | 3.08× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 15,252.7 | 4,955.5 | 3.08× faster |
| less equal | 3 elements | 424.7 | 138.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,491.4 | 484.4 | 3.08× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,604.0 | 9,282.0 | 3.08× faster |
| flip | 3 elements | 458.8 | 148.8 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,800.0 | 3,500.0 | 3.09× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 8,161.9 | 2,642.9 | 3.09× faster |
| 2D vector addition | pre-existing rows | 472.8 | 153.0 | 3.09× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,521.5 | 815.7 | 3.09× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,742.9 | 2,504.8 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,461.3 | 472.7 | 3.09× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,776.2 | 2,514.3 | 3.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,330.0 | 2,370.0 | 3.09× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,803,600.0 | 1,228,220.0 | 3.10× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,218.5 | 392.7 | 3.10× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,146,280.0 | 1,336,220.0 | 3.10× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,616.7 | 520.8 | 3.10× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 10,419.0 | 3,356.0 | 3.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,940.0 | 8,675.0 | 3.11× faster |
| equal | 3 elements | 425.0 | 136.8 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,655.1 | 532.8 | 3.11× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 8,152.4 | 2,623.8 | 3.11× faster |
| 3D vector addition | pre-existing rows | 474.5 | 152.7 | 3.11× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,932.7 | 3,192.3 | 3.11× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 405,440.0 | 130,300.0 | 3.11× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 201,340.0 | 64,681.3 | 3.11× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,570.0 | 1,788.3 | 3.11× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,041,960.0 | 1,297,120.0 | 3.12× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 471,420.0 | 151,280.0 | 3.12× faster |
| 3D vector unary plus | pre-existing rows | 433.3 | 139.1 | 3.12× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,032.5 | 1,293.5 | 3.12× faster |
| less | 3 elements | 429.1 | 137.6 | 3.12× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 114,400.0 | 36,666.7 | 3.12× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,119.5 | 1,319.5 | 3.12× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,923.0 | 1,255.0 | 3.13× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 9,285.0 | 2,970.0 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 570.0 | 182.3 | 3.13× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,018.2 | 2,563.6 | 3.13× faster |
| diagonal | 32 × 32 | 687.7 | 219.7 | 3.13× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 113,900.0 | 36,366.7 | 3.13× faster |
| Output reuse: divide | 99 × 331, float64, column-major input and output | 15,902.3 | 5,076.2 | 3.13× faster |
| integer less equal | 3 elements, int64 | 424.8 | 135.6 | 3.13× faster |
| 3D vector negation | pre-existing rows | 441.3 | 140.7 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,337.1 | 745.3 | 3.14× faster |
| 2D vector unary plus | pre-existing rows | 428.6 | 136.6 | 3.14× faster |
| greater equal | 3 elements | 425.4 | 135.5 | 3.14× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 10,477.0 | 3,335.0 | 3.14× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,513.8 | 481.5 | 3.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,695.0 | 8,490.0 | 3.14× faster |
| greater | 3 elements | 427.2 | 135.8 | 3.15× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 12,272.2 | 3,899.9 | 3.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,362.9 | 1,067.6 | 3.15× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,422.7 | 451.5 | 3.15× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,709.1 | 2,445.5 | 3.15× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,111,000.0 | 1,303,980.0 | 3.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 849.7 | 269.4 | 3.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,095.0 | 8,275.0 | 3.15× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,584.6 | 818.5 | 3.16× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 114,700.0 | 36,300.0 | 3.16× faster |
| 2D vector component-wise multiplication | pre-existing rows | 479.7 | 151.8 | 3.16× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,250.0 | 395.3 | 3.16× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,573.8 | 813.8 | 3.16× faster |
| divmod | 1,024 elements | 13,796.0 | 4,362.2 | 3.16× faster |
| fliplr | 1,024 elements | 392.2 | 124.0 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 5,810.0 | 1,835.0 | 3.17× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 600.0 | 3.17× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 564.0 | 178.0 | 3.17× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,838.5 | 895.4 | 3.17× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 2,097,880.0 | 661,720.0 | 3.17× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,575.4 | 812.3 | 3.17× faster |
| normalize | 1,024 elements | 3,221.4 | 1,015.9 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,630.1 | 514.1 | 3.17× faster |
| Arguments: interp boundaries | 8 elements | 1,630.5 | 514.0 | 3.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,410.0 | 1,390.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,507.4 | 475.0 | 3.17× faster |
| ptp | 1,024 elements | 2,782.5 | 876.8 | 3.17× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,733.8 | 858.5 | 3.18× faster |
| fliplr | 3 elements | 395.8 | 124.3 | 3.19× faster |
| trace | 1 × 3 | 1,254.3 | 393.7 | 3.19× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,690.0 | 2,100.0 | 3.19× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 15,853.4 | 4,975.4 | 3.19× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,271.2 | 2,281.8 | 3.19× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,211.3 | 693.8 | 3.19× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,647.9 | 516.7 | 3.19× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,350.0 | 1,050.0 | 3.19× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,823.1 | 884.6 | 3.19× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,336.1 | 418.6 | 3.19× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 609,840.0 | 190,840.0 | 3.20× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,237.1 | 700.0 | 3.20× faster |
| diagonal | 1 × 3 | 703.2 | 220.0 | 3.20× faster |
| unique: return index | 512 elements | 15,500.0 | 4,845.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,530.1 | 478.1 | 3.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,240.0 | 2,260.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,201.6 | 1,310.9 | 3.21× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 842,833.3 | 262,700.0 | 3.21× faster |
| Output reuse: divide: rank 3, same shape, separate | 1,000 × 100 × 3, float64 | 154,888.0 | 48,274.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,266.4 | 394.5 | 3.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 594.5 | 185.0 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,285.5 | 1,333.6 | 3.21× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,895.0 | 900.7 | 3.21× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 368.3 | 114.5 | 3.22× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,618.5 | 813.8 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,038.7 | 1,564.8 | 3.22× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 15,510.8 | 4,817.0 | 3.22× faster |
| where | 3 elements | 835.7 | 259.5 | 3.22× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 115,933.3 | 36,000.0 | 3.22× faster |
| Output reuse: subtract | 99 × 331, float64, column-major input and output | 12,839.9 | 3,982.5 | 3.22× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 11,602.5 | 3,597.5 | 3.23× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,291.8 | 710.3 | 3.23× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,715.4 | 841.5 | 3.23× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,456.5 | 450.8 | 3.23× faster |
| Output reuse: add | 512 × 3, float64 | 980.2 | 303.2 | 3.23× faster |
| Output reuse: multiply | 512 × 3, float64 | 967.7 | 299.2 | 3.23× faster |
| logical and: int64 / float scalar first | 10,000 elements | 15,059.0 | 4,655.0 | 3.24× faster |
| linalg.norm | 1,024 elements | 1,548.3 | 478.6 | 3.24× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 7,600.0 | 3.24× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 155,274.0 | 47,948.2 | 3.24× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,461.5 | 9,095.0 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,620.3 | 1,116.8 | 3.24× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,755.8 | 3,317.7 | 3.24× faster |
| integer operator.invert | 3 elements, int64 | 378.9 | 116.8 | 3.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,321.9 | 1,331.6 | 3.25× faster |
| array equal | 1,024 elements | 2,045.5 | 630.2 | 3.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,260.5 | 388.3 | 3.25× faster |
| Column-major output: square | 99 × 331, float64, transposed | 9,791.9 | 3,015.0 | 3.25× faster |
| Output reuse: subtract | 512 × 3, float64 | 978.0 | 301.0 | 3.25× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 10,413.6 | 3,204.4 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,252.7 | 1,308.2 | 3.25× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,652.3 | 815.4 | 3.25× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 159,227.0 | 48,917.7 | 3.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,254.7 | 385.2 | 3.26× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 10,347.5 | 3,174.5 | 3.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,249.6 | 383.2 | 3.26× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 586,040.0 | 179,700.0 | 3.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,253.9 | 384.4 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 718.8 | 220.3 | 3.26× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,411.3 | 432.4 | 3.26× faster |
| eye | 2 × 2 | 1,046.8 | 320.5 | 3.27× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 10,280.0 | 3,143.0 | 3.27× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,744.7 | 3,284.5 | 3.27× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,082,940.0 | 330,660.0 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,869.9 | 1,181.3 | 3.28× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 637,501.7 | 194,580.0 | 3.28× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,963.6 | 5,481.8 | 3.28× faster |
| Array protocol: iter | 1,024 int64 elements | 29,744.0 | 9,075.2 | 3.28× faster |
| negative | 1,024 elements | 692.6 | 211.2 | 3.28× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 422,000.0 | 128,600.0 | 3.28× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,700.0 | 12,400.0 | 3.28× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,610.8 | 795.4 | 3.28× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,010.0 | 1,830.0 | 3.28× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 172,987.5 | 52,660.5 | 3.28× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,194.8 | 668.0 | 3.29× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,907.7 | 884.6 | 3.29× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,766.7 | 12,400.0 | 3.29× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 856,233.3 | 260,433.3 | 3.29× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,606.2 | 792.3 | 3.29× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,601.5 | 790.8 | 3.29× faster |
| 2D vector negation | pre-existing rows | 439.5 | 133.6 | 3.29× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 851,733.3 | 258,800.0 | 3.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 630.2 | 191.5 | 3.29× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,662.5 | 1,112.5 | 3.29× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 173,818.7 | 52,786.8 | 3.29× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,509.5 | 1,671.4 | 3.30× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,640,220.0 | 800,820.0 | 3.30× faster |
| diag | 3 elements | 1,113.0 | 337.5 | 3.30× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,943.1 | 892.3 | 3.30× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 186,784.5 | 56,552.7 | 3.30× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 19,763.6 | 5,981.8 | 3.30× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,444,220.0 | 1,646,260.0 | 3.31× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,090.9 | 5,463.6 | 3.31× faster |
| operator.left shift | 3 elements | 455.1 | 137.4 | 3.31× faster |
| Output reuse: take | 512 × 3, float64 | 5,688.7 | 1,717.5 | 3.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,352.3 | 408.2 | 3.31× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,383,600.0 | 1,623,340.0 | 3.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,350.4 | 407.0 | 3.32× faster |
| Array protocol: reversed | 1,024 int64 elements | 30,422.0 | 9,166.8 | 3.32× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 3,135.4 | 944.6 | 3.32× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.1 | 410.9 | 3.32× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,242.8 | 373.5 | 3.33× faster |
| logical and: int64 / int scalar first | 10,000 elements | 15,461.3 | 4,644.8 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,526.6 | 458.6 | 3.33× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 41,500.0 | 12,466.7 | 3.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,491.0 | 447.7 | 3.33× faster |
| Array method: min | 1,024 elements | 883.6 | 265.2 | 3.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 20,300.0 | 6,090.9 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| integer operator.positive | 3 elements, int64 | 381.4 | 114.4 | 3.33× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 859,366.7 | 257,733.3 | 3.33× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,112.0 | 333.5 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,568.8 | 470.3 | 3.34× faster |
| bool | scalar 1,024 | 299.5 | 89.8 | 3.34× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 848,400.0 | 254,180.0 | 3.34× faster |
| integer operator.negative | 3 elements, int64 | 385.2 | 115.4 | 3.34× faster |
| integer operator.absolute | 3 elements, int64 | 383.3 | 114.8 | 3.34× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,844.3 | 9,531.5 | 3.34× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,585.7 | 1,671.4 | 3.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,533.2 | 458.6 | 3.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 607,714.7 | 181,666.8 | 3.35× faster |
| logical and: int64 / float scalar | 10,000 elements | 15,236.5 | 4,552.5 | 3.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,530.1 | 457.0 | 3.35× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,628.6 | 1,681.0 | 3.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 541,640.0 | 161,700.0 | 3.35× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 22,223.6 | 6,626.2 | 3.35× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,638.1 | 1,681.0 | 3.35× faster |
| Arguments: diag offset | 512 × 3, float64 | 1,040.0 | 310.0 | 3.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,353.1 | 403.1 | 3.36× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 56,529.5 | 16,833.7 | 3.36× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 729.7 | 217.2 | 3.36× faster |
| integer operator.add | 3 elements, int64 | 419.4 | 124.8 | 3.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,873.5 | 2,045.2 | 3.36× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 15,305.5 | 4,553.5 | 3.36× faster |
| bool | scalar 3 | 300.0 | 89.3 | 3.36× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 800.0 | 238.0 | 3.36× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,172.7 | 9,568.7 | 3.36× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,654.5 | 2,572.7 | 3.36× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 824,980.0 | 245,220.0 | 3.36× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 41,500.0 | 12,333.3 | 3.36× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,672.7 | 2,572.7 | 3.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,455.1 | 431.2 | 3.37× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 42,066.7 | 12,466.7 | 3.37× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,745.5 | 2,590.9 | 3.38× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 3,152.3 | 933.8 | 3.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,442.6 | 427.3 | 3.38× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,218.8 | 360.9 | 3.38× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,695,820.0 | 798,200.0 | 3.38× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 9,767.1 | 2,891.1 | 3.38× faster |
| operator.right shift | 3 elements | 457.4 | 135.4 | 3.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 611,014.5 | 180,720.2 | 3.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,358.6 | 401.6 | 3.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,540.2 | 455.1 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,421.3 | 3,077.7 | 3.39× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 15,717.2 | 4,640.8 | 3.39× faster |
| integer operator.multiply | 3 elements, int64 | 425.4 | 125.5 | 3.39× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 610.0 | 180.0 | 3.39× faster |
| integer operator.subtract | 3 elements, int64 | 429.1 | 126.6 | 3.39× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,360.9 | 401.6 | 3.39× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,600.0 | 2,536.4 | 3.39× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 646.0 | 190.5 | 3.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,539.1 | 1,633.2 | 3.39× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 41,266.7 | 12,166.7 | 3.39× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 15,737.5 | 4,639.8 | 3.39× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 9,708.9 | 2,860.1 | 3.39× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,295.9 | 676.3 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,523.0 | 448.4 | 3.40× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,901.0 | 3,209.2 | 3.40× faster |
| squeeze | 1 × 3 | 379.0 | 111.5 | 3.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,200.0 | 3,000.0 | 3.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,496.5 | 3,086.8 | 3.40× faster |
| logical and: int64 / int scalar | 10,000 elements | 15,781.5 | 4,632.8 | 3.41× faster |
| right shift | 1,024 elements | 1,975.7 | 579.9 | 3.41× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 35,137.5 | 10,312.5 | 3.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,350.0 | 3.41× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 42,166.7 | 12,366.7 | 3.41× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 740.6 | 217.2 | 3.41× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,959.5 | 1,161.0 | 3.41× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,685.7 | 1,666.7 | 3.41× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 24,763.1 | 7,256.6 | 3.41× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 32,687.5 | 9,575.0 | 3.41× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 131,488.0 | 38,492.0 | 3.42× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,904.3 | 3,776.5 | 3.42× faster |
| trace | 32 × 32 | 1,241.2 | 363.3 | 3.42× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,695.2 | 1,666.7 | 3.42× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,241.4 | 362.9 | 3.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,415.8 | 3,043.5 | 3.42× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,256.6 | 367.2 | 3.42× faster |
| left shift | 1,024 elements | 1,571.6 | 459.2 | 3.42× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 18,781.8 | 5,481.8 | 3.43× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,614.3 | 1,638.1 | 3.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,490.0 | 1,310.0 | 3.43× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,075,380.0 | 313,740.0 | 3.43× faster |
| clip | 1,024 elements | 3,021.5 | 881.0 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,479.7 | 1,014.5 | 3.43× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,509.0 | 6,561.2 | 3.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,630.0 | 475.0 | 3.43× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 18,909.1 | 5,509.1 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,719.5 | 500.8 | 3.43× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 641,870.8 | 186,862.8 | 3.43× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,745.5 | 2,545.5 | 3.44× faster |
| Arguments: take clip | 8 × 3, float64 | 1,103.7 | 321.3 | 3.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,156.0 | 3,829.0 | 3.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,272.7 | 370.3 | 3.44× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 22,604.8 | 6,577.2 | 3.44× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,957.0 | 860.0 | 3.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,573.4 | 457.4 | 3.44× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.8 | 392.9 | 3.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,509.8 | 438.3 | 3.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,108.2 | 4,094.9 | 3.45× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,507.3 | 3,049.3 | 3.45× faster |
| random.randint | 1,024 elements | 12,325.2 | 3,576.7 | 3.45× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,128.1 | 2,066.7 | 3.45× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,361.3 | 974.5 | 3.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,350.0 | 3,000.0 | 3.45× faster |
| operator.xor | 3 elements | 429.0 | 124.3 | 3.45× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,881.8 | 2,572.7 | 3.45× faster |
| eye | 32 × 32 | 1,468.3 | 425.3 | 3.45× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,777.1 | 514.6 | 3.45× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,432.7 | 994.0 | 3.45× faster |
| diag | 32 elements | 1,526.5 | 442.0 | 3.45× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,060.0 | 886.0 | 3.45× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 854,180.0 | 247,260.0 | 3.45× faster |
| divide: rank 3, same shape, in-place | 1,000 × 100 × 3, float64 | 130,752.0 | 37,838.0 | 3.46× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,320.0 | 1,250.0 | 3.46× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,897.7 | 3,152.7 | 3.46× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,560.3 | 1,029.5 | 3.46× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 830.0 | 240.0 | 3.46× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 35,625.0 | 10,300.0 | 3.46× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,473.0 | 1,004.0 | 3.46× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 760,020.0 | 219,600.0 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,253.5 | 362.1 | 3.46× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 42,366.7 | 12,233.3 | 3.46× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 735.9 | 212.5 | 3.46× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 23,184.3 | 6,693.9 | 3.46× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,158.7 | 334.5 | 3.46× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,396.5 | 403.1 | 3.46× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,073,880.0 | 309,900.0 | 3.47× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,156.6 | 2,930.7 | 3.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,513.7 | 436.7 | 3.47× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,027.3 | 2,604.3 | 3.47× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,918.2 | 2,572.7 | 3.47× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 131,308.0 | 37,866.0 | 3.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,314.8 | 1,244.1 | 3.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,972.3 | 1,144.5 | 3.47× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,087.7 | 2,042.1 | 3.47× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,240.2 | 645.4 | 3.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,277.3 | 368.0 | 3.47× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,836.4 | 2,545.5 | 3.47× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,872.0 | 1,114.5 | 3.47× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,105.2 | 318.0 | 3.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,150.0 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,544.5 | 443.8 | 3.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,433.2 | 1,560.2 | 3.48× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,082.0 | 885.0 | 3.48× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 19,090.9 | 5,481.8 | 3.48× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 21,181.8 | 6,081.8 | 3.48× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 19,000.0 | 5,454.5 | 3.48× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,710.0 | 1,065.0 | 3.48× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 628.0 | 180.0 | 3.49× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,524.6 | 436.9 | 3.49× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,303.5 | 8,684.0 | 3.49× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,118.7 | 1,752.3 | 3.49× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,348.8 | 1,245.3 | 3.49× faster |
| Array method: max | 1,024 elements | 914.2 | 261.8 | 3.49× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 759.4 | 217.2 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 743.7 | 212.5 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,400.0 | 3.50× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,156,166.7 | 901,733.3 | 3.50× faster |
| absolute | 1,024 elements | 754.0 | 215.4 | 3.50× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,719.0 | 1,633.3 | 3.50× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,402.5 | 971.5 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,275.8 | 364.1 | 3.50× faster |
| Arguments: repeat counts | 8 × 3, float64 | 964.7 | 275.0 | 3.51× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 25,090.9 | 7,145.5 | 3.51× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,603.5 | 8,711.5 | 3.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,260.5 | 358.6 | 3.52× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,972.0 | 845.0 | 3.52× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 35,600.0 | 10,112.5 | 3.52× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,283.2 | 364.5 | 3.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,564.5 | 443.7 | 3.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,592.2 | 451.6 | 3.53× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 776.0 | 220.0 | 3.53× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 64,905.0 | 18,399.0 | 3.53× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,686.0 | 761.4 | 3.53× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,546.0 | 1,005.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 71,492.0 | 20,255.5 | 3.53× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,543.1 | 436.9 | 3.53× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,309.1 | 936.4 | 3.53× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 3,319.0 | 939.0 | 3.53× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 25,227.3 | 7,136.4 | 3.54× faster |
| Output reuse: divide: rank 3, same shape, left | 1,000 × 100 × 3, float64 | 130,552.0 | 36,928.0 | 3.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,207.0 | 341.4 | 3.54× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 12,381.2 | 3,501.6 | 3.54× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 564,078.3 | 159,523.0 | 3.54× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,238.0 | 632.5 | 3.54× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 10,247.8 | 2,895.5 | 3.54× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 65,007.0 | 18,361.5 | 3.54× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,275.0 | 925.0 | 3.54× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 24,590.9 | 6,945.5 | 3.54× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 159,603.7 | 45,062.7 | 3.54× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,268.7 | 358.2 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,785.2 | 503.9 | 3.54× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 562,930.8 | 158,841.7 | 3.54× faster |
| integer operator.equal | 3 elements, int64 | 507.8 | 143.3 | 3.54× faster |
| Output reuse: divide: rank 1, same shape, left | 300,000, float64 | 134,458.0 | 37,938.0 | 3.54× faster |
| argmax | 1,024 elements | 1,238.0 | 349.3 | 3.54× faster |
| integer operator.negative | 1,024 elements, int64 | 686.0 | 193.5 | 3.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 60,647.3 | 17,105.8 | 3.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,558.2 | 439.5 | 3.55× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 47,810.0 | 13,483.0 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,405.1 | 396.1 | 3.55× faster |
| integer divmod | 1,024 elements, int64 | 8,928.0 | 2,515.7 | 3.55× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 3,324.0 | 936.0 | 3.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,547.3 | 435.5 | 3.55× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 35,400.0 | 9,962.5 | 3.55× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 24,672.7 | 6,936.4 | 3.56× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 567,246.5 | 159,466.5 | 3.56× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 36,300.0 | 10,200.0 | 3.56× faster |
| Output reuse: divide: rank 2, same shape, left | 100,000 × 3, float64 | 132,762.0 | 37,300.0 | 3.56× faster |
| abs | 1,024 elements | 761.3 | 213.8 | 3.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,435.9 | 403.1 | 3.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,600.0 | 3.56× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 888,522.0 | 249,080.0 | 3.57× faster |
| Column-major output: add | 99 × 331, float64, transposed | 12,342.6 | 3,459.4 | 3.57× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,979.5 | 554.8 | 3.57× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 881,457.3 | 247,014.5 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 5,995.5 | 1,680.0 | 3.57× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,186.6 | 612.4 | 3.57× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,886,060.0 | 1,648,140.0 | 3.57× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 12,356.8 | 3,459.3 | 3.57× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 35,212.5 | 9,850.0 | 3.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,436.3 | 401.6 | 3.58× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 3,393.0 | 948.5 | 3.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,246.5 | 348.4 | 3.58× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 70,738.5 | 19,765.0 | 3.58× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 568,869.7 | 158,906.2 | 3.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,520.7 | 983.2 | 3.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,249.6 | 348.8 | 3.58× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,071.5 | 1,415.5 | 3.58× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,139.5 | 318.0 | 3.58× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,348.7 | 934.5 | 3.58× faster |
| Output reuse: divide: rank 3, same shape, right | 1,000 × 100 × 3, float64 | 131,764.0 | 36,748.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,303.5 | 363.3 | 3.59× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 37,637.5 | 10,487.5 | 3.59× faster |
| sort | 3 elements, non-monotonic | 1,008.5 | 281.0 | 3.59× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,203.1 | 613.4 | 3.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 1,600.0 | 3.59× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,659.0 | 1,018.0 | 3.59× faster |
| Output reuse: divide: rank 1, same shape, right | 300,000, float64 | 136,824.0 | 38,066.0 | 3.59× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 834.0 | 232.0 | 3.59× faster |
| Arguments: repeat counts | 512 × 3, float64 | 6,840.0 | 1,900.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,506.2 | 418.0 | 3.60× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,315.5 | 364.9 | 3.60× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,650.0 | 1,012.5 | 3.60× faster |
| rollaxis | 1 × 3 | 658.0 | 182.5 | 3.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 597.0 | 165.5 | 3.61× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 59,995,633.3 | 16,609,316.7 | 3.61× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,310.0 | 1,470.0 | 3.61× faster |
| Output reuse: divide: rank 2, same shape, right | 100,000 × 3, float64 | 133,884.0 | 37,060.0 | 3.61× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 71,100.0 | 19,659.5 | 3.62× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 899,760.0 | 248,700.0 | 3.62× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 870.0 | 240.0 | 3.62× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 890,076.2 | 245,531.8 | 3.63× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,253.6 | 621.6 | 3.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,377.7 | 379.7 | 3.63× faster |
| operator.right shift | 1,024 elements | 2,032.8 | 560.2 | 3.63× faster |
| Output reuse: any | 512 × 3, float64 | 8,255.0 | 2,274.0 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,753.1 | 482.8 | 3.63× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 171,746.2 | 47,271.0 | 3.63× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,523.4 | 969.5 | 3.63× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,235.4 | 1,164.6 | 3.64× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,101,080.0 | 302,700.0 | 3.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,296.1 | 356.2 | 3.64× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,104,620.0 | 303,580.0 | 3.64× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,361.7 | 374.2 | 3.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,268.4 | 348.4 | 3.64× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,531.6 | 970.2 | 3.64× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,982,200.0 | 1,642,940.0 | 3.64× faster |
| Contour: column slice add | 40 × 2, float64 | 1,002.5 | 275.0 | 3.65× faster |
| Array method: all | 1,024 elements | 2,137.8 | 586.4 | 3.65× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 164,787.5 | 45,187.5 | 3.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,550.8 | 425.0 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,834.4 | 1,050.8 | 3.65× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,253.6 | 617.5 | 3.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,369.1 | 375.0 | 3.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,518.0 | 415.6 | 3.65× faster |
| Output reuse: maximum | 8 × 3, float64 | 559.0 | 153.0 | 3.65× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,480.7 | 952.6 | 3.65× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,680.2 | 2,922.5 | 3.65× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 34,562.5 | 9,450.0 | 3.66× faster |
| Output reuse: minimum | 8 × 3, float64 | 568.8 | 155.5 | 3.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,447.7 | 1,215.4 | 3.66× faster |
| integer operator.bitwise or | 3 elements, int64 | 550.2 | 150.2 | 3.66× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,525.8 | 2,599.1 | 3.67× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,879.2 | 785.4 | 3.67× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 35,937.5 | 9,800.0 | 3.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,372.7 | 374.2 | 3.67× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 3,413.5 | 930.0 | 3.67× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,217.5 | 604.1 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,049.2 | 1,103.1 | 3.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,372.3 | 373.8 | 3.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,329.3 | 362.1 | 3.67× faster |
| random.rand | 3 elements | 730.7 | 198.8 | 3.68× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,096,900.0 | 298,320.0 | 3.68× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,471.1 | 400.0 | 3.68× faster |
| cumsum | 1,024 elements | 3,831.5 | 1,041.8 | 3.68× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,064,620.0 | 289,300.0 | 3.68× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,952.1 | 802.1 | 3.68× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 48,300.0 | 13,120.0 | 3.68× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 158,150.8 | 42,950.2 | 3.68× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,783.7 | 2,656.5 | 3.68× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,690.0 | 730.0 | 3.68× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 10,704.5 | 2,903.5 | 3.69× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,935.4 | 795.8 | 3.69× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 13,859.6 | 3,755.0 | 3.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,551.6 | 420.3 | 3.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,511.3 | 409.4 | 3.69× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 60,169.5 | 16,297.8 | 3.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,556.3 | 421.5 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,378.9 | 373.4 | 3.69× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,655.0 | 1,530.0 | 3.70× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,257.7 | 610.3 | 3.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,520.7 | 410.9 | 3.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,593.7 | 430.5 | 3.70× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,939.6 | 793.7 | 3.70× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,970.8 | 802.1 | 3.70× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,152.6 | 850.9 | 3.71× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,459.8 | 393.7 | 3.71× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,536.3 | 414.1 | 3.71× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,011.0 | 10,239.5 | 3.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,521.1 | 409.4 | 3.72× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,563.3 | 420.3 | 3.72× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,370.1 | 368.0 | 3.72× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,960.4 | 793.7 | 3.73× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,285.5 | 344.5 | 3.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,773.8 | 475.4 | 3.73× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,922.9 | 783.3 | 3.73× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 61,364.7 | 16,437.5 | 3.73× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,053,760.0 | 282,180.0 | 3.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,698.4 | 454.7 | 3.74× faster |
| operator.divmod | 1,024 elements | 8,975.0 | 2,402.2 | 3.74× faster |
| Output reuse: add | 32,768 elements, packed float64 | 11,701.4 | 3,131.8 | 3.74× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 34,778.0 | 9,304.5 | 3.74× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,741.2 | 2,606.0 | 3.74× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,361.5 | 4,644.5 | 3.74× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,285.2 | 343.8 | 3.74× faster |
| Output reuse: multiply | 8 × 3, float64 | 544.0 | 145.5 | 3.74× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,700.0 | 6,600.0 | 3.74× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 10,816.5 | 2,888.0 | 3.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,703.1 | 454.7 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,470.7 | 925.8 | 3.75× faster |
| operator.left shift | 1,024 elements | 1,636.0 | 436.4 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| rollaxis | 16 × 64 | 687.7 | 183.3 | 3.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,284.4 | 342.2 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,482.4 | 927.7 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,509.0 | 934.8 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,467.2 | 390.6 | 3.76× faster |
| broadcast arrays | 3 elements | 1,237.0 | 329.2 | 3.76× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 37,925.0 | 10,092.5 | 3.76× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,094.8 | 1,621.5 | 3.76× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,493.8 | 1,195.4 | 3.76× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 34,943.5 | 9,293.0 | 3.76× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,009.1 | 800.0 | 3.76× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 12,159.0 | 3,228.5 | 3.77× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 25,248.3 | 6,696.2 | 3.77× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 9,878.0 | 2,618.8 | 3.77× faster |
| array equiv | 1,024 elements | 2,455.5 | 650.8 | 3.77× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 428,300.0 | 113,500.0 | 3.77× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,542.2 | 408.6 | 3.77× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,821.1 | 2,071.9 | 3.77× faster |
| integer operator.not equal | 3 elements, int64 | 502.4 | 133.1 | 3.78× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,910.0 | 770.0 | 3.78× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,145.2 | 3,212.2 | 3.78× faster |
| ix | 1,024 elements | 2,195.0 | 580.4 | 3.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,262.1 | 333.6 | 3.78× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,457,033.3 | 913,000.0 | 3.79× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,498.8 | 395.7 | 3.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,305.1 | 344.5 | 3.79× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,716.0 | 452.5 | 3.79× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 10,355.5 | 2,729.5 | 3.79× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,221.5 | 3,219.5 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,480.5 | 389.8 | 3.80× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 8,001.8 | 2,107.0 | 3.80× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 3,054.2 | 804.2 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,862.9 | 1,016.4 | 3.80× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,707.0 | 449.0 | 3.80× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 9,907.7 | 2,605.8 | 3.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,576.9 | 1,203.1 | 3.80× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 10,027.2 | 2,635.3 | 3.81× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 21,126.0 | 5,550.0 | 3.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 4,592.3 | 1,206.2 | 3.81× faster |
| integer operator.greater | 3 elements, int64 | 428.4 | 112.5 | 3.81× faster |
| integer operator.less | 3 elements, int64 | 503.4 | 132.1 | 3.81× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 376,234.0 | 98,678.0 | 3.81× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,110.3 | 1,339.8 | 3.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,800.0 | 6,500.0 | 3.82× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,681.5 | 440.0 | 3.82× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,193.0 | 312.0 | 3.82× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,191.3 | 311.5 | 3.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,098.0 | 287.1 | 3.82× faster |
| bitwise xor | 1,024 elements | 1,014.1 | 264.7 | 3.83× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 382,488.0 | 99,772.0 | 3.83× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,693.0 | 441.5 | 3.83× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 299,703.0 | 78,135.5 | 3.84× faster |
| 2D vector cross product | pre-existing rows | 464.6 | 121.1 | 3.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,528.9 | 918.8 | 3.84× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,512.3 | 914.0 | 3.84× faster |
| intp | scalar 3 | 344.0 | 89.5 | 3.84× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,493.4 | 388.3 | 3.85× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 604,753.3 | 157,180.0 | 3.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,701.6 | 442.2 | 3.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,691.4 | 439.1 | 3.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,015.0 | 7,790.0 | 3.85× faster |
| Output reuse: round | 512 × 3, float64 | 1,575.0 | 408.8 | 3.85× faster |
| int64 | scalar 3 | 344.0 | 89.2 | 3.85× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 910.0 | 236.0 | 3.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,624.2 | 939.8 | 3.86× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,544.5 | 6,881.0 | 3.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,589.5 | 930.5 | 3.86× faster |
| broadcast arrays | 1,024 elements | 1,234.5 | 320.0 | 3.86× faster |
| unique: return counts | 512 elements | 12,890.0 | 3,340.0 | 3.86× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 4,904.6 | 1,270.8 | 3.86× faster |
| intp | scalar 1,024 | 344.5 | 89.2 | 3.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 603,413.5 | 156,172.5 | 3.86× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 26,662.5 | 6,900.0 | 3.86× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 870,041.5 | 225,137.8 | 3.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,820.7 | 471.1 | 3.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,253.1 | 324.2 | 3.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.6 | 926.2 | 3.87× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,031.0 | 783.0 | 3.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,650.0 | 7,400.0 | 3.87× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 4,635.4 | 1,196.9 | 3.87× faster |
| Output reuse: copysign | 8 × 3, float64 | 588.5 | 151.7 | 3.88× faster |
| bitwise or | 1,024 elements | 1,043.8 | 269.0 | 3.88× faster |
| int64 | scalar 1,024 | 344.5 | 88.7 | 3.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,080.5 | 278.3 | 3.88× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 26,687.2 | 6,868.5 | 3.89× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 413,766.7 | 106,466.7 | 3.89× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,198.2 | 822.8 | 3.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,664.5 | 428.1 | 3.89× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 868,669.5 | 223,420.0 | 3.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 599,509.7 | 153,986.2 | 3.89× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,321.5 | 1,623.5 | 3.89× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 4,907.7 | 1,260.0 | 3.89× faster |
| Output reuse: fmax | 8 × 3, float64 | 599.0 | 153.8 | 3.90× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 9,040.0 | 2,320.0 | 3.90× faster |
| Arguments: diag offset | 8 × 3, float64 | 1,192.5 | 306.0 | 3.90× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,265.6 | 324.2 | 3.90× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 651,168.2 | 166,792.0 | 3.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,276.2 | 326.6 | 3.91× faster |
| ix | 3 elements | 2,185.6 | 559.0 | 3.91× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 25,475.0 | 6,512.5 | 3.91× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,346.0 | 855.3 | 3.91× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,262.5 | 322.7 | 3.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,627.0 | 415.6 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,957.4 | 4,330.9 | 3.92× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,657.0 | 423.0 | 3.92× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,580.7 | 914.0 | 3.92× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,497.7 | 382.0 | 3.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,349.2 | 1,109.4 | 3.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,600.0 | 7,800.0 | 3.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,627.3 | 414.5 | 3.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,538.3 | 900.8 | 3.93× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,727.2 | 948.2 | 3.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.9 | 378.5 | 3.93× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,520.7 | 386.7 | 3.93× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,598.5 | 406.5 | 3.93× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,294.6 | 2,617.9 | 3.93× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 11,229.1 | 2,855.0 | 3.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 11,925.0 | 3,030.0 | 3.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 29,475.0 | 7,487.5 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,596.9 | 1,167.6 | 3.94× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,392.0 | 1,623.5 | 3.94× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 419,633.3 | 106,500.0 | 3.94× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,501.2 | 380.5 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.4 | 1,177.7 | 3.95× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,336.9 | 2,617.8 | 3.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,293.4 | 327.3 | 3.95× faster |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | 224,540.0 | 56,820.0 | 3.95× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,464.5 | 370.3 | 3.95× faster |
| copy | 3 elements | 532.0 | 134.5 | 3.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,969.8 | 1,509.2 | 3.96× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,292.6 | 326.6 | 3.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,968.3 | 1,506.7 | 3.96× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,866.0 | 471.1 | 3.96× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,510.2 | 381.3 | 3.96× faster |
| Arguments: searchsorted right | 512 elements | 1,030.0 | 260.0 | 3.96× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,619.9 | 408.6 | 3.96× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 153,774.0 | 38,785.3 | 3.96× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,428.1 | 360.2 | 3.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,865.6 | 4,252.3 | 3.97× faster |
| Arguments: unravel index order | 512 coordinates, F order | 11,860.0 | 2,990.0 | 3.97× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.4 | 913.7 | 3.97× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,402.0 | 353.1 | 3.97× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,827.7 | 460.2 | 3.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,600.0 | 7,200.0 | 3.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 964.7 | 242.8 | 3.97× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,431.6 | 360.2 | 3.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,450.0 | 6,400.0 | 3.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,100.0 | 6,300.0 | 3.98× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,279.7 | 321.1 | 3.99× faster |
| integer operator.less equal | 3 elements, int64 | 524.8 | 131.6 | 3.99× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,305.1 | 327.3 | 3.99× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 2,071.5 | 519.0 | 3.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,150.0 | 7,300.0 | 3.99× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 181,149.3 | 45,353.7 | 3.99× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,782.5 | 446.0 | 4.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,833.2 | 458.6 | 4.00× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,191,520.0 | 298,000.0 | 4.00× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,257.4 | 314.1 | 4.00× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,267.2 | 316.4 | 4.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 27,250.0 | 6,800.0 | 4.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,637.5 | 408.6 | 4.01× faster |
| Output reuse: remainder | 8 × 3, float64 | 923.0 | 230.3 | 4.01× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.1 | 354.3 | 4.01× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,009.0 | 750.0 | 4.01× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,223.7 | 3,293.8 | 4.01× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,690.5 | 918.5 | 4.02× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 420,466.7 | 104,633.3 | 4.02× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,950.0 | 734.0 | 4.02× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 12,960.5 | 3,219.0 | 4.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,698.0 | 918.4 | 4.03× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 34,766.7 | 8,633.3 | 4.03× faster |
| integer operator.greater equal | 3 elements, int64 | 453.9 | 112.7 | 4.03× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,428.9 | 354.7 | 4.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.0 | 1,700.0 | 4.03× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,556.3 | 1,130.5 | 4.03× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 21,348.0 | 5,296.0 | 4.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,011.0 | 250.7 | 4.03× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,142.0 | 779.0 | 4.03× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,193,040.0 | 295,640.0 | 4.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,900.0 | 2,700.0 | 4.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,132.0 | 5,481.6 | 4.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,418.4 | 5,552.3 | 4.04× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,977.3 | 2,718.2 | 4.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,850.0 | 1,200.0 | 4.04× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 26,376.5 | 6,520.2 | 4.05× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,653.1 | 408.6 | 4.05× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 34,000.0 | 8,400.0 | 4.05× faster |
| Output reuse: all | 512 × 3, float64 | 8,745.3 | 2,159.8 | 4.05× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,217.0 | 300.5 | 4.05× faster |
| Arguments: full like array fill | 8 × 3, float64 | 1,069.7 | 264.0 | 4.05× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,470.7 | 362.9 | 4.05× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,067.0 | 756.0 | 4.06× faster |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 3, float64 | 228,220.0 | 56,240.0 | 4.06× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,861.0 | 705.0 | 4.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,427.0 | 351.6 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,013.1 | 249.5 | 4.06× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,220.0 | 300.0 | 4.07× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 12,982.0 | 3,191.5 | 4.07× faster |
| Output reuse: add | 8 × 3, float64 | 627.5 | 154.3 | 4.07× faster |
| array equal | 3 elements | 1,461.5 | 359.3 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,476.6 | 362.9 | 4.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 590.0 | 145.0 | 4.07× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 34,600.0 | 8,500.0 | 4.07× faster |
| integer subtract | 1,024 elements, int64 | 1,109.0 | 272.3 | 4.07× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,877.0 | 706.0 | 4.08× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,939.0 | 721.0 | 4.08× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,293.0 | 317.2 | 4.08× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 29,166.5 | 7,155.0 | 4.08× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 13,789.2 | 3,380.1 | 4.08× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,325.0 | 1,550.0 | 4.08× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 2,120.0 | 519.0 | 4.08× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,510.5 | 369.5 | 4.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,673.4 | 898.4 | 4.09× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| Output reuse: divide | 8 × 3, float64 | 599.5 | 146.5 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,403.5 | 343.0 | 4.09× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,389.2 | 1,561.3 | 4.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,553.9 | 379.7 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,860.2 | 5,341.0 | 4.09× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,374.2 | 1,556.5 | 4.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,310.8 | 2,517.0 | 4.10× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 21,496.0 | 5,246.0 | 4.10× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,507,833.3 | 855,600.0 | 4.10× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,957.0 | 721.0 | 4.10× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,098.0 | 755.0 | 4.10× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 2,073.0 | 505.0 | 4.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,507.4 | 367.2 | 4.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,358.2 | 5,446.1 | 4.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,933.2 | 5,342.2 | 4.11× faster |
| Output reuse: sum | 512 × 3, float64 | 6,807.2 | 1,657.5 | 4.11× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,656.8 | 890.3 | 4.11× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,586,720.0 | 629,740.0 | 4.11× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,892.0 | 704.0 | 4.11× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,108.6 | 269.5 | 4.11× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,263.5 | 2,493.5 | 4.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,674.5 | 649.5 | 4.12× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 10,800.0 | 2,619.0 | 4.12× faster |
| sign | 1,024 elements | 1,540.4 | 373.4 | 4.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,299.2 | 314.8 | 4.13× faster |
| Output reuse: take | 8 × 3, float64 | 1,796.2 | 435.2 | 4.13× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,023.6 | 248.0 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,364.8 | 5,416.4 | 4.13× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,058.0 | 256.2 | 4.13× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 2,122.5 | 514.0 | 4.13× faster |
| Output reuse: equal | 8 × 3, float64 | 569.0 | 137.7 | 4.13× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 958,188.0 | 231,960.0 | 4.13× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,140.0 | 760.0 | 4.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,452.5 | 2,528.8 | 4.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 11,042.9 | 2,671.4 | 4.13× faster |
| Contour: assign row | 40 × 2, float64 | 277.0 | 67.0 | 4.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,453.0 | 1,560.8 | 4.13× faster |
| argwhere | 1,024 elements | 7,700.0 | 1,862.1 | 4.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,311.7 | 317.2 | 4.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,550.0 | 1,100.0 | 4.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 75,333.3 | 18,200.0 | 4.14× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 361,668.0 | 87,376.0 | 4.14× faster |
| Arguments: searchsorted right | 8 elements | 964.5 | 233.0 | 4.14× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,322,460.0 | 561,020.0 | 4.14× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,900.0 | 8,666.7 | 4.14× faster |
| bitwise and | 1,024 elements | 1,091.2 | 263.2 | 4.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,392.3 | 1,541.8 | 4.15× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,843.4 | 444.5 | 4.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,650.0 | 1,600.0 | 4.16× faster |
| Contour: multiply row | 31 × 3, float64 | 1,284.5 | 309.0 | 4.16× faster |
| Output reuse: less equal | 8 × 3, float64 | 582.0 | 140.0 | 4.16× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,701,360.0 | 890,120.0 | 4.16× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 363,690.0 | 87,452.0 | 4.16× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 74,600.0 | 17,933.3 | 4.16× faster |
| Output reuse: floor divide | 8 × 3, float64 | 893.8 | 214.7 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,067.0 | 256.2 | 4.17× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 29,691.8 | 7,128.5 | 4.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,731.6 | 415.6 | 4.17× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,511.5 | 842.7 | 4.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 74,533.3 | 17,866.7 | 4.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 74,700.0 | 17,900.0 | 4.17× faster |
| Output reuse: greater equal | 8 × 3, float64 | 571.8 | 137.0 | 4.17× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 236,140.5 | 56,580.5 | 4.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,536.3 | 368.0 | 4.18× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 11,138.1 | 2,666.7 | 4.18× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,052.5 | 251.9 | 4.18× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,335,380.0 | 559,000.0 | 4.18× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 34,400.0 | 8,233.3 | 4.18× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,954.0 | 707.0 | 4.18× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 2,062.0 | 493.5 | 4.18× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 523,100.0 | 125,180.0 | 4.18× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 362,762.0 | 86,768.0 | 4.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,741.8 | 416.4 | 4.18× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,774.0 | 424.0 | 4.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.8 | 362.5 | 4.18× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 11,000.0 | 2,628.6 | 4.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,538.1 | 2,757.1 | 4.18× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 74,500.0 | 17,800.0 | 4.19× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,510.9 | 360.9 | 4.19× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,579,020.0 | 615,960.0 | 4.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 38,662.5 | 9,212.5 | 4.20× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 75,266.7 | 17,933.3 | 4.20× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 36,533.3 | 8,700.0 | 4.20× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 78,700.0 | 18,733.3 | 4.20× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,626.0 | 387.0 | 4.20× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,067.3 | 253.9 | 4.20× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 644,400.0 | 153,218.0 | 4.21× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 1,014,794.0 | 241,276.0 | 4.21× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 6,907.0 | 1,642.1 | 4.21× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 34,633.3 | 8,233.3 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,511.7 | 359.4 | 4.21× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 33,762.5 | 8,025.0 | 4.21× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,825.0 | 433.6 | 4.21× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,070.6 | 254.3 | 4.21× faster |
| Arguments: full dtype | 8 × 3, int64 | 994.0 | 236.0 | 4.21× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 11,214.3 | 2,661.9 | 4.21× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 815,612.0 | 193,482.0 | 4.22× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,867.8 | 1,391.8 | 4.22× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 1,010,142.0 | 239,404.0 | 4.22× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,576.3 | 373.2 | 4.22× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 76,733.3 | 18,166.7 | 4.22× faster |
| copy | 1,024 elements | 839.8 | 198.8 | 4.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,056.7 | 250.1 | 4.23× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,062.1 | 251.3 | 4.23× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 766,616.0 | 181,346.0 | 4.23× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 22,238.0 | 5,260.0 | 4.23× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 698,842.0 | 165,154.0 | 4.23× faster |
| identity | 2 × 2 | 1,553.0 | 367.0 | 4.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,372.0 | 560.5 | 4.23× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,181.5 | 1,460.5 | 4.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,820.0 | 430.0 | 4.23× faster |
| Contour: multiply row | 36 × 2, float64 | 1,287.5 | 304.0 | 4.24× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 24,982.0 | 5,895.8 | 4.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,619.1 | 382.0 | 4.24× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 36,600.0 | 8,633.3 | 4.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,949.3 | 1,402.5 | 4.24× faster |
| Array protocol: iter | 3 int64 elements | 604.5 | 142.5 | 4.24× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 11,200.0 | 2,638.1 | 4.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.9 | 356.2 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,006.5 | 472.0 | 4.25× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 15,611.5 | 3,672.0 | 4.25× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 364,348.5 | 85,696.5 | 4.25× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 2,069.0 | 486.5 | 4.25× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,621.5 | 3,201.5 | 4.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,441.4 | 338.7 | 4.26× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,405.0 | 330.0 | 4.26× faster |
| Output reuse: invert | 512 × 3, int64 | 1,129.5 | 265.0 | 4.26× faster |
| Contour: multiply row | 40 × 2, float64 | 1,302.5 | 305.5 | 4.26× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,453,633.3 | 809,700.0 | 4.27× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 11,504.8 | 2,695.2 | 4.27× faster |
| Output reuse: argmax | 8 × 3, float64 | 989.3 | 231.7 | 4.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,050.0 | 480.0 | 4.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,521.9 | 356.3 | 4.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,087.4 | 254.5 | 4.27× faster |
| Contour: multiply row | 47 × 2, float64 | 1,365.5 | 319.5 | 4.27× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,088.7 | 254.7 | 4.27× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,135.7 | 2,604.8 | 4.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,452.0 | 1,041.0 | 4.28× faster |
| copysign | 1,024 elements | 2,954.0 | 690.3 | 4.28× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 33,125.0 | 7,737.5 | 4.28× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,358.8 | 2,419.3 | 4.28× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 25,487.5 | 5,950.0 | 4.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,044.9 | 477.3 | 4.28× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,310.8 | 2,406.5 | 4.28× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,635.0 | 381.5 | 4.29× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,205.5 | 1,214.0 | 4.29× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,330.0 | 1,243.0 | 4.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,628.9 | 379.7 | 4.29× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 24,900.0 | 5,800.0 | 4.29× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 14,049.5 | 3,271.0 | 4.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,276.5 | 2,391.5 | 4.30× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 1,020,504.0 | 237,336.0 | 4.30× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 1,008,374.0 | 234,400.0 | 4.30× faster |
| integer add | 1,024 elements, int64 | 1,125.5 | 261.6 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,116.3 | 259.5 | 4.30× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 33,512.5 | 7,787.5 | 4.30× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 33,625.0 | 7,812.5 | 4.30× faster |
| flatnonzero | 3 elements | 1,160.0 | 269.5 | 4.30× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 181,180.0 | 42,040.0 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,113.3 | 258.3 | 4.31× faster |
| identity | 32 × 32 | 1,972.0 | 457.2 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,106.5 | 256.6 | 4.31× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 365,899.5 | 84,800.7 | 4.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 594,858.8 | 137,627.5 | 4.32× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 331,543.7 | 76,681.7 | 4.32× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 1,012,344.0 | 234,132.0 | 4.32× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 331,433.2 | 76,638.7 | 4.32× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,654,860.0 | 1,307,360.0 | 4.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,536.7 | 355.1 | 4.33× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 371,129.0 | 85,745.0 | 4.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,901.2 | 1,360.9 | 4.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 598,126.3 | 137,922.0 | 4.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,310.5 | 2,375.5 | 4.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,660,080.0 | 1,303,860.0 | 4.34× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,226.0 | 973.2 | 4.34× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,432.8 | 4,932.0 | 4.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.1 | 326.6 | 4.35× faster |
| Output reuse: right shift | 8 × 3, int64 | 667.2 | 153.5 | 4.35× faster |
| coplanar: integer points | 10,000 elements | 110,665.8 | 25,456.5 | 4.35× faster |
| operator.xor | 1,024 elements | 1,071.8 | 246.5 | 4.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 29,675.0 | 6,825.0 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,109.4 | 254.7 | 4.36× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 371,350.3 | 85,238.7 | 4.36× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,041.2 | 239.0 | 4.36× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,622.9 | 1,748.7 | 4.36× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,271.1 | 291.4 | 4.36× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 353,161.2 | 80,957.7 | 4.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,657.0 | 379.7 | 4.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 29,425.0 | 6,737.5 | 4.37× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,420.0 | 1,241.0 | 4.37× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,139.7 | 260.9 | 4.37× faster |
| Arguments: diff order axis | 512 × 3, float64 | 8,650.0 | 1,980.0 | 4.37× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,600.0 | 5,400.0 | 4.37× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,250.8 | 285.9 | 4.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 26,575.0 | 6,075.0 | 4.37× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,173.4 | 268.0 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,221.5 | 278.9 | 4.38× faster |
| Contour: multiply row | 32 × 3, float64 | 1,349.0 | 308.0 | 4.38× faster |
| Array method: sum | 3 elements | 659.0 | 150.4 | 4.38× faster |
| integer remainder | 1,024 elements, int64 | 7,888.3 | 1,800.3 | 4.38× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,874,760.0 | 427,360.0 | 4.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 13,827.5 | 3,151.0 | 4.39× faster |
| distance | 1,024 elements | 3,279.4 | 747.2 | 4.39× faster |
| repeat | 3 elements | 973.5 | 221.8 | 4.39× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,855.5 | 1,333.8 | 4.39× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 350,745.2 | 79,883.0 | 4.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,671.1 | 380.5 | 4.39× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,682.8 | 382.8 | 4.40× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,320.0 | 300.0 | 4.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,250.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,800.0 | 2,000.0 | 4.40× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,620.7 | 76,647.0 | 4.40× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 336,852.8 | 76,467.8 | 4.41× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,502.7 | 2,382.3 | 4.41× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,258.5 | 2,326.0 | 4.41× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,276.2 | 1,194.8 | 4.42× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,095,564.5 | 248,020.3 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,292.6 | 292.6 | 4.42× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,055.2 | 1,370.0 | 4.42× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,119.3 | 1,610.5 | 4.42× faster |
| Arguments: ones dtype | 8 × 3, int64 | 935.2 | 211.5 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,288.7 | 291.4 | 4.42× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,653.0 | 373.5 | 4.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 321.9 | 4.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 34,400.0 | 7,766.7 | 4.43× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,354.5 | 530.8 | 4.44× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,473.0 | 332.0 | 4.44× faster |
| vecdot | 3 elements | 914.0 | 206.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,100.0 | 2,500.0 | 4.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,375.5 | 2,336.5 | 4.44× faster |
| hstack | 1,024 elements | 2,253.7 | 507.3 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,089.8 | 470.3 | 4.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,298.0 | 517.0 | 4.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,358.2 | 305.5 | 4.45× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,438.7 | 323.4 | 4.45× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,033.3 | 8,100.0 | 4.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,900.0 | 2,450.0 | 4.45× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,435.9 | 322.7 | 4.45× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,078.5 | 1,363.8 | 4.46× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,750.0 | 6,000.0 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,269.1 | 284.4 | 4.46× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,492.6 | 4,815.2 | 4.46× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 34,675.0 | 7,762.5 | 4.47× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 180,470.3 | 40,378.8 | 4.47× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,213.0 | 1,837.5 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,294.1 | 289.1 | 4.48× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 8,960.0 | 2,000.0 | 4.48× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,484.4 | 331.2 | 4.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,709.0 | 381.3 | 4.48× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,240.6 | 4,737.9 | 4.48× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,197.5 | 1,382.0 | 4.48× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,031.6 | 1,566.7 | 4.49× faster |
| ptp | 3 elements | 2,307.0 | 514.0 | 4.49× faster |
| Output reuse: not equal | 8 × 3, float64 | 620.3 | 138.0 | 4.49× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,262.5 | 1,170.8 | 4.49× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 169,750.7 | 37,765.0 | 4.49× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,512.3 | 1,670.2 | 4.50× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 36,133.3 | 8,033.3 | 4.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,550.0 | 1,900.0 | 4.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| in-place multiply | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise or | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place left shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place right shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,095.8 | 1,129.2 | 4.51× faster |
| Output reuse: greater | 8 × 3, float64 | 625.2 | 138.5 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,290.0 | 950.0 | 4.52× faster |
| integer mod | 1,024 elements, int64 | 8,155.0 | 1,804.5 | 4.52× faster |
| Contour: multiply row | 48 × 2, float64 | 1,403.5 | 310.5 | 4.52× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 34,066.7 | 7,533.3 | 4.52× faster |
| Output reuse: fmin: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | 221,320.0 | 48,900.0 | 4.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,525.0 | 999.2 | 4.53× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,177.5 | 260.0 | 4.53× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,220.0 | 490.0 | 4.53× faster |
| Output reuse: left shift | 8 × 3, int64 | 684.5 | 151.0 | 4.53× faster |
| interp | 3 elements | 1,119.7 | 247.0 | 4.53× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,368.0 | 301.6 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,162.5 | 256.3 | 4.54× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 11,946.0 | 2,632.0 | 4.54× faster |
| interp.unordered | 3 elements | 1,107.2 | 243.8 | 4.54× faster |
| diff | 3 elements | 2,003.5 | 440.5 | 4.55× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 34,900.0 | 7,666.7 | 4.55× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 36,275.0 | 7,962.5 | 4.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,875.0 | 1,070.0 | 4.56× faster |
| Output reuse: fmax: paired column views, reversed, left | 35,937 rows, parent width 2, float64 | 226,380.0 | 49,660.0 | 4.56× faster |
| Contour: add row in-place | 31 × 3, float64 | 1,158.0 | 254.0 | 4.56× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,516.5 | 77,278.5 | 4.56× faster |
| array equiv | 3 elements | 1,844.3 | 404.2 | 4.56× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,755.2 | 823.0 | 4.56× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,159.3 | 77,151.5 | 4.56× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,106,688.0 | 242,383.8 | 4.57× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,233.3 | 1,145.8 | 4.57× faster |
| argmin | 1,024 elements | 1,312.0 | 287.3 | 4.57× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 34,487.5 | 7,550.0 | 4.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,521.9 | 332.8 | 4.57× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,257.0 | 712.0 | 4.57× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,136.0 | 1,341.0 | 4.58× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.0 | 450.0 | 4.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,810.0 | 1,050.0 | 4.58× faster |
| unravel index | 1,024 elements | 15,800.8 | 3,448.5 | 4.58× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,187.5 | 1,350.2 | 4.58× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,843,320.0 | 402,180.0 | 4.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,207.7 | 1,790.0 | 4.59× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,524.6 | 1,640.4 | 4.59× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,211.5 | 263.5 | 4.60× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,386.2 | 301.5 | 4.60× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,269.8 | 276.0 | 4.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,223.4 | 265.6 | 4.61× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,925.0 | 635.0 | 4.61× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.4 | 328.9 | 4.61× faster |
| Output reuse: less | 8 × 3, float64 | 616.2 | 133.5 | 4.62× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 34,800.0 | 7,533.3 | 4.62× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,173.5 | 254.0 | 4.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,135.0 | 2,626.0 | 4.62× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,204.2 | 1,125.0 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,158.7 | 1,114.5 | 4.63× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,144.3 | 1,327.2 | 4.63× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,965.0 | 2,150.0 | 4.63× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,079.2 | 1,095.8 | 4.63× faster |
| integer floor divide | 1,024 elements, int64 | 7,869.5 | 1,694.1 | 4.65× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 697.5 | 150.0 | 4.65× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 16,745.0 | 3,600.0 | 4.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,094.9 | 450.0 | 4.66× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 6,959.6 | 1,494.7 | 4.66× faster |
| integer operator.add | 1,024 elements, int64 | 1,129.6 | 242.5 | 4.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,532.0 | 328.9 | 4.66× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,225,980.0 | 1,121,220.0 | 4.66× faster |
| in-place subtract | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 882,350.7 | 188,994.0 | 4.67× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 3,035.0 | 650.0 | 4.67× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,352.5 | 717.5 | 4.67× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,972.0 | 636.0 | 4.67× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 98,333.3 | 21,033.3 | 4.68× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 36,000.0 | 7,700.0 | 4.68× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,730.0 | 370.0 | 4.68× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,325.5 | 283.3 | 4.68× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 6,868.4 | 1,466.7 | 4.68× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,305.7 | 704.5 | 4.69× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,737.3 | 795.7 | 4.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,438.8 | 306.3 | 4.70× faster |
| bitwise not | 1,024 elements | 1,028.3 | 218.7 | 4.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,100.0 | 4,700.0 | 4.70× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 36,433.3 | 7,733.3 | 4.71× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 3,067.0 | 651.0 | 4.71× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,400.0 | 1,145.8 | 4.71× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,056.0 | 648.0 | 4.72× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,544.5 | 751.3 | 4.72× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,347.4 | 1,556.1 | 4.72× faster |
| Output reuse: mean | 512 × 3, float64 | 9,767.0 | 2,068.5 | 4.72× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,303.5 | 276.0 | 4.72× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,062.0 | 648.0 | 4.73× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 494,320.0 | 104,600.0 | 4.73× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,064.9 | 1,494.7 | 4.73× faster |
| operator.floordiv | 1,024 elements | 7,615.0 | 1,611.0 | 4.73× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,208.0 | 255.5 | 4.73× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,866.5 | 394.5 | 4.73× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 3,072.0 | 648.0 | 4.74× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,491.7 | 1,158.3 | 4.74× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,318.3 | 699.0 | 4.75× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,472.0 | 1,784.3 | 4.75× faster |
| in-place bitwise and | 3 elements | 950.0 | 200.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,450.0 | 6,200.0 | 4.75× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,389.5 | 1,554.4 | 4.75× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,324.6 | 1,540.4 | 4.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 712.3 | 149.8 | 4.76× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 98,000.0 | 20,600.0 | 4.76× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,332.2 | 280.0 | 4.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,330.0 | 910.0 | 4.76× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,368.7 | 1,758.8 | 4.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,358.4 | 285.5 | 4.76× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,114.0 | 654.0 | 4.76× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 98,033.3 | 20,566.7 | 4.77× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,124.7 | 1,704.5 | 4.77× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 17,716.7 | 3,716.7 | 4.77× faster |
| full like | 3 elements | 995.3 | 208.8 | 4.77× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 172,492.0 | 36,114.0 | 4.78× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 17,259.7 | 3,613.5 | 4.78× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 711.7 | 149.0 | 4.78× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,000.0 | 3,766.7 | 4.78× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,329,580.0 | 1,114,400.0 | 4.78× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 98,200.0 | 20,533.3 | 4.78× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 8,800.0 | 1,840.0 | 4.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,584.4 | 331.2 | 4.78× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,279.2 | 476.5 | 4.78× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,105.0 | 649.0 | 4.78× faster |
| bitwise invert | 1,024 elements | 1,026.3 | 214.5 | 4.79× faster |
| full | 3 elements | 755.0 | 157.8 | 4.79× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 863,293.5 | 180,220.5 | 4.79× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,756.5 | 2,659.0 | 4.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 500.0 | 4.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 24,000.0 | 5,000.0 | 4.80× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,000.0 | 3,750.0 | 4.80× faster |
| Array method: min | 3 elements | 684.8 | 142.7 | 4.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,543.0 | 321.1 | 4.81× faster |
| 2D vector addition | existing row, tuple as right operand | 721.1 | 150.0 | 4.81× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 215,880.0 | 44,900.0 | 4.81× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,586.0 | 1,577.2 | 4.81× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,455.9 | 4,667.6 | 4.81× faster |
| column stack | 3 elements | 1,910.2 | 397.0 | 4.81× faster |
| Array method: max | 3 elements | 683.0 | 141.9 | 4.81× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 98,566.7 | 20,466.7 | 4.82× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 17,983.3 | 3,733.3 | 4.82× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,699.0 | 767.7 | 4.82× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,320.8 | 1,104.2 | 4.82× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,849.1 | 591.2 | 4.82× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,569.3 | 740.3 | 4.82× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,407.0 | 1,535.1 | 4.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,549.6 | 321.1 | 4.83× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 497,840.0 | 103,140.0 | 4.83× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 868,694.5 | 179,949.3 | 4.83× faster |
| around | 1,024 elements | 1,750.5 | 362.2 | 4.83× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,886.0 | 2,666.5 | 4.83× faster |
| invert | 1,024 elements | 1,035.6 | 214.0 | 4.84× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,206.0 | 662.0 | 4.84× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 99,000.0 | 20,433.3 | 4.85× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,216.5 | 251.0 | 4.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,300.0 | 4,600.0 | 4.85× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,446.0 | 1,122.7 | 4.85× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,455.0 | 506.0 | 4.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,100.0 | 2,700.0 | 4.85× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,252.6 | 1,493.0 | 4.86× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 98,366.7 | 20,233.3 | 4.86× faster |
| round | 1,024 elements | 1,495.3 | 307.4 | 4.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.87× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,927.0 | 1,625.8 | 4.88× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 344,266.0 | 70,592.0 | 4.88× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 98,866.7 | 20,266.7 | 4.88× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,696.5 | 1,577.2 | 4.88× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,479.0 | 508.0 | 4.88× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,359.0 | 687.0 | 4.89× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,170.0 | 648.0 | 4.89× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,244.0 | 663.0 | 4.89× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,435.5 | 293.3 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,468.8 | 300.0 | 4.90× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,468.7 | 708.2 | 4.90× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,193.0 | 1,468.4 | 4.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,505.1 | 307.0 | 4.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,843.4 | 783.6 | 4.90× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 892,271.0 | 181,869.8 | 4.91× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,700.0 | 550.0 | 4.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,480.5 | 301.6 | 4.91× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,245.6 | 1,475.4 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 748.5 | 152.4 | 4.91× faster |
| Output reuse: round | 8 × 3, float64 | 1,010.0 | 205.5 | 4.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 626,080.8 | 127,269.0 | 4.92× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,186.2 | 647.2 | 4.92× faster |
| Output reuse: std | 512 × 3, float64 | 27,693.8 | 5,622.2 | 4.93× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 43,841.3 | 8,895.0 | 4.93× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 22,195.0 | 4,500.0 | 4.93× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,753,300.0 | 557,760.0 | 4.94× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 504,960.0 | 102,260.0 | 4.94× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,747,020.0 | 556,180.0 | 4.94× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,399.0 | 688.0 | 4.94× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 17,408.5 | 3,523.3 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,280.5 | 2,889.8 | 4.94× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,898.0 | 788.5 | 4.94× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,366.5 | 680.8 | 4.95× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,320.0 | 468.5 | 4.95× faster |
| 3D vector subtraction | existing row, tuple as left operand | 875.2 | 176.7 | 4.95× faster |
| argsort | 3 elements, non-monotonic | 1,325.3 | 267.5 | 4.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,900.0 | 2,200.0 | 4.95× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,216.0 | 649.0 | 4.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,050.0 | 4,650.0 | 4.96× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 633,135.5 | 127,724.0 | 4.96× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 486,559.5 | 98,069.3 | 4.96× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,218.0 | 447.0 | 4.96× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 342,360.0 | 68,988.0 | 4.96× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 585,311.5 | 117,935.0 | 4.96× faster |
| vstack | 1,024 elements | 2,868.3 | 577.2 | 4.97× faster |
| moveaxis | 16 × 64 | 2,322.3 | 467.2 | 4.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,980.0 | 800.0 | 4.97× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,014.0 | 1,408.8 | 4.98× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,561.2 | 313.5 | 4.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,040.0 | 810.0 | 4.99× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,142.0 | 1,231.0 | 4.99× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,966.8 | 394.0 | 4.99× faster |
| in-place add | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 500.0 | 5.00× faster |
| in-place add | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,000.0 | 2,200.0 | 5.00× faster |
| in-place subtract | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place floor divide | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 1,500.0 | 5.00× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,135.7 | 226.8 | 5.01× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,851.6 | 768.8 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 778.0 | 155.3 | 5.01× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,010.5 | 1,199.5 | 5.01× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,580.2 | 1,512.0 | 5.01× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,114.8 | 3,014.0 | 5.01× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 336,348.0 | 67,051.3 | 5.02× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 19,276.0 | 3,842.4 | 5.02× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,800.0 | 1,554.4 | 5.02× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,039.0 | 1,202.0 | 5.02× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,567.5 | 710.0 | 5.02× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,291.3 | 2,246.0 | 5.03× faster |
| Output reuse: stack | 512 × 3, float64 | 6,975.0 | 1,387.0 | 5.03× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,172.5 | 4,408.7 | 5.03× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 166,119.5 | 32,996.0 | 5.03× faster |
| logical and: int64 / float scalar first | 576 elements | 1,987.2 | 394.3 | 5.04× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,217.7 | 67,033.5 | 5.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,647.3 | 1,119.0 | 5.05× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,132.3 | 422.5 | 5.05× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,498.8 | 296.9 | 5.05× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,497.7 | 296.5 | 5.05× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 339,946.0 | 67,291.5 | 5.05× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 18,952.3 | 3,748.4 | 5.06× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,158.5 | 1,218.0 | 5.06× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 18,895.4 | 3,734.1 | 5.06× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 505,120.0 | 99,820.0 | 5.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,150.0 | 820.0 | 5.06× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 249,620.0 | 49,280.0 | 5.07× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,599.0 | 513.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,549.1 | 1,489.5 | 5.07× faster |
| Arguments: fromiter count | 512 Python integers | 8,420.0 | 1,660.0 | 5.07× faster |
| searchsorted | 3 elements | 940.0 | 185.2 | 5.07× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,016.7 | 3,550.0 | 5.08× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,906.7 | 1,163.3 | 5.08× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,615.8 | 1,498.2 | 5.08× faster |
| all | 1,024 elements | 3,096.3 | 609.1 | 5.08× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,056.0 | 404.2 | 5.09× faster |
| Arguments: std ddof | 512 × 3, float64 | 27,495.0 | 5,405.0 | 5.09× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,149.1 | 1,405.3 | 5.09× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 17,746.7 | 3,487.6 | 5.09× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,301.7 | 648.5 | 5.09× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,183.0 | 1,607.0 | 5.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,080.9 | 4,530.9 | 5.09× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 950,225.0 | 186,431.0 | 5.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 594,636.5 | 116,640.0 | 5.10× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,100.0 | 3,550.0 | 5.10× faster |
| moveaxis | 1 × 3 | 2,250.8 | 441.2 | 5.10× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 347,394.0 | 68,104.0 | 5.10× faster |
| Arguments: std correction | 512 × 3, float64 | 27,805.0 | 5,450.0 | 5.10× faster |
| Column-major output: add | 128 × 256, int64, transposed | 17,856.1 | 3,499.3 | 5.10× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,198.2 | 1,410.5 | 5.10× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,702.5 | 1,508.5 | 5.11× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,811.0 | 1,138.0 | 5.11× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 355,487.7 | 69,561.8 | 5.11× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,858.0 | 2,122.8 | 5.12× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,333.3 | 3,583.3 | 5.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 27,785.0 | 5,425.0 | 5.12× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 166,179.5 | 32,442.8 | 5.12× faster |
| logical and: int64 / float scalar | 576 elements | 2,024.7 | 395.3 | 5.12× faster |
| 2D vector subtraction | existing row, tuple as left operand | 876.6 | 171.1 | 5.12× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 140,858.0 | 27,468.0 | 5.13× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 17,227.6 | 3,358.2 | 5.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 960.8 | 187.2 | 5.13× faster |
| Arguments: index range | 8 × 3, float64 | 2,188.3 | 425.8 | 5.14× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 18,083.3 | 3,516.7 | 5.14× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 999,223.5 | 194,317.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,050.0 | 5.14× faster |
| 2D vector addition | existing row, tuple as left operand | 872.6 | 169.5 | 5.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,350.0 | 650.0 | 5.15× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 9,962.5 | 1,930.0 | 5.16× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,080.7 | 1,177.8 | 5.16× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,073.2 | 401.5 | 5.16× faster |
| around | 3 elements | 1,272.0 | 246.3 | 5.17× faster |
| full | 1,024 elements | 1,045.0 | 202.3 | 5.17× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 140,294.0 | 27,140.0 | 5.17× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,898.2 | 753.5 | 5.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,090.0 | 790.0 | 5.18× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,501.2 | 289.8 | 5.18× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,598.7 | 1,467.0 | 5.18× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 334,947.0 | 64,635.5 | 5.18× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 168,650.0 | 32,537.3 | 5.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,450.0 | 2,400.0 | 5.19× faster |
| logical and: int64 / int scalar first | 576 elements | 2,075.7 | 400.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,900.0 | 2,100.0 | 5.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 833.8 | 160.6 | 5.19× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,776.0 | 1,111.7 | 5.20× faster |
| Array protocol: repr | 1,024 int64 elements | 31,785.0 | 6,112.5 | 5.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,630.0 | 890.0 | 5.20× faster |
| diff | 1,024 elements | 2,808.7 | 539.7 | 5.20× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,046.3 | 1,545.7 | 5.21× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,800.0 | 537.5 | 5.21× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 17,662.9 | 3,390.2 | 5.21× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 138,742.0 | 26,622.0 | 5.21× faster |
| full like | 1,024 elements | 1,336.7 | 256.2 | 5.22× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 141,906.0 | 27,178.0 | 5.22× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,362.2 | 452.2 | 5.22× faster |
| 3D vector addition | existing row, tuple as left operand | 914.7 | 175.1 | 5.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,826.5 | 1,115.2 | 5.22× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 251,740.0 | 48,180.0 | 5.22× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,830.0 | 350.0 | 5.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 813.6 | 155.5 | 5.23× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 495,597.7 | 94,680.8 | 5.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 2,100.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,100.0 | 2,500.0 | 5.24× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 142,552.0 | 27,194.0 | 5.24× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,221.0 | 1,186.7 | 5.24× faster |
| Contour: bound column add | 40 × 2, float64 | 647.5 | 123.5 | 5.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,681.2 | 2,035.5 | 5.25× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,622.3 | 1,451.8 | 5.25× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,545.8 | 294.3 | 5.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,502.3 | 285.9 | 5.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,511.7 | 287.5 | 5.26× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,829.5 | 728.3 | 5.26× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 141,358.0 | 26,864.0 | 5.26× faster |
| logical and: int64 / int scalar | 576 elements | 2,160.5 | 410.2 | 5.27× faster |
| integer operator.invert | 1,024 elements, int64 | 1,004.7 | 190.7 | 5.27× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,711.5 | 1,463.5 | 5.27× faster |
| indices | 32 × 32 | 4,009.0 | 760.8 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,820.7 | 4,139.8 | 5.27× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 24,375.0 | 4,620.0 | 5.28× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,580.0 | 3,710.0 | 5.28× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 354,275.2 | 67,066.0 | 5.28× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,562.2 | 6,541.0 | 5.28× faster |
| meshgrid | two 32-element vectors | 13,775.3 | 2,601.3 | 5.30× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,097.0 | 63,630.3 | 5.30× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,640.0 | 3,705.0 | 5.30× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,917.5 | 1,116.0 | 5.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,605.9 | 4,074.2 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 231,300.0 | 43,540.0 | 5.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,100.0 | 1,900.0 | 5.32× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,658.3 | 500.0 | 5.32× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 147,266.0 | 27,692.0 | 5.32× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,613.7 | 1,431.2 | 5.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 340,744.5 | 64,047.5 | 5.32× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,017.7 | 1,881.7 | 5.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,750.0 | 5,400.0 | 5.32× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,195.7 | 412.3 | 5.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,900.0 | 5,800.0 | 5.33× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 18,406.5 | 3,453.3 | 5.33× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 23,500.0 | 4,400.0 | 5.34× faster |
| take | 3 elements | 1,055.5 | 197.5 | 5.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,755.5 | 4,257.8 | 5.34× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 172,847.0 | 32,275.5 | 5.36× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 6,062,660.0 | 1,131,860.0 | 5.36× faster |
| round | 3 elements | 1,056.8 | 197.1 | 5.36× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,085.0 | 1,881.0 | 5.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,486.2 | 836.7 | 5.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,750.0 | 5,350.0 | 5.37× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,005,044.0 | 186,949.7 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.0 | 4,200.0 | 5.38× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 91,283.8 | 16,962.3 | 5.38× faster |
| Column-major output: add | 99 × 331, int64, transposed | 18,061.2 | 3,347.6 | 5.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,160.0 | 400.0 | 5.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,945.0 | 360.0 | 5.40× faster |
| Output reuse: var | 512 × 3, float64 | 26,764.2 | 4,947.5 | 5.41× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,840.0 | 340.0 | 5.41× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,844.7 | 2,002.0 | 5.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 1,900.0 | 5.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,405.1 | 4,131.2 | 5.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,950.0 | 5,700.0 | 5.43× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 17,634.8 | 3,243.4 | 5.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 826.3 | 151.8 | 5.44× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 825.4 | 151.7 | 5.44× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,633.3 | 483.3 | 5.45× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 92,665.3 | 17,007.2 | 5.45× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,411.0 | 442.0 | 5.45× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 6,122,520.0 | 1,121,680.0 | 5.46× faster |
| stack | 1,024 elements | 2,956.4 | 541.2 | 5.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 862.9 | 157.4 | 5.48× faster |
| Arguments: var correction | 512 × 3, float64 | 26,325.0 | 4,800.0 | 5.48× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,655.0 | 3,945.0 | 5.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,164.0 | 2,032.3 | 5.49× faster |
| in-place true divide | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,857.2 | 1,427.8 | 5.50× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 151,881.0 | 27,571.5 | 5.51× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,600.0 | 471.9 | 5.51× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 21,790.0 | 3,950.0 | 5.52× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,438.0 | 441.0 | 5.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 26,810.0 | 4,845.0 | 5.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,056.2 | 3,080.9 | 5.54× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 19,098.7 | 3,443.4 | 5.55× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 148,816.0 | 26,824.0 | 5.55× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 469,346.0 | 84,475.0 | 5.56× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,876.2 | 1,057.5 | 5.56× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 469,595.5 | 84,507.8 | 5.56× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 340.0 | 5.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,680.5 | 1,380.3 | 5.56× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 871.0 | 156.0 | 5.58× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,613.3 | 1,363.2 | 5.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 841.7 | 150.7 | 5.58× faster |
| Arguments: var dtype | 512 × 3, float64 | 26,690.0 | 4,775.0 | 5.59× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 448,855.5 | 80,247.5 | 5.59× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 449,092.7 | 80,138.5 | 5.60× faster |
| fromiter | 1,024 elements | 18,872.7 | 3,354.0 | 5.63× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 871.6 | 154.8 | 5.63× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,708.5 | 1,368.2 | 5.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,796.2 | 1,381.3 | 5.64× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,921.2 | 1,402.5 | 5.65× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,137.0 | 1,086.0 | 5.65× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,950.0 | 345.0 | 5.65× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,469.5 | 1,143.5 | 5.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,402.0 | 777.3 | 5.66× faster |
| sum | 1,024 elements | 1,642.7 | 290.1 | 5.66× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 300.0 | 5.67× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 300.0 | 5.67× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 300.0 | 5.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 300.0 | 5.67× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,857.5 | 327.2 | 5.68× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 458,223.3 | 80,498.2 | 5.69× faster |
| vstack | 3 elements | 2,120.0 | 372.2 | 5.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 878.8 | 154.3 | 5.70× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,673.2 | 1,346.0 | 5.70× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 459,276.3 | 80,415.0 | 5.71× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 11,355.0 | 1,985.0 | 5.72× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,660.0 | 290.0 | 5.72× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,676,933.3 | 292,700.0 | 5.73× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 477,291.5 | 83,241.0 | 5.73× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,411.0 | 1,116.0 | 5.74× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 148,445.3 | 25,840.0 | 5.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,300.0 | 4,400.0 | 5.75× faster |
| Arguments: index range | 512 × 3, float64 | 27,135.0 | 4,715.0 | 5.76× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 147,522.0 | 25,601.0 | 5.76× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 477,926.5 | 82,888.5 | 5.77× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 452,460.0 | 78,340.0 | 5.78× faster |
| ones | 1,024 elements | 1,140.9 | 197.4 | 5.78× faster |
| zeros like: dtype=bool | 8 elements | 1,160.0 | 200.0 | 5.80× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 152,796.0 | 26,320.0 | 5.81× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 18,850.0 | 3,241.8 | 5.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,745.0 | 5,455.0 | 5.82× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 19,085.6 | 3,277.3 | 5.82× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,794.8 | 1,338.0 | 5.83× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,198.5 | 26,118.0 | 5.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,400.0 | 4,700.0 | 5.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,017.2 | 517.5 | 5.83× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 300.0 | 5.83× faster |
| array | 1,024 elements | 37,192.5 | 6,372.3 | 5.84× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,929.7 | 1,358.2 | 5.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,150.0 | 4,300.0 | 5.85× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 454,260.0 | 77,640.0 | 5.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 700.0 | 5.86× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 580,808.0 | 99,160.0 | 5.86× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,982.7 | 1,361.8 | 5.86× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 103,933.3 | 17,700.0 | 5.87× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,230.0 | 550.0 | 5.87× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 1,414,440.0 | 240,534.0 | 5.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,050.0 | 4,600.0 | 5.88× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 23,691.8 | 4,028.1 | 5.88× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 103,933.3 | 17,666.7 | 5.88× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 18,897.3 | 3,212.0 | 5.88× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,650.0 | 450.0 | 5.89× faster |
| Output reuse: clip | 8 × 3, float64 | 2,021.7 | 343.2 | 5.89× faster |
| Arguments: interp period | 512 elements | 19,870.0 | 3,370.0 | 5.90× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 24,080.0 | 4,080.8 | 5.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,350.0 | 4,800.0 | 5.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,211.7 | 712.5 | 5.91× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,074,746.5 | 181,735.0 | 5.91× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,717.0 | 1,304.8 | 5.91× faster |
| Array method: any | 3 elements | 1,573.5 | 266.0 | 5.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,300.0 | 3,600.0 | 5.92× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,081,454.5 | 181,466.2 | 5.96× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 454,380.0 | 75,980.0 | 5.98× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 442,948.7 | 74,045.8 | 5.98× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 104,500.0 | 17,466.7 | 5.98× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 105,300.0 | 17,600.0 | 5.98× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,200.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 105,400.0 | 17,566.7 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,200.0 | 6.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,300.0 | 4,700.0 | 6.02× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,312,980.0 | 549,440.0 | 6.03× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 443,617.0 | 73,570.8 | 6.03× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,232.0 | 204.2 | 6.03× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,333.5 | 1,214.0 | 6.04× faster |
| inner | 3 elements | 957.5 | 158.5 | 6.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 21,419.5 | 3,541.8 | 6.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 30,850.0 | 5,100.0 | 6.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,615.0 | 9,025.0 | 6.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,610.0 | 9,015.0 | 6.06× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 105,266.7 | 17,366.7 | 6.06× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 458,920.0 | 75,700.0 | 6.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,215.0 | 530.0 | 6.07× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 300,820.0 | 49,560.0 | 6.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,586.3 | 3,061.7 | 6.07× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,364.5 | 1,211.0 | 6.08× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,772.5 | 1,274.5 | 6.10× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,683.5 | 1,259.7 | 6.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 21,744.5 | 3,552.0 | 6.12× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 1,460,630.0 | 238,566.0 | 6.12× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,779.3 | 1,269.2 | 6.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,760.0 | 450.0 | 6.13× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,377.8 | 1,201.5 | 6.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,545.0 | 9,045.0 | 6.14× faster |
| integer true divide | 3 elements, int64 | 947.3 | 154.1 | 6.15× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 451,386.5 | 73,397.8 | 6.15× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 451,719.5 | 73,403.0 | 6.15× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 470,740.0 | 76,340.0 | 6.17× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,662,220.0 | 269,440.0 | 6.17× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,700,133.3 | 275,300.0 | 6.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 55,840.0 | 9,030.0 | 6.18× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 18,014.4 | 2,911.7 | 6.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,050.0 | 3,400.0 | 6.19× faster |
| clip | 3 elements | 2,206.1 | 356.2 | 6.19× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,540.0 | 410.0 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 11,665.3 | 1,880.5 | 6.20× faster |
| integer divide | 3 elements, int64 | 950.9 | 153.1 | 6.21× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,986.2 | 641.5 | 6.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 450.0 | 6.22× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 301,420.0 | 48,420.0 | 6.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,240.0 | 520.0 | 6.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,100.0 | 3,700.0 | 6.24× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 450.0 | 6.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,697.0 | 912.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,858.5 | 1,097.0 | 6.25× faster |
| amin | 1,024 elements | 1,656.6 | 264.8 | 6.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,900.0 | 3,500.0 | 6.26× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 486,600.0 | 77,760.0 | 6.26× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 491,020.0 | 78,420.0 | 6.26× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 299,920.0 | 47,800.0 | 6.27× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,135.0 | 340.0 | 6.28× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,034.3 | 641.0 | 6.29× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 305,900.0 | 48,540.0 | 6.30× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,776.3 | 1,232.8 | 6.31× faster |
| tile | 1,024 elements | 3,026.5 | 479.7 | 6.31× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,325.0 | 210.0 | 6.31× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,224.5 | 1,143.0 | 6.32× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,633,700.0 | 258,233.3 | 6.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,290.0 | 520.0 | 6.33× faster |
| argmax | 3 elements | 1,028.5 | 162.5 | 6.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| zeros like: dtype=int | 8 elements | 1,140.0 | 180.0 | 6.33× faster |
| ones | 3 elements | 889.5 | 140.4 | 6.33× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,660.0 | 9,255.0 | 6.34× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,668,633.3 | 263,100.0 | 6.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,550.0 | 4,500.0 | 6.34× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,664,166.7 | 261,200.0 | 6.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 400.0 | 6.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,145.0 | 9,105.0 | 6.39× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,630.0 | 1,194.5 | 6.39× faster |
| zeros like: dtype=float | 8 elements | 1,150.0 | 180.0 | 6.39× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,664,033.3 | 260,400.0 | 6.39× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,629.3 | 1,191.8 | 6.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,800.0 | 4,800.0 | 6.42× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,213.0 | 1,122.5 | 6.43× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,508.3 | 1,168.0 | 6.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,062.2 | 1,253.0 | 6.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 450.0 | 6.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,565.0 | 8,920.0 | 6.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,380.0 | 9,045.0 | 6.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,100.0 | 6.45× faster |
| ones like | 3 elements | 1,202.7 | 186.2 | 6.46× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 487,500.0 | 75,460.0 | 6.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 650.0 | 6.46× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,589.5 | 1,173.0 | 6.47× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,458.7 | 534.0 | 6.48× faster |
| amax | 1,024 elements | 1,641.6 | 253.4 | 6.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,251.8 | 1,273.2 | 6.48× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,661.3 | 1,180.7 | 6.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,550.0 | 4,400.0 | 6.49× faster |
| linspace: dtype=int64 | 512 samples | 7,530.0 | 1,160.0 | 6.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,020.9 | 2,618.2 | 6.50× faster |
| argmin | 3 elements | 985.3 | 151.5 | 6.50× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,478.8 | 1,147.5 | 6.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,631.7 | 1,170.8 | 6.52× faster |
| zeros like: dtype=bool | 512 elements | 1,240.0 | 190.0 | 6.53× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,187.5 | 71,235.5 | 6.53× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,446.5 | 527.7 | 6.53× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,289.8 | 2,186.0 | 6.54× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,399.0 | 4,037.3 | 6.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 31,100.0 | 4,750.0 | 6.55× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 463,206.7 | 70,679.2 | 6.55× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,127.0 | 1,086.5 | 6.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,200.0 | 4,450.0 | 6.56× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,001.0 | 1,368.0 | 6.58× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 17,186.6 | 2,610.4 | 6.58× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,033.5 | 1,220.0 | 6.58× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,574,941.5 | 239,167.2 | 6.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,917.2 | 442.7 | 6.59× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,719.2 | 1,169.7 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: unique options | 512 elements | 31,535.0 | 4,775.0 | 6.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,286.8 | 1,254.5 | 6.61× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,291.2 | 1,254.5 | 6.61× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 420,908.5 | 63,505.7 | 6.63× faster |
| floor divide | 1,024 elements | 14,436.0 | 2,177.1 | 6.63× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,630.8 | 1,147.0 | 6.65× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 17,497.0 | 2,624.9 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,079.7 | 311.7 | 6.67× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,566.0 | 1,133.0 | 6.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,294.8 | 490.2 | 6.72× faster |
| zeros like: dtype=float | 512 elements | 1,380.0 | 205.0 | 6.73× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,740.0 | 407.0 | 6.73× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,754.2 | 1,149.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| integer operator.matmul | 3 elements, int64 | 868.4 | 128.6 | 6.75× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,821.8 | 1,158.2 | 6.75× faster |
| hstack | 3 elements | 1,548.7 | 229.2 | 6.76× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,411.3 | 503.5 | 6.78× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,855,900.0 | 273,866.7 | 6.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,730.0 | 550.0 | 6.78× faster |
| remainder | 1,024 elements | 14,249.5 | 2,100.8 | 6.78× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,605.7 | 1,121.0 | 6.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,968.4 | 289.8 | 6.79× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 102,833.3 | 15,133.3 | 6.80× faster |
| unique: return index | 8 elements | 5,200.0 | 765.0 | 6.80× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,868.8 | 421.5 | 6.81× faster |
| Array method: mean | 1,024 elements | 3,003.2 | 441.0 | 6.81× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 450,291.5 | 66,045.0 | 6.82× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,428.8 | 1,235.0 | 6.82× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 451,811.0 | 66,163.7 | 6.83× faster |
| ones like | 1,024 elements | 1,591.7 | 232.7 | 6.84× faster |
| zeros like: dtype=int | 512 elements | 1,370.0 | 200.0 | 6.85× faster |
| mod | 1,024 elements | 14,398.0 | 2,098.7 | 6.86× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 102,866.7 | 14,966.7 | 6.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.87× faster |
| linspace: dtype=bool | 512 samples | 7,025.0 | 1,020.0 | 6.89× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,149,523.5 | 166,641.0 | 6.90× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,621.8 | 1,240.7 | 6.95× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,082,917.5 | 155,713.5 | 6.95× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,092,952.0 | 157,075.7 | 6.96× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,911,466.7 | 274,533.3 | 6.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 300.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,500.0 | 1,500.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 450.0 | 7.00× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 685,089.5 | 97,742.8 | 7.01× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 157,044.8 | 22,364.0 | 7.02× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,103.8 | 1,153.5 | 7.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,700.0 | 3,800.0 | 7.03× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 460,949.0 | 65,590.5 | 7.03× faster |
| Output reuse: floor divide | 512 × 3, float64 | 22,013.0 | 3,130.8 | 7.03× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,575.2 | 1,077.0 | 7.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 454,473.5 | 64,507.8 | 7.05× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 455,965.8 | 64,706.5 | 7.05× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,791.0 | 396.0 | 7.05× faster |
| cross | 1,024 × 3 | 28,163.0 | 3,992.8 | 7.05× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,822.0 | 400.0 | 7.06× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,096,729.5 | 155,380.2 | 7.06× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 460,650.2 | 65,254.7 | 7.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 800.0 | 7.06× faster |
| Output reuse: stack | 8 × 3, float64 | 2,465.3 | 349.0 | 7.06× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 454,440.0 | 64,280.0 | 7.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,750.0 | 3,500.0 | 7.07× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 155,376.3 | 21,944.2 | 7.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,117.2 | 297.7 | 7.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,869.0 | 1,243.3 | 7.13× faster |
| expand dims | 1,024 elements | 1,414.8 | 198.3 | 7.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,015.7 | 1,122.5 | 7.14× faster |
| broadcast shapes | 1,024 elements | 1,288.5 | 180.3 | 7.15× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 456,658.0 | 63,847.3 | 7.15× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 381,647.0 | 53,286.0 | 7.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,318.5 | 1,160.2 | 7.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,271.9 | 316.4 | 7.18× faster |
| broadcast to | 3 elements | 2,169.5 | 302.0 | 7.18× faster |
| broadcast shapes | 3 elements | 1,295.8 | 180.2 | 7.19× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,646.0 | 368.0 | 7.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,450.0 | 3,400.0 | 7.19× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 156,303.5 | 21,727.7 | 7.19× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,255.5 | 1,147.5 | 7.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 21,700.2 | 3,016.2 | 7.19× faster |
| outer | 3 elements | 2,033.2 | 282.5 | 7.20× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,676.0 | 510.5 | 7.20× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 705.0 | 97.7 | 7.21× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 994,554.0 | 137,897.3 | 7.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.0 | 1,400.0 | 7.21× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,668.0 | 369.0 | 7.23× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,987.0 | 413.0 | 7.23× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,000,125.7 | 138,270.5 | 7.23× faster |
| isclose | 1,024 elements | 18,828.5 | 2,601.3 | 7.24× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,778.7 | 383.5 | 7.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,000.0 | 3,450.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| meshgrid | two 3-element vectors | 12,133.7 | 1,670.5 | 7.26× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,004.0 | 550.7 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,200.0 | 1,400.0 | 7.29× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,483.8 | 203.5 | 7.29× faster |
| mean: empty rows | 576 elements | 8,161.3 | 1,119.0 | 7.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,800.0 | 3,400.0 | 7.29× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,520.3 | 345.5 | 7.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,299.6 | 315.2 | 7.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,625.0 | 2,552.7 | 7.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,766.0 | 378.9 | 7.30× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,688.0 | 368.0 | 7.30× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 747.0 | 102.3 | 7.31× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,084.7 | 559.0 | 7.31× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,704.3 | 1,054.3 | 7.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,366.4 | 323.4 | 7.32× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,588.0 | 489.5 | 7.33× faster |
| broadcast to | 1,024 elements | 2,237.5 | 305.3 | 7.33× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 2,200.0 | 300.0 | 7.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,000.0 | 3,000.0 | 7.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 450.0 | 7.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,015.5 | 1,092.3 | 7.34× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,392.0 | 2,095.2 | 7.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,300.0 | 1,400.0 | 7.36× faster |
| indices | 2 × 2 | 2,682.3 | 364.5 | 7.36× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,873.3 | 2,564.5 | 7.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,411.8 | 1,005.3 | 7.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.37× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,732.0 | 234.2 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,144.5 | 560.0 | 7.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,911.5 | 258.0 | 7.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 491,651.5 | 66,280.7 | 7.42× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 455,139.5 | 61,314.7 | 7.42× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 156,551.3 | 21,066.8 | 7.43× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,730.0 | 367.0 | 7.44× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,160.8 | 559.3 | 7.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,900.0 | 2,800.0 | 7.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 456,981.2 | 61,167.8 | 7.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,900.0 | 3,600.0 | 7.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,200.0 | 2,700.0 | 7.48× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,589.2 | 479.8 | 7.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,825.4 | 377.3 | 7.49× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,204.3 | 427.3 | 7.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,639.5 | 1,151.5 | 7.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,134.0 | 1,083.7 | 7.51× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,732.2 | 762.8 | 7.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,300.0 | 2,700.0 | 7.52× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 434,655.3 | 57,544.3 | 7.55× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 434,543.7 | 57,472.5 | 7.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,706.2 | 357.8 | 7.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,940.5 | 520.0 | 7.58× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,205.3 | 1,082.7 | 7.58× faster |
| operator.matmul | 3 elements | 934.2 | 123.0 | 7.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 29,137.5 | 3,822.3 | 7.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 723,124.8 | 94,773.7 | 7.63× faster |
| repeat | 1,024 elements | 6,522.0 | 854.2 | 7.63× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,618.3 | 1,124.5 | 7.66× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,367.8 | 1,090.8 | 7.67× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,941.0 | 1,032.5 | 7.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,854.3 | 371.1 | 7.69× faster |
| allclose | 1,024 elements | 21,175.0 | 2,751.5 | 7.70× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 15,801.0 | 2,050.8 | 7.70× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 443,866.5 | 57,473.3 | 7.72× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,257.5 | 1,198.5 | 7.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,500.0 | 3,300.0 | 7.73× faster |
| Arguments: split axis | 512 × 3, float64 | 6,070.0 | 785.0 | 7.73× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 444,211.5 | 57,364.5 | 7.74× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 19,165.0 | 2,470.0 | 7.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| integer operator.true divide | 3 elements, int64 | 997.6 | 128.0 | 7.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,730.0 | 350.0 | 7.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,021.9 | 1,540.6 | 7.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 501,819.7 | 64,270.3 | 7.81× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,929.5 | 1,143.5 | 7.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,000.0 | 3,200.0 | 7.81× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,566.0 | 967.5 | 7.82× faster |
| expand dims | 3 elements | 1,399.2 | 178.8 | 7.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,928.2 | 1,140.0 | 7.83× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,535.8 | 195.5 | 7.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,119.0 | 1,661.5 | 7.90× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,095.9 | 2,161.4 | 7.91× faster |
| mean method: out | 512 × 4 × 3, float64 | 57,510.0 | 7,270.0 | 7.91× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,655.5 | 335.5 | 7.92× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,181.0 | 1,033.0 | 7.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 56,980.0 | 7,190.0 | 7.92× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 443,908.0 | 55,998.5 | 7.93× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,751.2 | 347.0 | 7.93× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,140.2 | 1,026.3 | 7.93× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,865.2 | 360.7 | 7.94× faster |
| matmul | 3 elements | 892.7 | 112.3 | 7.95× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 482,374.0 | 60,653.3 | 7.95× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 482,762.7 | 60,603.0 | 7.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,110.0 | 390.0 | 7.97× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,479.7 | 310.9 | 7.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 450,422.0 | 56,407.8 | 7.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 500.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 650.0 | 8.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 500.0 | 8.00× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,769.0 | 1,095.5 | 8.00× faster |
| linspace: dtype=int64 | 8 samples | 5,925.0 | 740.0 | 8.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,640.0 | 7,320.0 | 8.01× faster |
| isneginf | 3 elements | 1,437.7 | 179.2 | 8.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,067.2 | 1,499.6 | 8.05× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 450,902.7 | 55,846.0 | 8.07× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,622.5 | 1,066.5 | 8.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,728.1 | 335.9 | 8.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,115.0 | 2,475.0 | 8.13× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,010.0 | 7,135.0 | 8.13× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 471,294.7 | 57,920.5 | 8.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 490,464.5 | 60,247.0 | 8.14× faster |
| prod | 3 elements | 1,264.5 | 155.2 | 8.14× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,030.3 | 1,591.8 | 8.19× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,370.5 | 1,143.3 | 8.20× faster |
| cumsum | 3 elements | 1,543.5 | 188.3 | 8.20× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,775.5 | 1,069.7 | 8.20× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,902.5 | 53,963.7 | 8.21× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,325.3 | 53,759.3 | 8.23× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,044,582.0 | 126,771.3 | 8.24× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,059,881.0 | 128,505.7 | 8.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,849.5 | 1,191.3 | 8.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,660.5 | 1,651.7 | 8.27× faster |
| zeros like | 1,024 elements | 1,334.4 | 161.3 | 8.27× faster |
| Output reuse: sum | 8 × 3, float64 | 1,822.0 | 220.0 | 8.28× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 492,971.5 | 59,467.8 | 8.29× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 981,303.3 | 118,233.0 | 8.30× faster |
| stack | 3 elements | 2,183.7 | 262.4 | 8.32× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,088.8 | 2,052.0 | 8.33× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 767,248.3 | 92,074.0 | 8.33× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 443,288.5 | 53,166.5 | 8.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 442,527.8 | 52,859.7 | 8.37× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,035.5 | 360.5 | 8.42× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,630.0 | 430.0 | 8.44× faster |
| Output reuse: radians | 512 × 3, float64 | 2,539.7 | 300.3 | 8.46× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 32,066.5 | 3,788.8 | 8.46× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 10,230.0 | 1,207.0 | 8.48× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,219.7 | 1,087.0 | 8.48× faster |
| isneginf | 1,024 elements | 2,273.0 | 267.5 | 8.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| random.uniform | 3 elements | 2,234.2 | 262.0 | 8.53× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| Output reuse: prod | 8 × 3, float64 | 1,750.0 | 203.7 | 8.59× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,892.0 | 1,150.0 | 8.60× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,564.0 | 298.0 | 8.60× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,061,854.8 | 123,202.0 | 8.62× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,298.0 | 382.5 | 8.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.63× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,230.5 | 258.3 | 8.64× faster |
| tile | 3 elements | 2,488.0 | 285.7 | 8.71× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 10,475.0 | 1,200.0 | 8.73× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,678.7 | 1,564.5 | 8.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,492.3 | 284.2 | 8.77× faster |
| deg2rad | 1,024 elements | 1,988.8 | 226.7 | 8.77× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,379.5 | 1,066.8 | 8.79× faster |
| degrees | 1,024 elements | 2,020.9 | 229.4 | 8.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,935.0 | 8,165.0 | 8.81× faster |
| split | 1,024 elements | 7,018.5 | 793.3 | 8.85× faster |
| rad2deg | 1,024 elements | 2,014.9 | 226.6 | 8.89× faster |
| outer | 1,024 elements | 15,890.5 | 1,784.0 | 8.91× faster |
| linspace: endpoint=False | 512 samples | 4,730.0 | 530.0 | 8.92× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 29,995.0 | 3,350.0 | 8.95× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,555.0 | 7,960.0 | 8.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 600.0 | 9.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,620.0 | 7,940.0 | 9.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,108.5 | 343.0 | 9.06× faster |
| radians | 1,024 elements | 2,026.0 | 223.4 | 9.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.4 | 429.3 | 9.09× faster |
| array split | 1,024 elements | 6,408.2 | 702.8 | 9.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,520.0 | 605.0 | 9.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| cumprod | 3 elements | 1,365.7 | 148.7 | 9.18× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 473,983.5 | 51,522.0 | 9.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 437,340.8 | 47,499.0 | 9.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,950.0 | 428.1 | 9.23× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,435.0 | 263.7 | 9.23× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,080.0 | 1,200.0 | 9.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,136.5 | 338.2 | 9.27× faster |
| linspace | 1,024 elements | 5,871.8 | 632.4 | 9.28× faster |
| Array method: mean | 3 elements | 2,498.2 | 269.0 | 9.29× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 5,132.3 | 552.0 | 9.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 472,480.5 | 50,740.0 | 9.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 437,579.5 | 46,931.5 | 9.32× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,620.0 | 710.0 | 9.32× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 454,359.8 | 48,692.0 | 9.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 600.0 | 9.33× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,826.0 | 1,800.0 | 9.35× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,625.0 | 5,950.0 | 9.35× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,572.0 | 275.0 | 9.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,495.0 | 5,810.0 | 9.38× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,848.8 | 48,667.2 | 9.39× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 72,795.0 | 7,735.0 | 9.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,650.0 | 600.0 | 9.42× faster |
| Output reuse: all | 8 × 3, float64 | 1,971.2 | 209.0 | 9.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,966.0 | 208.0 | 9.45× faster |
| Arguments: identity dtype | 512 × 512, int64 | 318,535.0 | 33,695.0 | 9.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,244.1 | 660.2 | 9.46× faster |
| determinant | 3 × 3 | 2,709.6 | 286.2 | 9.47× faster |
| zeros like | 3 elements | 1,027.2 | 108.1 | 9.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,600.0 | 800.0 | 9.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 600.0 | 9.50× faster |
| linalg.det | 3 × 3 | 2,719.8 | 285.9 | 9.51× faster |
| Array method: any | 1,024 elements | 2,500.0 | 262.5 | 9.52× faster |
| Output reuse: amax | 8 × 3, float64 | 1,955.5 | 205.0 | 9.54× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,805.0 | 5,640.0 | 9.54× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 798,533.3 | 83,700.0 | 9.54× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 480,513.7 | 50,289.7 | 9.55× faster |
| mean | 1,024 elements | 3,093.8 | 323.2 | 9.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 478,575.8 | 49,888.2 | 9.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 500.0 | 9.60× faster |
| split | 3 elements | 6,152.7 | 635.5 | 9.68× faster |
| sum | 3 elements | 1,298.3 | 134.1 | 9.68× faster |
| Output reuse: amin | 8 × 3, float64 | 1,952.7 | 201.3 | 9.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 780,467.8 | 80,410.7 | 9.71× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 77,720.5 | 7,993.0 | 9.72× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 148,750.5 | 15,285.0 | 9.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,800.0 | 800.0 | 9.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 400.0 | 9.75× faster |
| 3D vector dot product | pre-existing rows | 704.7 | 72.3 | 9.75× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,436.7 | 1,579.7 | 9.77× faster |
| fabs | 1,024 elements | 2,444.5 | 250.0 | 9.78× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,926.5 | 196.8 | 9.79× faster |
| amin | 3 elements | 1,258.4 | 128.5 | 9.79× faster |
| Array method: all | 3 elements | 1,308.7 | 133.4 | 9.81× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,839.5 | 391.2 | 9.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,455.0 | 2,895.0 | 9.83× faster |
| Arguments: split axis | 8 × 3, float64 | 6,943.7 | 706.0 | 9.84× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 780,946.7 | 79,356.0 | 9.84× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,423.0 | 144.3 | 9.86× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 336,330.0 | 34,070.0 | 9.87× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,360.0 | 6,620.0 | 9.87× faster |
| linspace: dtype=bool | 8 samples | 5,530.0 | 560.0 | 9.88× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 450,977.8 | 45,512.7 | 9.91× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 701,630.5 | 70,686.3 | 9.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 78,450.0 | 7,895.0 | 9.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,095.0 | 5,520.0 | 9.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 78,760.0 | 7,880.0 | 9.99× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 400.0 | 10.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 500.0 | 10.00× faster |
| 2D vector dot product | pre-existing rows | 709.9 | 70.9 | 10.02× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 296,135.0 | 29,485.0 | 10.04× faster |
| array split | 3 elements | 5,580.2 | 553.5 | 10.08× faster |
| Output reuse: amax | 512 × 3, float64 | 14,807.3 | 1,466.3 | 10.10× faster |
| linspace: retstep=True | 512 samples | 5,455.0 | 540.0 | 10.10× faster |
| unique: axis=0, return counts | 512 × 2 | 220,145.0 | 21,775.0 | 10.11× faster |
| Arguments: interp period | 8 elements | 10,525.5 | 1,041.0 | 10.11× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 406,783.5 | 40,187.0 | 10.12× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,525.0 | 6,565.0 | 10.13× faster |
| diagflat | 32 elements | 5,201.3 | 513.3 | 10.13× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 700.0 | 10.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 477,242.0 | 46,912.0 | 10.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 500.0 | 10.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,523.0 | 539.0 | 10.25× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 723,994.8 | 70,496.5 | 10.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 476,678.7 | 46,339.8 | 10.29× faster |
| Output reuse: amin | 512 × 3, float64 | 14,833.0 | 1,441.7 | 10.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 828,321.7 | 80,333.8 | 10.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,650.0 | 450.0 | 10.33× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 825,866.7 | 79,600.0 | 10.38× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,375.0 | 710.0 | 10.39× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 489,922.0 | 47,076.5 | 10.41× faster |
| amax | 3 elements | 1,370.9 | 131.5 | 10.42× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,628.5 | 348.0 | 10.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,318.5 | 1,179.5 | 10.44× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 827,349.0 | 79,040.2 | 10.47× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 162,044.5 | 15,471.5 | 10.47× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,950.0 | 280.0 | 10.54× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 176,180.0 | 16,680.0 | 10.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 500.0 | 10.60× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 84,271.5 | 7,938.0 | 10.62× faster |
| isposinf | 1,024 elements | 2,855.0 | 268.8 | 10.62× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 490,349.2 | 46,145.5 | 10.63× faster |
| isposinf | 3 elements | 1,877.5 | 176.2 | 10.65× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,529.2 | 330.5 | 10.68× faster |
| dot | 3 elements | 754.6 | 70.4 | 10.72× faster |
| in-place mod | 1,024 elements | 8,600.0 | 800.0 | 10.75× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 832,066.7 | 77,366.7 | 10.75× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 794,266.7 | 73,766.7 | 10.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 650.0 | 10.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 500.0 | 10.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 500.0 | 10.80× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,779.7 | 2,662.2 | 10.81× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 509,363.5 | 47,044.3 | 10.83× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,049.5 | 189.2 | 10.83× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 814,233.3 | 75,166.7 | 10.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,733.7 | 159.8 | 10.85× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,838.5 | 1,180.5 | 10.88× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 5,995.0 | 550.0 | 10.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,859.0 | 261.5 | 10.93× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 517,952.0 | 47,238.0 | 10.96× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 816,766.7 | 74,366.7 | 10.98× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 500.0 | 11.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 500.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 500.0 | 11.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,170.0 | 470.0 | 11.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 500.0 | 11.00× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 518,145.5 | 47,064.5 | 11.01× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 393,700.0 | 35,733.3 | 11.02× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 508,480.7 | 46,077.0 | 11.04× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 523,684.0 | 47,430.0 | 11.04× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,704.5 | 154.3 | 11.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.0 | 450.0 | 11.11× faster |
| squared length | 3 elements | 741.5 | 66.7 | 11.12× faster |
| unique: axis=0, return index | 512 × 2 | 240,995.0 | 21,670.0 | 11.12× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 517,001.8 | 46,438.0 | 11.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 700.0 | 11.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 526,210.5 | 47,012.0 | 11.19× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 817,900.0 | 73,000.0 | 11.20× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,298.0 | 1,095.5 | 11.23× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,979.3 | 176.3 | 11.23× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,610.0 | 410.0 | 11.24× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,346.5 | 297.5 | 11.25× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 829,000.0 | 73,533.3 | 11.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 700.0 | 11.29× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 412,800.0 | 36,533.3 | 11.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,090.0 | 450.0 | 11.31× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 526,634.0 | 46,430.0 | 11.34× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 524,836.7 | 46,195.5 | 11.36× faster |
| argwhere | 3 elements | 2,469.4 | 216.8 | 11.39× faster |
| linspace: dtype=float64 | 512 samples | 5,930.0 | 520.0 | 11.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 535,482.8 | 46,943.5 | 11.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,285.0 | 1,770.0 | 11.46× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,145.2 | 273.5 | 11.50× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 534,574.2 | 46,449.8 | 11.51× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 415,333.3 | 36,066.7 | 11.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,101.0 | 182.3 | 11.53× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,846,420.0 | 937,180.0 | 11.57× faster |
| diagflat | 3 elements | 4,740.0 | 409.0 | 11.59× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,471.3 | 299.0 | 11.61× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,338,100.0 | 459,720.0 | 11.61× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,470.0 | 470.0 | 11.64× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 768,924.0 | 66,059.7 | 11.64× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 431,766.7 | 37,066.7 | 11.65× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,113.3 | 181.2 | 11.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,830.0 | 1,094.8 | 11.72× faster |
| interp.periodic | 3 elements | 11,726.0 | 999.3 | 11.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 261,570.0 | 22,280.0 | 11.74× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 712,908.7 | 60,647.2 | 11.76× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 765,656.8 | 65,086.5 | 11.76× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 550,266.0 | 46,774.0 | 11.76× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,815.5 | 494.0 | 11.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,425.0 | 1,645.0 | 11.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 558,121.5 | 47,160.7 | 11.83× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 541,208.0 | 45,722.0 | 11.84× faster |
| 3D vector squared length | pre-existing rows | 836.2 | 70.4 | 11.88× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 413,900.0 | 34,800.0 | 11.89× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 542,058.0 | 45,558.0 | 11.90× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 545,054.0 | 45,770.0 | 11.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,442.0 | 1,044.0 | 11.92× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,488.3 | 292.0 | 11.95× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 955,896.8 | 80,014.7 | 11.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,428.0 | 1,036.0 | 12.00× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 554,434.0 | 46,138.0 | 12.02× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 552,866.0 | 45,980.0 | 12.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,855.0 | 1,650.0 | 12.03× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 412,866.7 | 34,233.3 | 12.06× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 556,446.5 | 46,116.7 | 12.07× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 954,677.0 | 78,944.8 | 12.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 500.0 | 12.10× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 569,514.5 | 46,959.0 | 12.13× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,682,080.0 | 467,020.0 | 12.17× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,375.2 | 687.0 | 12.19× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 13,063.0 | 1,069.0 | 12.22× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 550,560.0 | 44,928.0 | 12.25× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 736,702.2 | 60,077.0 | 12.26× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,231.5 | 1,160.5 | 12.26× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,658.5 | 298.0 | 12.28× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 568,140.5 | 46,220.0 | 12.29× faster |
| 2D vector squared length | pre-existing rows | 858.5 | 69.8 | 12.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 600.0 | 12.33× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,146.0 | 1,062.5 | 12.37× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 565,950.0 | 45,644.0 | 12.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,761.5 | 141.5 | 12.45× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 463,600.0 | 37,233.3 | 12.45× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,702,520.0 | 938,820.0 | 12.47× faster |
| roll | 1,024 elements | 6,781.3 | 543.7 | 12.47× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,005.0 | 480.0 | 12.51× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 563,468.0 | 44,788.0 | 12.58× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 8,144.2 | 647.0 | 12.59× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 434,533.3 | 34,500.0 | 12.60× faster |
| linspace: endpoint=False | 8 samples | 4,300.0 | 340.0 | 12.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,600.0 | 1,700.0 | 12.71× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 254,887.0 | 19,911.0 | 12.80× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,260.0 | 410.0 | 12.83× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,046.0 | 1,088.8 | 12.90× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 606,468.0 | 46,875.5 | 12.94× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 432,660.0 | 33,400.0 | 12.95× faster |
| linspace: retstep=True | 8 samples | 4,665.0 | 360.0 | 12.96× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,800.0 | 370.0 | 12.97× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 493,100.0 | 37,980.0 | 12.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 600.0 | 13.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 494,640.0 | 38,000.0 | 13.02× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,508.0 | 192.5 | 13.03× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 606,511.0 | 46,046.3 | 13.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,731.7 | 131.3 | 13.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Arguments: size axis | 512 × 3, float64 | 1,990.0 | 150.0 | 13.27× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,200.5 | 164.5 | 13.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,100.0 | 1,500.0 | 13.40× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 702,365.0 | 52,297.3 | 13.43× faster |
| nanmax | 1,024 elements, finite/NaN | 3,557.0 | 264.8 | 13.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,500.0 | 1,000.0 | 13.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,500.0 | 1,000.0 | 13.50× faster |
| nanmin | 1,024 elements, finite/NaN | 3,611.7 | 266.0 | 13.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,550.0 | 1,500.0 | 13.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 400.0 | 13.75× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 441,240.0 | 32,020.0 | 13.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,000.0 | 1,450.0 | 13.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| Arguments: randint dtype | 8 Boolean elements | 5,274.2 | 378.5 | 13.93× faster |
| roll | 3 elements | 6,315.3 | 451.8 | 13.98× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 36,633.5 | 2,607.5 | 14.05× faster |
| isclose | 16 × 16, strided int64, broadcast column | 22,154.2 | 1,571.0 | 14.10× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,540.8 | 250.3 | 14.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| Arguments: size axis | 8 × 3, float64 | 2,021.3 | 141.0 | 14.34× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 187,918.3 | 13,046.5 | 14.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,250.0 | 500.0 | 14.50× faster |
| nansum | 1,024 elements, finite/NaN | 9,129.2 | 629.0 | 14.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 500.0 | 14.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,850.0 | 1,000.0 | 14.85× faster |
| Arguments: unique equal nan | 8 elements | 9,128.8 | 611.0 | 14.94× faster |
| mean | 3 elements | 2,544.0 | 169.8 | 14.99× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,100.0 | 1,000.0 | 15.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 500.0 | 15.10× faster |
| var | 1,024 elements | 12,023.7 | 793.0 | 15.16× faster |
| squared distance | 3 elements | 1,244.6 | 81.3 | 15.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,850.0 | 1,100.0 | 15.32× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,515.0 | 360.0 | 15.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 450.0 | 15.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,630.0 | 430.0 | 15.42× faster |
| linspace: dtype=float64 | 8 samples | 5,090.0 | 330.0 | 15.42× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,179.5 | 268.3 | 15.58× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 741,495.0 | 47,354.0 | 15.66× faster |
| any | 3 elements | 2,493.0 | 158.2 | 15.75× faster |
| 3D vector distance | pre-existing rows | 2,278.1 | 143.7 | 15.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 740,741.5 | 46,591.0 | 15.90× faster |
| std | 1,024 elements | 12,817.7 | 792.5 | 16.17× faster |
| 2D vector distance | pre-existing rows | 2,286.7 | 141.1 | 16.21× faster |
| 3D vector squared distance | pre-existing rows | 1,429.9 | 87.6 | 16.32× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 777,916.2 | 47,164.5 | 16.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 400.0 | 16.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,450.0 | 450.0 | 16.56× faster |
| 3D vector length (norm) | pre-existing rows | 1,471.6 | 88.8 | 16.57× faster |
| 2D vector length (norm) | pre-existing rows | 1,500.7 | 90.6 | 16.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 400.0 | 16.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,650.0 | 400.0 | 16.62× faster |
| linalg.norm | 3 elements | 1,396.7 | 83.7 | 16.68× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 779,270.0 | 46,544.5 | 16.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 400.0 | 16.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 400.0 | 16.75× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,380.0 | 440.0 | 16.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,750.0 | 400.0 | 16.87× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 400.0 | 16.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,550.0 | 800.0 | 16.94× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 400.0 | 17.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 400.0 | 17.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 400.0 | 17.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 400.0 | 17.00× faster |
| nanmin | 3 elements, finite/NaN | 3,122.0 | 182.5 | 17.11× faster |
| random.randint | 3 elements | 5,107.5 | 298.2 | 17.12× faster |
| nanmax | 3 elements, finite/NaN | 3,091.0 | 179.7 | 17.20× faster |
| random.seed | seed value | 1,452.5 | 84.2 | 17.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 400.0 | 17.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 400.0 | 17.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 400.0 | 17.25× faster |
| 2D vector squared distance | pre-existing rows | 1,439.9 | 82.9 | 17.38× faster |
| linspace | 3 elements | 4,600.6 | 262.8 | 17.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,000.0 | 900.0 | 17.78× faster |
| all | 3 elements | 2,160.7 | 121.2 | 17.82× faster |
| Output reuse: var | 8 × 3, float64 | 10,292.0 | 576.5 | 17.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,100.0 | 900.0 | 17.89× faster |
| sum | 128 values, packed bool | 2,401.5 | 134.0 | 17.92× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,417.7 | 301.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,700.0 | 800.0 | 18.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 878,080.5 | 47,283.8 | 18.57× faster |
| any | 1,024 elements | 2,851.5 | 153.5 | 18.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,900.0 | 800.0 | 18.62× faster |
| Output reuse: std | 8 × 3, float64 | 10,885.7 | 583.0 | 18.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,542.7 | 562.8 | 18.73× faster |
| normalize | 3 elements | 2,260.0 | 120.1 | 18.82× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,450.0 | 980.0 | 18.83× faster |
| allclose | 16 × 16, strided float64, broadcast column | 23,388.5 | 1,239.8 | 18.87× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 880,647.0 | 46,544.5 | 18.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 700.0 | 19.00× faster |
| unique: return counts | 8 elements | 9,570.0 | 500.0 | 19.14× faster |
| Arguments: unique options | 8 elements | 17,808.2 | 928.5 | 19.18× faster |
| Output reuse: mean | 8 × 3, float64 | 4,217.3 | 219.0 | 19.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,400.0 | 900.0 | 19.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,550.0 | 700.0 | 19.36× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,239.0 | 321.8 | 19.39× faster |
| isclose | 16 × 16, strided float64, broadcast column | 21,053.5 | 1,084.0 | 19.42× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,082.2 | 563.5 | 19.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,800.0 | 750.0 | 19.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 800.0 | 19.75× faster |
| Arguments: var correction | 8 × 3, float64 | 10,462.7 | 517.5 | 20.22× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,802.5 | 286.2 | 20.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,200.0 | 700.0 | 20.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,400.0 | 800.0 | 20.50× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,200.0 | 1,220.0 | 20.66× faster |
| Arguments: std correction | 8 × 3, float64 | 11,045.5 | 534.0 | 20.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,500.0 | 700.0 | 20.71× faster |
| 2D vector normalization | pre-existing rows | 2,565.2 | 123.5 | 20.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,650.0 | 800.0 | 20.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,650.0 | 700.0 | 20.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,700.0 | 700.0 | 21.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,800.0 | 700.0 | 21.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,800.0 | 700.0 | 21.14× faster |
| sum | 16,384 values, packed bool | 14,294.0 | 674.0 | 21.21× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,961.8 | 514.5 | 21.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,589.5 | 496.5 | 21.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,250.0 | 800.0 | 21.56× faster |
| distance | 3 elements | 3,117.3 | 143.8 | 21.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,100.0 | 600.0 | 21.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,400.0 | 700.0 | 22.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,500.0 | 700.0 | 22.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,400.0 | 600.0 | 22.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,650.0 | 700.0 | 22.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 700.0 | 22.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,500.0 | 600.0 | 22.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,500.0 | 600.0 | 22.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,550.0 | 600.0 | 22.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,850.0 | 700.0 | 22.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,000.0 | 700.0 | 22.86× faster |
| 3D vector normalization | pre-existing rows | 2,877.6 | 125.5 | 22.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,200.0 | 700.0 | 23.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,000.0 | 600.0 | 23.33× faster |
| nansum | 3 elements, finite/NaN | 3,996.7 | 170.7 | 23.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,450.0 | 700.0 | 23.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,450.0 | 700.0 | 23.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,500.0 | 700.0 | 23.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,200.0 | 600.0 | 23.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,250.0 | 600.0 | 23.75× faster |
| coplanar: integer points | 576 elements | 34,445.7 | 1,436.8 | 23.97× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,162.0 | 213.7 | 24.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,950.0 | 700.0 | 24.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,700.0 | 600.0 | 24.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,850.0 | 600.0 | 24.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,400.0 | 700.0 | 24.86× faster |
| Array protocol: contains | 3 int64 elements | 1,656.0 | 65.4 | 25.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,300.0 | 600.0 | 25.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,500.0 | 600.0 | 25.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,650.0 | 600.0 | 26.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,850.0 | 600.0 | 26.42× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,490.0 | 570.0 | 27.18× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 54,680.0 | 2,000.0 | 27.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,500.0 | 600.0 | 27.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,100.0 | 600.0 | 28.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,287.3 | 138.0 | 31.07× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 186,220.0 | 5,780.0 | 32.22× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 16,503.0 | 503.0 | 32.81× faster |
| Arguments: allclose atol | 8 × 3, float64 | 16,313.0 | 492.5 | 33.12× faster |
| unique | 3 elements | 7,300.0 | 215.6 | 33.85× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 18,275.5 | 502.5 | 36.37× faster |
| allclose | 3 elements | 16,451.3 | 435.0 | 37.82× faster |
| var | 3 elements | 10,046.2 | 265.3 | 37.87× faster |
| std | 3 elements | 10,821.7 | 268.8 | 40.27× faster |
| unique: axis=0, return index | 8 × 2 | 31,365.0 | 760.0 | 41.27× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 14,678.7 | 346.5 | 42.36× faster |
| Arguments: isclose atol | 8 × 3, float64 | 14,533.5 | 339.0 | 42.87× faster |
| unique: axis=0, return counts | 8 × 2 | 37,870.0 | 830.0 | 45.63× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 16,337.7 | 354.5 | 46.09× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,110.3 | 864.2 | 47.57× faster |
| isclose | 3 elements | 14,475.5 | 299.5 | 48.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,195.0 | 950.0 | 50.73× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 121,401.8 | 2,305.0 | 52.67× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 162,780.0 | 2,540.0 | 64.09× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 33,211.5 | 235.5 | 141.03× faster |
| 3D vector cross product | pre-existing rows | 18,620.0 | 129.9 | 143.31× faster |
| cross | 3 elements | 18,217.0 | 123.2 | 147.87× faster |
| Array protocol: repr | 3 int64 elements | 21,156.0 | 99.4 | 212.76× faster |
| coplanar | 4 points | 23,536.5 | 98.8 | 238.34× faster |
| coplanar | 1,024 points | 1,465,974.5 | 2,356.3 | 622.16× faster |
| get vector math | Python setting | — | 58.5 | — |
| set vector math | Python setting | — | 45.2 | — |
| vector math | Python setting | — | 1,150.4 | — |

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

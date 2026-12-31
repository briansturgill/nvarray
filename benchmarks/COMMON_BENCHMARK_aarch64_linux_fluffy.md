# nvarray common-path full benchmark (aarch64, linux)

**Run started** 2026-12-30 18:00 MST on **fred**

Transcendental math: **scalar default**

**9875 benchmark measurements** · **4936 NumPy comparisons**

nvarray faster than NumPy: **4626/4936**
Output reuse at or above 2.0× NumPy: **829/1372**
Median nvarray vs NumPy: **2.53× faster** · Average nvarray vs NumPy: **3.62× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 9,960.7 | 28,665.7 | 2.88× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,062.5 | 35,140.5 | 2.69× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 17,940.2 | 45,596.5 | 2.54× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,260.0 | 28,600.0 | 2.16× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 17,066.7 | 35,966.7 | 2.11× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 17,200.0 | 34,766.7 | 2.02× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 9,000.0 | 17,966.7 | 2.00× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,500.0 | 24,840.0 | 1.99× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 9,000.0 | 17,766.7 | 1.97× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 4,783.3 | 9,200.0 | 1.92× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,060.0 | 27,000.0 | 1.92× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 205.2 | 382.8 | 1.86× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 4,866.7 | 8,966.7 | 1.84× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 17,858.2 | 32,765.5 | 1.83× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 240.0 | 440.0 | 1.83× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 4,483.8 | 8,197.6 | 1.83× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 2,809.1 | 5,054.5 | 1.80× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 4,528.0 | 8,145.6 | 1.80× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,600.0 | 26,200.0 | 1.79× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,960.0 | 24,480.0 | 1.75× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,960.0 | 20,960.0 | 1.75× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 25,900.0 | 1.75× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,240.5 | 2,128.7 | 1.72× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 2,827.3 | 4,809.1 | 1.70× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,020.0 | 20,180.0 | 1.68× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 1,681.0 | 2,819.0 | 1.68× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,060.0 | 25,160.0 | 1.67× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 122,866.7 | 203,433.3 | 1.66× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,520.0 | 23,760.0 | 1.64× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 4,441.9 | 7,267.1 | 1.64× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 122,766.7 | 200,200.0 | 1.63× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,100.0 | 19,520.0 | 1.61× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 62,366.7 | 100,600.0 | 1.61× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 3,822.0 | 6,138.0 | 1.61× slower |
| interp **NumPy wins** | 1,024 elements | 2,850.3 | 4,569.3 | 1.60× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 1,575.0 | 2,516.7 | 1.60× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 63,633.3 | 101,566.7 | 1.60× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 4,596.2 | 7,316.7 | 1.59× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,540.2 | 19,460.0 | 1.55× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 31,500.0 | 48,233.3 | 1.53× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 31,433.3 | 48,000.0 | 1.53× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 1,541.7 | 2,329.2 | 1.51× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 17,200.0 | 25,933.3 | 1.51× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 7,175.0 | 10,812.5 | 1.51× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 7,175.0 | 10,812.5 | 1.51× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,200.0 | 18,380.0 | 1.51× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,840.0 | 19,280.0 | 1.50× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 1,657.1 | 2,471.4 | 1.49× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 9,500.0 | 14,166.7 | 1.49× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 17,133.3 | 25,333.3 | 1.48× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,880.0 | 17,500.0 | 1.47× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 62,666.7 | 92,033.3 | 1.47× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 61,800.0 | 90,733.3 | 1.47× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 4,175.8 | 6,113.8 | 1.46× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 7,175.0 | 10,500.0 | 1.46× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 16,466.7 | 24,033.3 | 1.46× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 16,400.0 | 23,933.3 | 1.46× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 7,187.5 | 10,487.5 | 1.46× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,880.0 | 18,680.0 | 1.45× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 9,500.0 | 13,733.3 | 1.45× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 31,333.3 | 45,233.3 | 1.44× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 8,633.3 | 12,433.3 | 1.44× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 7,187.5 | 10,350.0 | 1.44× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 7,187.5 | 10,287.5 | 1.43× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 127,066.3 | 181,166.7 | 1.43× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 31,400.0 | 44,700.0 | 1.42× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,500.0 | 17,740.0 | 1.42× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 8,533.3 | 12,100.0 | 1.42× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,600.0 | 17,840.0 | 1.42× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 7,175.0 | 10,125.0 | 1.41× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 7,187.5 | 10,112.5 | 1.41× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 17,066.7 | 24,000.0 | 1.41× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,900.0 | 18,140.0 | 1.41× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 8,633.3 | 12,100.0 | 1.40× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 17,033.3 | 23,833.3 | 1.40× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 8,733.3 | 12,133.3 | 1.39× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 39,080.0 | 54,200.0 | 1.39× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,860.0 | 17,760.0 | 1.38× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 128,600.0 | 177,566.7 | 1.38× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 11,840.0 | 16,340.0 | 1.38× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,060.0 | 16,500.0 | 1.37× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 9,466.7 | 12,933.3 | 1.37× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,800.0 | 17,420.0 | 1.36× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 9,500.0 | 12,900.0 | 1.36× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,020.0 | 16,300.0 | 1.36× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,550.0 | 6,150.0 | 1.35× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 4,600.0 | 6,216.7 | 1.35× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,880.0 | 20,100.0 | 1.35× slower |
| argmin: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 8,500.0 | 11,433.3 | 1.35× slower |
| argmax: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 8,500.0 | 11,433.3 | 1.35× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,640.0 | 17,000.0 | 1.34× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,187.0 | 5,626.5 | 1.34× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 1,930.8 | 2,586.5 | 1.34× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 4,616.7 | 6,150.0 | 1.33× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,900.0 | 17,180.0 | 1.33× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 1,800.0 | 2,390.0 | 1.33× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 4,683.3 | 6,200.0 | 1.32× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 3,637.5 | 4,800.0 | 1.32× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,600.0 | 17,900.0 | 1.32× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,300.0 | 16,160.0 | 1.31× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 4,288.8 | 5,633.2 | 1.31× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,030.5 | 1,350.4 | 1.31× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 4,700.0 | 1.31× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 346.0 | 451.0 | 1.30× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 4,300.0 | 1.30× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 33,960.0 | 44,200.0 | 1.30× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 3,612.5 | 4,700.0 | 1.30× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,880.0 | 17,900.0 | 1.29× slower |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,157.8 | 2,782.4 | 1.29× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 4,800.0 | 6,183.3 | 1.29× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,720.0 | 18,940.0 | 1.29× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,048.2 | 1,347.3 | 1.29× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 2,558.3 | 3,266.7 | 1.28× slower |
| argmin: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 4,600.0 | 5,866.7 | 1.28× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,010.0 | 2,545.0 | 1.27× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 351.0 | 443.0 | 1.26× slower |
| argmax: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 4,583.3 | 5,783.3 | 1.26× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,220.0 | 19,140.0 | 1.26× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,044.7 | 6,320.2 | 1.25× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,880.0 | 18,620.0 | 1.25× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 36,840.0 | 45,880.0 | 1.25× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,600.0 | 5,700.0 | 1.24× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 358.0 | 443.0 | 1.24× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,320.0 | 44,860.0 | 1.24× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,076.2 | 6,264.8 | 1.23× slower |
| argmin: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 3,612.5 | 4,450.0 | 1.23× slower |
| argmax: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 2,575.0 | 3,166.7 | 1.23× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,780.0 | 19,380.0 | 1.23× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 512 × 4 | 1,022.9 | 1,256.2 | 1.23× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 13,420.0 | 16,460.0 | 1.23× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,100.0 | 18,480.0 | 1.22× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,000.0 | 18,340.0 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 3,050.0 | 1.22× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 33,480.0 | 40,760.0 | 1.22× slower |
| argmax: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 3,612.5 | 4,375.0 | 1.21× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 33,960.0 | 41,080.0 | 1.21× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 2,736.4 | 3,309.1 | 1.21× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 22,000.0 | 26,540.0 | 1.21× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 367.5 | 441.5 | 1.20× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 36,480.0 | 43,780.0 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 3,000.0 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 3,000.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 3,000.0 | 1.20× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 20,640.0 | 24,660.0 | 1.19× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 31,260.0 | 37,320.0 | 1.19× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 349.0 | 414.0 | 1.19× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 13,012.5 | 15,357.2 | 1.18× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 2,818.2 | 3,300.0 | 1.17× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,640.0 | 15,960.0 | 1.17× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,520.0 | 16,980.0 | 1.17× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 13,118.7 | 15,335.2 | 1.17× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 363.0 | 418.0 | 1.15× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 33.9 | 38.9 | 1.15× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,300.0 | 20,966.7 | 1.15× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 18,333.3 | 21,000.0 | 1.15× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 18,333.3 | 21,000.0 | 1.15× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,600.0 | 16,700.0 | 1.14× slower |
| argmin: axis=0, width 2, float64, columns, periodic **NumPy wins** | 4,097 × 2 | 2,566.7 | 2,933.3 | 1.14× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 358.5 | 409.5 | 1.14× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 10,228.0 | 11,679.7 | 1.14× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 33.6 | 38.3 | 1.14× slower |
| argmax: axis=0, width 2, float64, columns, periodic **NumPy wins** | 4,097 × 2 | 2,566.7 | 2,925.0 | 1.14× slower |
| fmin **NumPy wins** | 1,024 elements | 394.5 | 449.2 | 1.14× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 31,680.0 | 36,040.0 | 1.14× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,657.6 | 1,884.5 | 1.14× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,560.0 | 17,680.0 | 1.14× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,276.2 | 15,072.7 | 1.14× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 13,283.3 | 15,063.0 | 1.13× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,740.0 | 15,560.0 | 1.13× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 377.0 | 426.0 | 1.13× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,940.0 | 16,840.0 | 1.13× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 18,366.7 | 20,700.0 | 1.13× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 512 × 3 | 893.8 | 1,006.2 | 1.13× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,678.5 | 1,887.5 | 1.12× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,800.0 | 11,000.0 | 1.12× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 18,433.3 | 20,666.7 | 1.12× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 10,344.5 | 11,595.0 | 1.12× slower |
| linalg.det **NumPy wins** | 32 × 32 | 5,298.4 | 5,931.0 | 1.12× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,440.0 | 13,920.0 | 1.12× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 382.5 | 428.0 | 1.12× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,780.0 | 17,620.0 | 1.12× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 512 × 9 | 1,633.3 | 1,819.0 | 1.11× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 3,000.0 | 1.11× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 3,000.0 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 3,000.0 | 1.11× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 362.5 | 400.0 | 1.10× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 5,504.9 | 6,068.0 | 1.10× slower |
| determinant **NumPy wins** | 32 × 32 | 5,325.1 | 5,869.8 | 1.10× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,256.8 | 1,378.8 | 1.10× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,262.6 | 1,382.3 | 1.09× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 31,640.0 | 34,520.0 | 1.09× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 364.5 | 397.5 | 1.09× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,860.0 | 17,240.0 | 1.09× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 365.5 | 397.0 | 1.09× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 512 × 9 | 1,681.0 | 1,823.8 | 1.08× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,900.0 | 12,900.0 | 1.08× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,740.0 | 17,060.0 | 1.08× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,265.6 | 1,366.1 | 1.08× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 2,316.7 | 2,500.0 | 1.08× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,660.0 | 15,780.0 | 1.08× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 26,966.7 | 28,933.3 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,100.0 | 10,800.0 | 1.07× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 126,120.0 | 134,200.0 | 1.06× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,540.0 | 13,320.0 | 1.06× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 391,700.0 | 415,999.8 | 1.06× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 21,760.0 | 23,080.0 | 1.06× slower |
| argmax: axis=0, width 8, float64, columns, periodic **NumPy wins** | 512 × 8 | 1,516.7 | 1,608.3 | 1.06× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 12,340.0 | 13,020.0 | 1.06× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 3,000.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,400.0 | 15,150.0 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 390.0 | 410.0 | 1.05× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,963.0 | 6,268.5 | 1.05× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 18,880.0 | 19,840.0 | 1.05× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 27,000.0 | 28,366.7 | 1.05× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 6,666.0 | 6,994.0 | 1.05× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,934.0 | 7,274.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 46.0 | 48.3 | 1.05× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,900.0 | 38,700.0 | 1.05× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 21,780.0 | 22,840.0 | 1.05× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 7,814.0 | 8,194.0 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,300.0 | 10,800.0 | 1.05× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,940.0 | 15,660.0 | 1.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,900.0 | 13,500.0 | 1.05× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,170.0 | 1,222.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 46.0 | 48.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 46.0 | 48.0 | 1.04× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,670.0 | 6,948.0 | 1.04× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 20,260.0 | 21,100.0 | 1.04× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 21,720.0 | 22,620.0 | 1.04× slower |
| tan **NumPy wins** | 1,024 elements | 3,753.8 | 3,909.2 | 1.04× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 6,718.0 | 6,992.0 | 1.04× slower |
| argmin: axis=0, width 8, float64, columns, periodic **NumPy wins** | 512 × 8 | 1,541.7 | 1,604.2 | 1.04× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,150.0 | 1,196.0 | 1.04× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 22,460.0 | 23,340.0 | 1.04× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 397,920.0 | 413,179.8 | 1.04× slower |
| divide: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, float64 | 69,400.0 | 72,044.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 46.2 | 48.0 | 1.04× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,724.0 | 6,978.0 | 1.04× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 1,545.0 | 1,600.0 | 1.04× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,220.0 | 21,940.0 | 1.03× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 14,940.0 | 15,440.0 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,480.0 | 17,000.0 | 1.03× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,377.3 | 5,544.2 | 1.03× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,168.0 | 1,204.0 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,980.0 | 22,640.0 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 20,880.0 | 21,480.0 | 1.03× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 6,632.0 | 6,822.0 | 1.03× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 7,758.0 | 7,980.0 | 1.03× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,058.2 | 6,226.8 | 1.03× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,164.0 | 1,196.0 | 1.03× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,760.0 | 17,220.0 | 1.03× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,878.0 | 7,066.0 | 1.03× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,100.0 | 19,620.0 | 1.03× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 376.5 | 386.5 | 1.03× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,300.0 | 20,820.0 | 1.03× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 1,452.3 | 1,489.2 | 1.03× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 7,980.0 | 8,166.0 | 1.02× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 8,310.0 | 8,500.0 | 1.02× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 512 × 4 | 1,010.4 | 1,033.3 | 1.02× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 1,463.1 | 1,495.4 | 1.02× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 131,900.0 | 134,780.0 | 1.02× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,913.7 | 5,018.4 | 1.02× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 376.0 | 384.0 | 1.02× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 6,702.0 | 6,844.0 | 1.02× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 8,128.0 | 8,297.0 | 1.02× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,340.0 | 19,740.0 | 1.02× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 8,072.0 | 8,238.0 | 1.02× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 712.5 | 727.1 | 1.02× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 27,066.7 | 27,600.0 | 1.02× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 4,900.5 | 4,994.0 | 1.02× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,780.0 | 14,040.0 | 1.02× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 349.5 | 356.0 | 1.02× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 12,940.0 | 13,180.0 | 1.02× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 3,108.3 | 3,162.5 | 1.02× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 8,696.0 | 8,846.0 | 1.02× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 27,000.0 | 27,433.3 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 29.2 | 29.6 | 1.02× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 65,404.0 | 66,384.0 | 1.01× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 29,866.7 | 30,300.0 | 1.01× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,027.5 | 5,094.7 | 1.01× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 19,060.0 | 19,300.0 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 66,960.0 | 67,718.0 | 1.01× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,280.0 | 20,500.0 | 1.01× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 9,866.7 | 9,966.7 | 1.01× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 10,283.3 | 10,383.3 | 1.01× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,020.7 | 5,069.2 | 1.01× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,796.0 | 6,860.0 | 1.01× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,820.0 | 6,880.0 | 1.01× slower |
| divide: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, float64 | 65,850.0 | 66,422.0 | 1.01× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 16,460.0 | 16,600.0 | 1.01× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 6,882.0 | 6,940.0 | 1.01× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 714.5 | 720.5 | 1.01× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 7,748.0 | 7,810.0 | 1.01× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,080.0 | 19,200.0 | 1.01× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 18,920.0 | 19,000.0 | 1.00× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 8,288.0 | 8,312.0 | 1.00× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,100.0 | 14,140.0 | 1.00× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,027.5 | 5,040.4 | 1.00× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 1,446.2 | 1,449.2 | 1.00× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 53,490.0 | 53,594.0 | 1.00× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 53,934.0 | 54,010.0 | 1.00× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,400.0 | 14,420.0 | 1.00× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 402.0 | 402.5 | 1.00× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 53,788.0 | 53,846.0 | 1.00× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 1,469.2 | 1,470.8 | 1.00× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 55,418.0 | 55,474.0 | 1.00× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 8,280.0 | 8,288.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 33.9 | 33.9 | 1.00× slower |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| in-place power | 1,024 elements | 1,100.0 | 1,100.0 | same speed |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | 1.00× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 8,148.0 | 8,144.0 | 1.00× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 8,006.0 | 7,988.0 | 1.00× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,460.0 | 16,400.0 | 1.00× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 369.5 | 368.0 | 1.00× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 56,172.0 | 55,846.0 | 1.01× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 23,760.0 | 23,620.0 | 1.01× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 6,772.0 | 6,732.0 | 1.01× faster |
| take | 1,024 elements | 1,173.8 | 1,166.0 | 1.01× faster |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 52,330.0 | 51,964.0 | 1.01× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 56,006.0 | 55,580.0 | 1.01× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 7,986.0 | 7,922.0 | 1.01× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,940.0 | 21,760.0 | 1.01× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,114.4 | 5,069.7 | 1.01× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 71,150.0 | 70,496.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,700.0 | 21,500.0 | 1.01× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 747.4 | 740.2 | 1.01× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,380.0 | 12,260.0 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 22,100.0 | 21,880.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,900.0 | 1.01× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,460.0 | 1,444.6 | 1.01× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 6,888.0 | 6,812.0 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 6,858.0 | 6,782.0 | 1.01× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 7,836.0 | 7,744.0 | 1.01× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 25,800.5 | 25,497.0 | 1.01× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 9,883.3 | 9,766.7 | 1.01× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 63,578.0 | 62,808.0 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 25,648.5 | 25,332.0 | 1.01× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 7,308.0 | 7,216.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,800.0 | 1.01× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 6,780.0 | 6,686.0 | 1.01× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 8,124.0 | 8,002.0 | 1.02× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,960.0 | 15,720.0 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 390.0 | 384.0 | 1.02× faster |
| Array method: max | 1,024 elements | 385.1 | 379.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,832.0 | 10,650.5 | 1.02× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 1,460.0 | 1,435.4 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 17,300.0 | 1.02× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 68,550.0 | 67,366.0 | 1.02× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,780.0 | 14,520.0 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,256.0 | 7,128.0 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,252.0 | 7,122.0 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,043.0 | 8,879.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,000.0 | 21,600.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 10,600.0 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 19,400.0 | 19,040.0 | 1.02× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 9,850.0 | 9,666.7 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 199,135.0 | 195,421.3 | 1.02× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 7,796.0 | 7,650.0 | 1.02× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,050.0 | 8,878.2 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,148.0 | 7,010.0 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 383.0 | 375.5 | 1.02× faster |
| Contour: read-only buffer | 36 × 2, float64 | 280.5 | 275.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 21,260.0 | 20,840.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 9,900.0 | 1.02× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 403.5 | 395.5 | 1.02× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,014.0 | 6,874.0 | 1.02× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 7,952.0 | 7,792.0 | 1.02× faster |
| log10 | 1,024 elements | 4,994.7 | 4,893.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,600.0 | 1.02× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 55,556.0 | 54,422.0 | 1.02× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 20,420.0 | 20,000.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 9,400.0 | 1.02× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,504.0 | 7,346.0 | 1.02× faster |
| Array method: min | 1,024 elements | 385.5 | 377.4 | 1.02× faster |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 54,720.0 | 53,550.0 | 1.02× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 8,012.0 | 7,838.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,080.0 | 19,640.0 | 1.02× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,560.0 | 12,280.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,800.0 | 17,400.0 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 14,120.0 | 13,800.0 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 8,691.5 | 8,490.8 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,266.0 | 7,098.0 | 1.02× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 1,460.0 | 1,426.1 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 164.5 | 160.6 | 1.02× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 54,850.0 | 53,562.0 | 1.02× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,626.2 | 7,446.4 | 1.02× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,861.5 | 9,620.0 | 1.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,304.7 | 2,248.0 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 21,960.0 | 21,420.0 | 1.03× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 65,800.0 | 64,156.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,000.0 | 7,800.0 | 1.03× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 12,000.0 | 11,700.0 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 22,360.0 | 21,800.0 | 1.03× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 20,580.0 | 20,060.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,313.8 | 5,179.2 | 1.03× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 8,366.0 | 8,154.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 21,860.0 | 21,300.0 | 1.03× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 68,830.0 | 67,062.0 | 1.03× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,592.7 | 7,397.3 | 1.03× faster |
| arctan2 | 1,024 elements | 7,310.9 | 7,122.5 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,340.0 | 13,960.0 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,165.3 | 8,920.0 | 1.03× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 56,926.0 | 55,402.0 | 1.03× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 56,040.0 | 54,538.0 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,300.0 | 15,860.0 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,337.0 | 7,138.7 | 1.03× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 8,262.0 | 8,038.0 | 1.03× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,780.0 | 13,400.0 | 1.03× faster |
| log1p | 1,024 elements | 7,331.0 | 7,128.0 | 1.03× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 7,798.0 | 7,582.0 | 1.03× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 390.0 | 379.0 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 19,120.0 | 18,580.0 | 1.03× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,192.0 | 6,988.0 | 1.03× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 7,752.0 | 7,528.0 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,900.0 | 15,440.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 10,000.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,900.0 | 1.03× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 29,433.3 | 28,566.7 | 1.03× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,520.0 | 13,120.0 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 7,572.9 | 7,348.2 | 1.03× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 8,034.0 | 7,794.0 | 1.03× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,558.7 | 7,332.6 | 1.03× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 58,094.0 | 56,354.0 | 1.03× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 22,000.0 | 21,340.0 | 1.03× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,591.7 | 7,363.8 | 1.03× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 12,150.0 | 11,783.3 | 1.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,282.0 | 2,212.5 | 1.03× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 69,350.0 | 67,226.0 | 1.03× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 8,662.0 | 8,392.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,265.5 | 7,039.0 | 1.03× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 288.5 | 279.5 | 1.03× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 29,266.7 | 28,333.3 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 10,950.0 | 10,600.0 | 1.03× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 69,744.0 | 67,482.0 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,560.0 | 16,020.0 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,665.7 | 7,413.8 | 1.03× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 8,046.0 | 7,778.0 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 68,330.0 | 65,986.0 | 1.04× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,300.0 | 15,740.0 | 1.04× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 395.0 | 381.2 | 1.04× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 7,276.0 | 7,022.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,232.2 | 5,049.5 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 68,888.0 | 66,458.0 | 1.04× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 30,033.3 | 28,966.7 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,064.8 | 4,884.5 | 1.04× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,840.0 | 12,380.0 | 1.04× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 57,348.0 | 55,280.0 | 1.04× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 10,150.0 | 9,783.3 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 8,846.0 | 8,518.0 | 1.04× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 55,586.0 | 53,516.0 | 1.04× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 401.5 | 386.5 | 1.04× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 34,633.3 | 33,333.3 | 1.04× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,163.3 | 3,043.4 | 1.04× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 8,434.0 | 8,114.0 | 1.04× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 408.0 | 392.5 | 1.04× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 56,992.0 | 54,804.0 | 1.04× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,480.0 | 12,000.0 | 1.04× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,583.1 | 7,291.4 | 1.04× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,020.0 | 980.0 | 1.04× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 10,083.3 | 9,683.3 | 1.04× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,603.7 | 7,300.7 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 9,600.0 | 1.04× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,000.0 | 13,440.0 | 1.04× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,593.0 | 7,288.9 | 1.04× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 5,249.7 | 5,039.5 | 1.04× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 68,522.0 | 65,754.0 | 1.04× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 33,633.3 | 32,266.7 | 1.04× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 6,952.0 | 6,668.0 | 1.04× faster |
| arcsinh | 1,024 elements | 5,482.5 | 5,258.5 | 1.04× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,722.0 | 7,406.0 | 1.04× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,304.5 | 7,002.5 | 1.04× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 361.5 | 346.5 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 7,560.6 | 7,246.6 | 1.04× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 29,333.3 | 28,100.0 | 1.04× faster |
| sin | 1,024 elements | 3,625.8 | 3,473.2 | 1.04× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,220.0 | 13,620.0 | 1.04× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 34,566.7 | 33,100.0 | 1.04× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 56,624.0 | 54,128.0 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,100.5 | 3,914.8 | 1.05× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,658.1 | 7,302.3 | 1.05× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,712.0 | 7,351.2 | 1.05× faster |
| arccos | 1,024 elements | 3,618.2 | 3,448.1 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 29,533.3 | 28,133.3 | 1.05× faster |
| sinh | 1,024 elements | 6,046.7 | 5,759.2 | 1.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,833.3 | 31,266.7 | 1.05× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,615.8 | 7,251.9 | 1.05× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 34,666.7 | 33,000.0 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,620.0 | 14,860.0 | 1.05× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,578.1 | 5,306.5 | 1.05× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 57,908.0 | 55,086.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,200.0 | 7,800.0 | 1.05× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 57,160.0 | 54,368.0 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,260.0 | 13,560.0 | 1.05× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 3,125.0 | 2,970.8 | 1.05× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 16,560.0 | 15,740.0 | 1.05× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 29,500.0 | 28,033.3 | 1.05× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,547.5 | 5,271.4 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 36,133.3 | 34,333.3 | 1.05× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 58,284.0 | 55,372.0 | 1.05× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 33,200.0 | 31,533.3 | 1.05× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,940.0 | 13,240.0 | 1.05× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,547.7 | 5,266.7 | 1.05× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,700.0 | 36,733.3 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,554.6 | 7,168.7 | 1.05× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,530.4 | 5,246.3 | 1.05× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,554.7 | 5,268.3 | 1.05× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 8,240.0 | 7,810.0 | 1.06× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,519.5 | 5,228.0 | 1.06× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,574.3 | 5,279.2 | 1.06× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,475.0 | 8,025.0 | 1.06× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 22,180.0 | 21,000.0 | 1.06× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,480.0 | 12,760.0 | 1.06× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,342.7 | 5,056.7 | 1.06× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,575.3 | 5,275.2 | 1.06× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,603.5 | 5,301.0 | 1.06× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 39,055.0 | 36,936.0 | 1.06× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 36,633.3 | 34,633.3 | 1.06× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 57,400.0 | 54,244.0 | 1.06× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,119.5 | 5,782.0 | 1.06× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,557.3 | 5,249.7 | 1.06× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 11,966.7 | 11,300.0 | 1.06× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 4,675.0 | 4,412.5 | 1.06× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,166.7 | 31,300.0 | 1.06× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 870.8 | 821.5 | 1.06× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,139.7 | 4,848.3 | 1.06× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 29,900.0 | 28,200.0 | 1.06× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 38,756.0 | 36,530.5 | 1.06× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 7,731.8 | 7,285.4 | 1.06× faster |
| cos | 1,024 elements | 3,873.8 | 3,649.7 | 1.06× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 12,000.0 | 11,300.0 | 1.06× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,920.0 | 11,220.0 | 1.06× faster |
| fmin.different | 1,024 elements | 404.3 | 380.5 | 1.06× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 15,880.0 | 14,940.0 | 1.06× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 16,200.0 | 15,240.0 | 1.06× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 72,270.0 | 67,984.0 | 1.06× faster |
| expm1 | 1,024 elements | 3,268.8 | 3,073.7 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,320.0 | 13,460.0 | 1.06× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 8,500.0 | 7,987.5 | 1.06× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 8,814.0 | 8,272.0 | 1.07× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,752.2 | 7,271.7 | 1.07× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 7,740.0 | 7,257.1 | 1.07× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 14,060.0 | 13,180.0 | 1.07× faster |
| arcsin | 1,024 elements | 3,495.5 | 3,274.8 | 1.07× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,442.0 | 6,970.0 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,120.0 | 13,220.0 | 1.07× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 13,660.0 | 12,780.0 | 1.07× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,600.0 | 11,780.0 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,147.5 | 5,745.0 | 1.07× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,422.1 | 5,066.1 | 1.07× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,220.0 | 13,280.0 | 1.07× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,680.0 | 14,640.0 | 1.07× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 3,681.8 | 3,436.4 | 1.07× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,015.5 | 5,610.0 | 1.07× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,660.0 | 14,600.0 | 1.07× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,109.0 | 8,481.0 | 1.07× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 30,433.3 | 28,333.3 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 1,880.0 | 1,750.0 | 1.07× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 12,320.0 | 11,460.0 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 14,220.0 | 13,220.0 | 1.08× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,780.0 | 11,860.0 | 1.08× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 14,320.0 | 13,280.0 | 1.08× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 401.5 | 372.0 | 1.08× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,604.4 | 10,729.7 | 1.08× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 4,775.0 | 4,412.5 | 1.08× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 1,478.5 | 1,366.2 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,080.0 | 12,080.0 | 1.08× faster |
| arctan | 1,024 elements | 2,868.0 | 2,648.0 | 1.08× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 221,314.7 | 204,313.0 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,669.0 | 5,231.3 | 1.08× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 7,093.3 | 6,544.7 | 1.08× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,358.3 | 4,941.7 | 1.08× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,710.9 | 5,264.7 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 15,740.0 | 14,500.0 | 1.09× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 34,500.0 | 31,766.7 | 1.09× faster |
| Array method: tolist | 3 elements | 69.6 | 64.1 | 1.09× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,830.9 | 2,604.3 | 1.09× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 34,466.7 | 31,700.0 | 1.09× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,280.0 | 13,120.0 | 1.09× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 14,280.0 | 13,120.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 43,030.3 | 39,440.3 | 1.09× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,900.0 | 11,820.0 | 1.09× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 3,727.3 | 3,409.1 | 1.09× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,708.5 | 7,956.0 | 1.09× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 34,666.7 | 31,633.3 | 1.10× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 6,118.2 | 5,581.8 | 1.10× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,668.5 | 2,434.5 | 1.10× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 14,200.0 | 12,940.0 | 1.10× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 4,775.0 | 4,350.0 | 1.10× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 4,750.0 | 4,325.0 | 1.10× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,060.0 | 12,800.0 | 1.10× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,462.5 | 7,700.0 | 1.10× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 13,440.0 | 12,220.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Contour: read-only buffer | 12 × 2, float64 | 280.5 | 254.5 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 43,241.0 | 39,199.8 | 1.10× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 10,983.3 | 9,950.0 | 1.10× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 223,868.0 | 202,694.7 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,331.0 | 5,728.0 | 1.11× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 8,475.0 | 7,662.5 | 1.11× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 211,500.7 | 190,782.5 | 1.11× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 405.5 | 365.0 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,684.0 | 2,411.5 | 1.11× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 5,350.0 | 4,800.0 | 1.11× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,580.7 | 1,417.7 | 1.11× faster |
| Arguments: take clip | 512 × 3, float64 | 1,450.0 | 1,300.0 | 1.12× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 212,500.0 | 190,361.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 56.7 | 50.7 | 1.12× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,120.0 | 11,720.0 | 1.12× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,204,779.8 | 1,074,259.8 | 1.12× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 405.0 | 361.0 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,517.0 | 7,590.0 | 1.12× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 12,366.7 | 11,000.0 | 1.12× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,572.3 | 1,397.7 | 1.12× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 1,767.2 | 1,570.3 | 1.13× faster |
| Array method: transpose | 1,024 elements | 125.5 | 111.5 | 1.13× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 934,599.8 | 830,279.8 | 1.13× faster |
| Array method: tolist | 1,024 elements | 8,475.8 | 7,529.4 | 1.13× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 368.0 | 326.5 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,567.7 | 1,390.8 | 1.13× faster |
| argsort | 64 × 64, bool, strided axis 0 | 25,639.5 | 22,726.2 | 1.13× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 399.5 | 354.0 | 1.13× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 221,589.7 | 196,206.0 | 1.13× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 410.0 | 363.0 | 1.13× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,577.5 | 1,395.3 | 1.13× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,875.5 | 9,566.3 | 1.14× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 12,400.0 | 10,900.0 | 1.14× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 385,788.7 | 339,119.0 | 1.14× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 223,391.2 | 196,267.8 | 1.14× faster |
| Contour: minimum identical | 2,048 elements | 457.7 | 402.1 | 1.14× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 13,340.0 | 11,700.0 | 1.14× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,597.0 | 1,400.5 | 1.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 2,925.0 | 2,560.2 | 1.14× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 5,800.0 | 5,072.7 | 1.14× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,454.5 | 4,763.6 | 1.15× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,596.7 | 1,392.8 | 1.15× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 37,600.0 | 32,766.7 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,568.0 | 1,366.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 62.0 | 54.0 | 1.15× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 3,945.5 | 3,436.4 | 1.15× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 5,481.7 | 4,772.7 | 1.15× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,373.0 | 2,065.5 | 1.15× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 80,366.7 | 69,933.3 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 2,918.8 | 2,534.0 | 1.15× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 408.5 | 354.5 | 1.15× faster |
| Array method: reshape | 1,024 elements | 111.8 | 97.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,031.3 | 894.2 | 1.15× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 15,924.2 | 13,806.5 | 1.15× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 11,133.3 | 9,650.0 | 1.15× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 404.5 | 350.5 | 1.15× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 12,009.0 | 10,390.5 | 1.16× faster |
| pow | 1,024 elements | 6,361.5 | 5,502.4 | 1.16× faster |
| Contour: minimum identical | 16,384 elements | 3,325.0 | 2,875.0 | 1.16× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 350.0 | 302.5 | 1.16× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 38,033.3 | 32,866.7 | 1.16× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 215,281.2 | 185,856.5 | 1.16× faster |
| power | 1,024 elements | 6,363.6 | 5,492.6 | 1.16× faster |
| Contour: minimum identical | 10,000 elements | 2,080.0 | 1,795.0 | 1.16× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 392,873.2 | 337,483.5 | 1.16× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 280.0 | 240.0 | 1.17× faster |
| in-place power | 3 elements | 700.0 | 600.0 | 1.17× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,155,039.8 | 989,879.8 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 141.3 | 121.0 | 1.17× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 2,661.0 | 2,277.0 | 1.17× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 386,273.2 | 330,422.2 | 1.17× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 386,550.7 | 330,544.7 | 1.17× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 753.6 | 644.3 | 1.17× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,192,479.8 | 1,019,019.8 | 1.17× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,266.5 | 1,081.2 | 1.17× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,004.2 | 856.2 | 1.17× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 10,919.5 | 9,300.0 | 1.17× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 390.5 | 332.5 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 65.5 | 55.8 | 1.17× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,682.3 | 3,133.8 | 1.18× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 12,082.5 | 10,277.5 | 1.18× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,187.0 | 11,216.5 | 1.18× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,350.0 | 4,550.0 | 1.18× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,975.0 | 5,080.0 | 1.18× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 5,581.8 | 4,745.5 | 1.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 414,897.7 | 352,682.5 | 1.18× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 82,400.0 | 70,000.0 | 1.18× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 5,358.3 | 4,550.0 | 1.18× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,983.0 | 1,683.0 | 1.18× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,775.0 | 1,506.3 | 1.18× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 38,700.0 | 32,833.3 | 1.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 7,787.5 | 6,600.0 | 1.18× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 357.0 | 302.5 | 1.18× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 347.0 | 293.5 | 1.18× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 94,566.7 | 79,933.3 | 1.18× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 266.0 | 224.7 | 1.18× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,885.3 | 2,433.5 | 1.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,137.5 | 6,862.5 | 1.19× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 50,100.0 | 42,240.0 | 1.19× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,985.3 | 4,201.7 | 1.19× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 8,212.5 | 6,912.5 | 1.19× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 33,200.0 | 27,933.3 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 7,800.0 | 6,562.5 | 1.19× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 15,600.0 | 13,120.0 | 1.19× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 360.0 | 302.5 | 1.19× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 7,812.5 | 6,562.5 | 1.19× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 217,584.7 | 182,741.0 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 8,162.5 | 6,850.0 | 1.19× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 33,333.3 | 27,966.7 | 1.19× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,650.0 | 3,900.0 | 1.19× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 7,125.0 | 5,975.0 | 1.19× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,108.0 | 7,636.5 | 1.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 7,812.5 | 6,550.0 | 1.19× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,900.0 | 32,600.0 | 1.19× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 39,300.0 | 32,933.3 | 1.19× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,576.0 | 1,320.0 | 1.19× faster |
| bincount | 1,024 elements | 1,070.0 | 895.8 | 1.19× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 7,137.5 | 5,975.0 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 96.3 | 80.5 | 1.20× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 3,709.1 | 3,100.0 | 1.20× faster |
| Arguments: bincount minlength | 512 elements | 700.0 | 585.0 | 1.20× faster |
| Contour: read-only buffer | 100 × 2, float64 | 316.5 | 264.5 | 1.20× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 685.3 | 571.8 | 1.20× faster |
| Contour: bound column add | 1,000 × 2, float64 | 419.5 | 350.0 | 1.20× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 674.0 | 562.2 | 1.20× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 8,287.5 | 6,912.5 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 159.6 | 133.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,562.0 | 2,134.5 | 1.20× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 400.0 | 333.0 | 1.20× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 339.8 | 282.8 | 1.20× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,029.2 | 856.3 | 1.20× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 937,759.8 | 780,199.8 | 1.20× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 421,931.7 | 351,035.2 | 1.20× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 48,860.0 | 40,640.0 | 1.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 688,140.0 | 572,340.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 93.5 | 77.8 | 1.20× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 7,937.5 | 6,600.0 | 1.20× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 7,937.5 | 6,600.0 | 1.20× faster |
| Arguments: bincount weights | 512 elements | 770.0 | 640.0 | 1.20× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 416.0 | 345.5 | 1.20× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 7,950.0 | 6,600.0 | 1.20× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,046.0 | 7,505.5 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,680.0 | 3,051.0 | 1.21× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 3,827.3 | 3,172.7 | 1.21× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 7,150.0 | 5,925.0 | 1.21× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,445.5 | 4,509.1 | 1.21× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 47,933.3 | 39,633.3 | 1.21× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,966.7 | 72,666.7 | 1.21× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 7,112.5 | 5,875.0 | 1.21× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 38,866.7 | 32,100.0 | 1.21× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 356.0 | 294.0 | 1.21× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 1,624.8 | 1,341.8 | 1.21× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 367.0 | 303.0 | 1.21× faster |
| argmax | 1,024 elements | 746.8 | 616.5 | 1.21× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,418.2 | 4,472.7 | 1.21× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,863.6 | 4,836.4 | 1.21× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,614.0 | 1,330.0 | 1.21× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 50,820.0 | 41,820.0 | 1.22× faster |
| Contour: isfinite all | 4,096 elements | 879.2 | 722.9 | 1.22× faster |
| fmax | 1,024 elements | 396.3 | 325.7 | 1.22× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,125.0 | 5,850.0 | 1.22× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,620.0 | 1,330.0 | 1.22× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 368.5 | 302.5 | 1.22× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 5,854.5 | 4,800.0 | 1.22× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,100.0 | 9,920.0 | 1.22× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,066.7 | 3,333.3 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,400.0 | 3,600.0 | 1.22× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 5,892.5 | 4,819.2 | 1.22× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,624.0 | 1,328.0 | 1.22× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 10,289.1 | 8,410.5 | 1.22× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 350.0 | 286.0 | 1.22× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 404.0 | 330.0 | 1.22× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 309.8 | 253.0 | 1.22× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,284.0 | 1,048.0 | 1.23× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,966.7 | 4,050.0 | 1.23× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 371.0 | 302.5 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,500.0 | 1.23× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 5,436.4 | 4,427.3 | 1.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 419,765.2 | 341,820.7 | 1.23× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,387.5 | 2,758.3 | 1.23× faster |
| ravel multi index | 3 elements | 566.5 | 461.2 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,540.2 | 2,882.5 | 1.23× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,046.5 | 1,665.5 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,100.0 | 6,590.9 | 1.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 3,687.2 | 2,997.8 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,350.0 | 7,600.0 | 1.23× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 5,481.8 | 4,454.5 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,377.3 | 1,119.0 | 1.23× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,792.7 | 3,892.2 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,117.7 | 4,968.0 | 1.23× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 7,300.0 | 5,925.0 | 1.23× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,895.8 | 2,350.0 | 1.23× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 7,225.0 | 5,862.5 | 1.23× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 632.3 | 512.5 | 1.23× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 408.0 | 330.5 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,245.3 | 5,057.5 | 1.23× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,161.5 | 4,988.5 | 1.24× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 424,309.0 | 343,495.7 | 1.24× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,737.5 | 1,404.2 | 1.24× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 8,000.0 | 1.24× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 51,760.0 | 41,820.0 | 1.24× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,214.3 | 2,595.2 | 1.24× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 3,247.6 | 2,614.3 | 1.24× faster |
| log2 | 1,024 elements | 3,479.5 | 2,800.0 | 1.24× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 368.5 | 296.5 | 1.24× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 4,941.7 | 3,975.0 | 1.24× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 934,180.0 | 749,379.8 | 1.25× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 24,790.0 | 19,866.5 | 1.25× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 5,945.5 | 4,763.6 | 1.25× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,226.0 | 982.0 | 1.25× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 927,499.8 | 742,800.0 | 1.25× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 7,325.0 | 5,862.5 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 700.0 | 560.0 | 1.25× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 4,950.0 | 3,958.3 | 1.25× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 48,900.0 | 39,100.0 | 1.25× faster |
| log | 1,024 elements | 3,276.8 | 2,617.5 | 1.25× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,010.0 | 15,175.0 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,347.6 | 2,671.4 | 1.25× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,936.4 | 4,736.4 | 1.25× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 353.5 | 282.0 | 1.25× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 8,212.5 | 6,550.0 | 1.25× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,227.3 | 4,963.6 | 1.25× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 1,579.7 | 1,257.8 | 1.26× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 366.3 | 291.5 | 1.26× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 406.0 | 323.0 | 1.26× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 12,800.0 | 10,180.0 | 1.26× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 349.8 | 278.0 | 1.26× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,228.0 | 976.0 | 1.26× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 89,966.7 | 71,500.0 | 1.26× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,705.5 | 6,123.5 | 1.26× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 3,718.0 | 2,952.3 | 1.26× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 6,314.5 | 5,013.5 | 1.26× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 339.5 | 269.3 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,236.4 | 4,945.5 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,100.0 | 8,000.0 | 1.26× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 377.5 | 299.0 | 1.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,945.5 | 4,709.1 | 1.26× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,207,119.8 | 955,679.8 | 1.26× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 209,378.5 | 165,748.7 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 6,018.2 | 4,763.6 | 1.26× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,963.6 | 4,718.2 | 1.26× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 258,480.0 | 204,440.0 | 1.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 13,333.3 | 10,533.3 | 1.27× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 89,533.3 | 70,666.7 | 1.27× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,758.3 | 1,387.5 | 1.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 5,990.9 | 4,727.3 | 1.27× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 341.3 | 269.3 | 1.27× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,180.0 | 11,960.0 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 6,209.0 | 4,889.7 | 1.27× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 6,054.5 | 4,763.6 | 1.27× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,167.0 | 5,636.0 | 1.27× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 344.5 | 270.8 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 343.3 | 269.5 | 1.27× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 5,627.3 | 4,418.2 | 1.27× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,500.0 | 4,318.2 | 1.27× faster |
| count nonzero | 16,384 values, packed bool | 757.0 | 594.3 | 1.27× faster |
| integer mod | 1,024 elements, int64 | 1,402.9 | 1,100.8 | 1.27× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 342.0 | 268.2 | 1.27× faster |
| squared length | 16,384 values, packed bool | 761.0 | 596.5 | 1.28× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,509.1 | 4,318.2 | 1.28× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,166.7 | 2,481.0 | 1.28× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,205.2 | 943.3 | 1.28× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 6,314.3 | 4,940.3 | 1.28× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,664.0 | 5,212.5 | 1.28× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 6,261.7 | 4,892.8 | 1.28× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 10,505.9 | 8,207.8 | 1.28× faster |
| isclose | 128 × 128, strided int64, broadcast column | 40,591.8 | 31,709.7 | 1.28× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 323.3 | 252.5 | 1.28× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,205.2 | 941.2 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 73.0 | 57.0 | 1.28× faster |
| integer remainder | 1,024 elements, int64 | 1,409.9 | 1,100.8 | 1.28× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 5,727.3 | 4,463.6 | 1.28× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 5,663.6 | 4,409.1 | 1.28× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 6,400.0 | 4,981.8 | 1.28× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 11,729.8 | 9,129.5 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,400.0 | 1.29× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 700.0 | 1.29× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 6,436.4 | 5,000.0 | 1.29× faster |
| Array method: transpose | 3 elements | 134.3 | 104.3 | 1.29× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,919.9 | 2,267.2 | 1.29× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,492.3 | 1,158.5 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 43,482.7 | 33,752.0 | 1.29× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,552.5 | 2,756.3 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,166.0 | 904.6 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 9,805.2 | 7,606.2 | 1.29× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,763.6 | 4,463.6 | 1.29× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 5,781.8 | 4,472.7 | 1.29× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,595.8 | 2,779.2 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 6,436.4 | 4,972.7 | 1.29× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,282.0 | 990.0 | 1.29× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,540.0 | 10,440.0 | 1.30× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 880.0 | 678.5 | 1.30× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 51,466.7 | 39,666.7 | 1.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,429.2 | 1,099.6 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 4,875.0 | 3,750.0 | 1.30× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 4,983.3 | 3,833.3 | 1.30× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 1,000.0 | 1.30× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,360.0 | 1,046.0 | 1.30× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 872.3 | 670.8 | 1.30× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,300.0 | 39,433.0 | 1.30× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 820.8 | 630.7 | 1.30× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,204.8 | 2,461.9 | 1.30× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 5,536.4 | 4,245.5 | 1.30× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 54,900.0 | 42,066.7 | 1.31× faster |
| Arguments: empty dtype | 8 × 3, int64 | 139.0 | 106.5 | 1.31× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 358.0 | 274.0 | 1.31× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 3,219.0 | 2,461.9 | 1.31× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,599.5 | 5,046.0 | 1.31× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 12,967.5 | 9,871.5 | 1.31× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 3,087.5 | 2,350.0 | 1.31× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 40,666.7 | 30,933.3 | 1.31× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 4,100.0 | 1.32× faster |
| Contour: column slice add | 1,000 × 2, float64 | 594.0 | 451.0 | 1.32× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,436.4 | 4,127.3 | 1.32× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,912.5 | 2,208.3 | 1.32× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 13,560.0 | 10,280.0 | 1.32× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 401.5 | 304.0 | 1.32× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 700.0 | 530.0 | 1.32× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 50,200.0 | 38,000.0 | 1.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,063.2 | 804.7 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,512.9 | 1,143.7 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,233.3 | 38,700.0 | 1.32× faster |
| float64 | scalar 3 | 68.3 | 51.5 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,514.1 | 1,141.8 | 1.33× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 4,941.7 | 3,725.0 | 1.33× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 52,866.7 | 39,800.0 | 1.33× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 2,962.5 | 2,229.2 | 1.33× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,377,419.8 | 1,036,119.8 | 1.33× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 5,500.0 | 4,136.4 | 1.33× faster |
| Arguments: tobytes order | 8 × 3, float64 | 185.5 | 139.5 | 1.33× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,933.3 | 3,708.3 | 1.33× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 3,608.8 | 2,710.3 | 1.33× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 4,941.7 | 3,708.3 | 1.33× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 3,442.8 | 2,582.7 | 1.33× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 4,933.2 | 3,700.0 | 1.33× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 280.0 | 210.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| in-place true divide | 1,024 elements | 1,200.0 | 900.0 | 1.33× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 398.0 | 298.5 | 1.33× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 6,863.6 | 5,145.5 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,510.2 | 1,132.0 | 1.33× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 5,909.1 | 4,427.3 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,493.7 | 1,119.1 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,500.0 | 6,350.0 | 1.34× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 635.2 | 474.5 | 1.34× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 1,789.6 | 1,335.4 | 1.34× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 3,636.0 | 2,712.8 | 1.34× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,825.0 | 5,837.5 | 1.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,087.0 | 810.5 | 1.34× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 387,979.8 | 289,280.0 | 1.34× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,927.3 | 2,927.2 | 1.34× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 38,966.7 | 29,033.3 | 1.34× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 2,926.7 | 2,179.7 | 1.34× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 2,920.8 | 2,175.0 | 1.34× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 13,300.0 | 9,900.0 | 1.34× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,328.6 | 2,476.2 | 1.34× faster |
| Array method: ravel | 1,024 elements | 70.8 | 52.6 | 1.35× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 187,588.5 | 139,382.5 | 1.35× faster |
| Array method: ravel | 3 elements | 70.9 | 52.7 | 1.35× faster |
| float64 | scalar 1,024 | 69.0 | 51.3 | 1.35× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 970.0 | 720.0 | 1.35× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,100.0 | 17,133.3 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 625.8 | 464.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 10,352.0 | 7,672.7 | 1.35× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 8,150.0 | 6,037.5 | 1.35× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 23,100.0 | 17,100.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,421.5 | 2,531.2 | 1.35× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,169.5 | 6,042.0 | 1.35× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 391,299.8 | 289,280.0 | 1.35× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 3,338.1 | 2,466.7 | 1.35× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,927.3 | 2,900.0 | 1.35× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,743.8 | 1,287.5 | 1.35× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 7,975.0 | 5,887.5 | 1.35× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 351.0 | 259.0 | 1.36× faster |
| isfinite | 1,024 elements | 311.0 | 229.0 | 1.36× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 373.5 | 275.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,700.0 | 6,400.0 | 1.36× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 1,745.8 | 1,281.3 | 1.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,168,879.8 | 856,459.8 | 1.36× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 366.0 | 268.0 | 1.37× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,100.0 | 16,900.0 | 1.37× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,340.0 | 980.0 | 1.37× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 10,791.4 | 7,889.8 | 1.37× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,857.5 | 6,472.0 | 1.37× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,345.7 | 7,549.6 | 1.37× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 23,133.3 | 16,866.7 | 1.37× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 374.5 | 273.0 | 1.37× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,196.9 | 872.2 | 1.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,954.5 | 4,336.4 | 1.37× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 758.0 | 552.0 | 1.37× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 3,033.3 | 2,208.3 | 1.37× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 6,706.0 | 4,877.5 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.37× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,178.5 | 2,309.4 | 1.38× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,585.7 | 6,957.5 | 1.38× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,000.0 | 4,354.5 | 1.38× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 770.0 | 558.5 | 1.38× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 106,864.0 | 77,488.0 | 1.38× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 721.5 | 522.5 | 1.38× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,207.8 | 2,321.9 | 1.38× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 438.5 | 317.0 | 1.38× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,111,079.8 | 801,399.8 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,702.3 | 1,222.7 | 1.39× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,666.7 | 19,133.3 | 1.39× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 2,887.5 | 2,070.8 | 1.39× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 26,633.3 | 19,100.0 | 1.39× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,000.0 | 2,866.7 | 1.40× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,209.5 | 2,300.0 | 1.40× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,090,919.8 | 781,380.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,662.5 | 1,190.6 | 1.40× faster |
| Array method: reshape | 3 elements | 110.9 | 79.3 | 1.40× faster |
| Arguments: full dtype | 512 × 3, int64 | 790.0 | 565.0 | 1.40× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 210.0 | 150.0 | 1.40× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 3,776.2 | 2,695.2 | 1.40× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 384.0 | 273.5 | 1.40× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,463.5 | 3,173.0 | 1.41× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 383.5 | 272.5 | 1.41× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 105,474.0 | 74,938.0 | 1.41× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 424.5 | 301.5 | 1.41× faster |
| minimum | 1,024 elements | 376.7 | 267.5 | 1.41× faster |
| maximum | 1,024 elements | 378.5 | 268.6 | 1.41× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 1,977.1 | 1,402.1 | 1.41× faster |
| hypot | 1,024 elements | 3,752.4 | 2,660.6 | 1.41× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 290.0 | 205.5 | 1.41× faster |
| integer operator.multiply | 1,024 elements, int64 | 538.2 | 381.2 | 1.41× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,666.7 | 18,866.7 | 1.41× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 13,300.0 | 9,400.0 | 1.41× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 1,802.1 | 1,272.9 | 1.42× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 272,780.0 | 192,680.0 | 1.42× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 26,633.3 | 18,800.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,136.4 | 9,272.7 | 1.42× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 23,100.0 | 16,300.0 | 1.42× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,095.8 | 2,183.3 | 1.42× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 322.3 | 227.3 | 1.42× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 371.0 | 261.5 | 1.42× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 19,733.3 | 13,900.0 | 1.42× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 42,033.3 | 29,600.0 | 1.42× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,182.0 | 5,054.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,769.5 | 1,243.7 | 1.42× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 3,108.3 | 2,183.3 | 1.42× faster |
| Arguments: ravel multi index modes | 8 elements | 487.0 | 341.8 | 1.43× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 726.5 | 509.5 | 1.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 4,762.5 | 3,337.5 | 1.43× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 19,933.3 | 13,966.7 | 1.43× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 980.5 | 687.0 | 1.43× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 240,360.0 | 168,400.0 | 1.43× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 13,433.3 | 9,400.0 | 1.43× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 139.0 | 97.2 | 1.43× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 11,686.7 | 8,174.6 | 1.43× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 768.5 | 537.5 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 49,266.7 | 34,433.3 | 1.43× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 352.0 | 246.0 | 1.43× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,146.2 | 3,593.5 | 1.43× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 55,920.0 | 39,040.0 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,454.5 | 5,900.0 | 1.43× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 6,136.4 | 4,281.8 | 1.43× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 370.5 | 258.5 | 1.43× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 14,236.3 | 9,925.0 | 1.43× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 10,470.2 | 7,293.9 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 560.0 | 390.0 | 1.44× faster |
| Arguments: ones dtype | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,159.0 | 3,591.2 | 1.44× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,245.7 | 34,935.3 | 1.44× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 295.8 | 205.5 | 1.44× faster |
| sqrt | 1,024 elements | 476.8 | 331.3 | 1.44× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 50,866.7 | 35,333.3 | 1.44× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 364.5 | 253.0 | 1.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 490.0 | 340.0 | 1.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,097.5 | 4,913.5 | 1.44× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,000.0 | 2,766.7 | 1.45× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 8,499.9 | 5,875.0 | 1.45× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 3,790.5 | 2,619.0 | 1.45× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 3,583.3 | 2,475.0 | 1.45× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 357.0 | 246.5 | 1.45× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 357.0 | 246.5 | 1.45× faster |
| Array method: totuples | 1,024 × 3 float64 | 55,009.5 | 37,973.2 | 1.45× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 3,508.3 | 2,420.8 | 1.45× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 358.0 | 247.0 | 1.45× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 1,950.0 | 1,345.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 39,533.3 | 27,266.7 | 1.45× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,200.0 | 16,000.0 | 1.45× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,236.4 | 9,109.1 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,743.7 | 1,200.0 | 1.45× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 379.5 | 261.0 | 1.45× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 23,233.3 | 15,966.7 | 1.46× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,109,359.8 | 761,560.0 | 1.46× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 2,325.0 | 1,595.8 | 1.46× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 3,558.3 | 2,441.7 | 1.46× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 354.5 | 243.0 | 1.46× faster |
| exp | 1,024 elements | 2,873.0 | 1,969.0 | 1.46× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 1,835.3 | 1,257.5 | 1.46× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 378.0 | 258.5 | 1.46× faster |
| zeros | 1,024 elements | 161.8 | 110.6 | 1.46× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,914.6 | 1,308.3 | 1.46× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 9,000.0 | 6,145.5 | 1.46× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 2,308.3 | 1,575.0 | 1.47× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,066.7 | 15,733.3 | 1.47× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 23,066.7 | 15,733.3 | 1.47× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 7,166.0 | 4,883.0 | 1.47× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 60,200.0 | 41,000.0 | 1.47× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 765.0 | 521.0 | 1.47× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 371.5 | 253.0 | 1.47× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 1,897.9 | 1,291.7 | 1.47× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 3,600.0 | 2,450.0 | 1.47× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 364.5 | 248.0 | 1.47× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 364.5 | 248.0 | 1.47× faster |
| integer multiply | 1,024 elements, int64 | 519.5 | 353.2 | 1.47× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 419,266.7 | 284,933.0 | 1.47× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 3,545.8 | 2,408.3 | 1.47× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 319.8 | 217.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 950.0 | 1.47× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 6,263.6 | 4,236.4 | 1.48× faster |
| Array method: astype | 1,024 elements | 369.4 | 249.5 | 1.48× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 50,900.0 | 34,366.7 | 1.48× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 1,230.0 | 830.0 | 1.48× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 3,645.8 | 2,458.3 | 1.48× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,106,079.8 | 745,499.8 | 1.48× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,197.9 | 807.2 | 1.48× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,500.0 | 2,358.3 | 1.48× faster |
| integer negative | 1,024 elements, int64 | 317.2 | 213.6 | 1.48× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 363.0 | 244.5 | 1.48× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,500.0 | 5,045.5 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 49,433.3 | 33,233.3 | 1.49× faster |
| allclose | 128 × 128, strided float64, broadcast column | 40,472.0 | 27,208.0 | 1.49× faster |
| isinf | 1,024 elements | 314.2 | 211.3 | 1.49× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 20,000.0 | 13,433.3 | 1.49× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 2,010.0 | 1,350.0 | 1.49× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 2,320.8 | 1,558.3 | 1.49× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,666.3 | 37,366.7 | 1.49× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,660.0 | 4,470.0 | 1.49× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 19,580.0 | 13,140.0 | 1.49× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 375.0 | 251.5 | 1.49× faster |
| square | 1,024 elements | 346.5 | 232.2 | 1.49× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 366.5 | 245.5 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 16,833.3 | 11,266.7 | 1.49× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 3,642.9 | 2,438.1 | 1.49× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 776.5 | 519.5 | 1.49× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 675.3 | 451.8 | 1.49× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,600.0 | 35,833.3 | 1.50× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,633.3 | 17,800.0 | 1.50× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 26,633.3 | 17,800.0 | 1.50× faster |
| isclose | 128 × 128, strided float64, broadcast column | 39,744.7 | 26,536.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,543.0 | 1,029.7 | 1.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 3,687.5 | 2,458.3 | 1.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place mod | 3 elements | 900.0 | 600.0 | 1.50× faster |
| Arguments: empty dtype | 512 × 3, int64 | 210.0 | 140.0 | 1.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| in-place floor divide | 3 elements | 900.0 | 600.0 | 1.50× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 282.7 | 188.2 | 1.50× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,121,439.8 | 745,740.0 | 1.50× faster |
| Arguments: interp boundaries | 512 elements | 1,580.0 | 1,050.0 | 1.50× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 3,662.5 | 2,433.3 | 1.51× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 3,612.5 | 2,400.0 | 1.51× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 19,733.3 | 13,100.0 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,512.5 | 1,003.9 | 1.51× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 19,800.0 | 13,140.0 | 1.51× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 6,972.7 | 4,627.3 | 1.51× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 53,666.7 | 35,600.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 19,800.0 | 13,133.3 | 1.51× faster |
| iterable | 1,024 elements | 71.0 | 47.0 | 1.51× faster |
| floor | 1,024 elements | 327.4 | 216.7 | 1.51× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 55,166.7 | 36,500.0 | 1.51× faster |
| negative | 1,024 elements | 327.6 | 216.7 | 1.51× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,208.3 | 2,120.8 | 1.51× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 2,383.3 | 1,575.0 | 1.51× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 395.0 | 261.0 | 1.51× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,598.8 | 1,716.4 | 1.51× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 431.0 | 284.5 | 1.51× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,409.1 | 8,845.5 | 1.52× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,250.7 | 2,803.0 | 1.52× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 5,657.1 | 3,728.6 | 1.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 660.0 | 435.0 | 1.52× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 1,478.5 | 973.8 | 1.52× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,633.3 | 17,533.3 | 1.52× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 26,633.3 | 17,533.3 | 1.52× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 3,679.2 | 2,420.8 | 1.52× faster |
| sqrt out **Below 2.0×** | 512 elements | 380.0 | 250.0 | 1.52× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 372.5 | 245.0 | 1.52× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 754.6 | 494.8 | 1.53× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 364.5 | 239.0 | 1.53× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,160.0 | 760.0 | 1.53× faster |
| ptp | 1,024 elements | 1,257.2 | 823.2 | 1.53× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 19,970.0 | 13,050.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 16,833.3 | 11,000.0 | 1.53× faster |
| abs | 1,024 elements | 332.2 | 216.8 | 1.53× faster |
| absolute | 1,024 elements | 332.6 | 217.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 17,066.7 | 11,133.3 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,662.9 | 1,083.6 | 1.53× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 387.0 | 252.0 | 1.54× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 53,200.0 | 34,633.3 | 1.54× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 53,100.0 | 34,566.7 | 1.54× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 11,236.3 | 7,313.3 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| where | 1,024 elements | 960.1 | 623.6 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 17,466.7 | 11,333.3 | 1.54× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 771.0 | 500.0 | 1.54× faster |
| ceil | 1,024 elements | 332.6 | 215.6 | 1.54× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 3,700.0 | 2,395.8 | 1.54× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 751.5 | 486.6 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,694.5 | 1,096.1 | 1.55× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 3,633.3 | 2,350.0 | 1.55× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 382.0 | 247.0 | 1.55× faster |
| squared length | 16,384 values, stepped bool | 5,068.7 | 3,275.2 | 1.55× faster |
| integer absolute | 1,024 elements, int64 | 375.3 | 242.5 | 1.55× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 569.5 | 367.5 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,633.3 | 17,800.0 | 1.55× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 258,220.0 | 166,320.0 | 1.55× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,100.0 | 34,200.0 | 1.55× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 426,500.0 | 274,499.7 | 1.55× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 417,600.0 | 268,766.7 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,593.7 | 1,668.0 | 1.56× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 374.0 | 240.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,133.3 | 11,000.0 | 1.56× faster |
| integer pow | 3 elements, int64 | 196.9 | 126.3 | 1.56× faster |
| where(condition): 2d | 8 × 2 | 390.0 | 250.0 | 1.56× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 53,266.7 | 34,133.3 | 1.56× faster |
| integer power | 3 elements, int64 | 197.4 | 126.5 | 1.56× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,350.0 | 8,550.0 | 1.56× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 165,149.0 | 105,698.5 | 1.56× faster |
| where(condition): 1d | 8 elements | 250.0 | 160.0 | 1.56× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 800.0 | 1.56× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 362.0 | 231.5 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 17,100.0 | 10,933.3 | 1.56× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 407.5 | 260.5 | 1.56× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 9,740.0 | 6,225.0 | 1.56× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 324.0 | 207.0 | 1.57× faster |
| nvarray | 1,024 elements | 162.0 | 103.5 | 1.57× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 3,262.5 | 2,083.3 | 1.57× faster |
| mean: empty rows | 10,000 elements | 5,988.5 | 3,823.5 | 1.57× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 6,763.6 | 4,318.2 | 1.57× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 326.0 | 208.0 | 1.57× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 360.5 | 230.0 | 1.57× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 41,333.3 | 26,366.7 | 1.57× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 54,000.0 | 34,400.0 | 1.57× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 373.0 | 237.5 | 1.57× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 383.5 | 244.0 | 1.57× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 361.5 | 230.0 | 1.57× faster |
| trunc | 1,024 elements | 356.5 | 226.8 | 1.57× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 27,566.7 | 17,533.3 | 1.57× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,790.9 | 5,590.9 | 1.57× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 6,709.1 | 4,263.6 | 1.57× faster |
| integer operator.negative | 1,024 elements, int64 | 329.9 | 209.1 | 1.58× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 429,400.0 | 272,066.3 | 1.58× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,247.6 | 1,423.8 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| Arguments: full like dtype | 512 × 3, int64 | 900.0 | 570.0 | 1.58× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 32,700.0 | 20,700.0 | 1.58× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 32,700.0 | 20,700.0 | 1.58× faster |
| sort | 64 × 64, bool, strided axis 0 | 21,080.8 | 13,335.2 | 1.58× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 387.5 | 245.0 | 1.58× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,177.3 | 744.3 | 1.58× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,400.0 | 19,200.0 | 1.58× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 30,300.0 | 19,133.3 | 1.58× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 463.5 | 292.5 | 1.58× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 371.0 | 234.0 | 1.59× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 52,933.3 | 33,366.7 | 1.59× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 330.0 | 208.0 | 1.59× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 52,966.7 | 33,366.7 | 1.59× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 53,766.7 | 33,866.7 | 1.59× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 9,281.8 | 5,845.5 | 1.59× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,509.1 | 4,727.3 | 1.59× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 54,833.3 | 34,500.0 | 1.59× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 425,000.0 | 267,266.7 | 1.59× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 13,516.7 | 8,500.0 | 1.59× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 258.5 | 162.5 | 1.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 9,605.0 | 6,030.0 | 1.59× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,233.5 | 104,321.2 | 1.59× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,486.0 | 104,464.2 | 1.59× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 27,533.3 | 17,266.7 | 1.59× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 27,966.7 | 17,533.3 | 1.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 9,640.0 | 6,040.0 | 1.60× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,433.3 | 19,066.3 | 1.60× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 374.0 | 234.0 | 1.60× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 5,685.7 | 3,557.1 | 1.60× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,663.7 | 104,230.7 | 1.60× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,400.0 | 17,133.3 | 1.60× faster |
| rint | 1,024 elements | 366.3 | 229.0 | 1.60× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 393.5 | 246.0 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 19,700.0 | 12,300.0 | 1.60× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 393.5 | 245.5 | 1.60× faster |
| Array method: astype | 3 elements | 175.0 | 109.2 | 1.60× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 334.7 | 208.7 | 1.60× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 1,700.0 | 1,060.0 | 1.60× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 8,809.1 | 5,490.9 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 397.2 | 247.5 | 1.61× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 370.0 | 230.5 | 1.61× faster |
| prod | 1,024 elements | 1,739.0 | 1,082.5 | 1.61× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 30,300.0 | 18,833.3 | 1.61× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 364.5 | 226.5 | 1.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,690.0 | 1,050.0 | 1.61× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 322.0 | 200.0 | 1.61× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 27,966.7 | 17,366.7 | 1.61× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 574.3 | 356.3 | 1.61× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 326.0 | 202.0 | 1.61× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 5,945.5 | 3,681.8 | 1.61× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 382,300.0 | 236,740.0 | 1.61× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 956.8 | 592.3 | 1.62× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 33,400.0 | 20,666.7 | 1.62× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,850.0 | 3,000.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,700.0 | 1.62× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 890.0 | 550.0 | 1.62× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 431.0 | 266.0 | 1.62× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,500.0 | 16,966.7 | 1.62× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,183.3 | 8,133.3 | 1.62× faster |
| integer minimum | 1,024 elements, int64 | 375.1 | 231.2 | 1.62× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 374.0 | 230.5 | 1.62× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 701.6 | 432.0 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 51,100.0 | 31,466.7 | 1.62× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 419,533.3 | 258,266.7 | 1.62× faster |
| integer maximum | 1,024 elements, int64 | 374.2 | 230.3 | 1.62× faster |
| in-place multiply | 1,024 elements | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 384.5 | 236.5 | 1.63× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,245.8 | 2,608.8 | 1.63× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 13,183.3 | 8,100.0 | 1.63× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 2,880.5 | 1,769.0 | 1.63× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 54,500.0 | 33,466.7 | 1.63× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 216,766.7 | 133,033.0 | 1.63× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 364.5 | 223.5 | 1.63× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 216,700.0 | 132,866.7 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 214,233.3 | 131,266.7 | 1.63× faster |
| iterable | 3 elements | 76.8 | 47.0 | 1.63× faster |
| signbit | 1,024 elements | 292.8 | 179.3 | 1.63× faster |
| multiply | 1,024 elements | 381.7 | 233.6 | 1.63× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 358.0 | 219.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 367.0 | 224.5 | 1.63× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 52,533.3 | 32,100.0 | 1.64× faster |
| arange: integer step float dtype | 576 elements | 405.5 | 247.7 | 1.64× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 60,466.7 | 36,933.3 | 1.64× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 254.5 | 155.2 | 1.64× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 2,936.4 | 1,790.9 | 1.64× faster |
| add | 1,024 elements | 381.1 | 232.4 | 1.64× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 43,300.0 | 26,400.0 | 1.64× faster |
| squared length | 128 values, stepped bool | 181.8 | 110.7 | 1.64× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 430,000.0 | 261,833.3 | 1.64× faster |
| in-place add | 1,024 elements | 1,150.0 | 700.0 | 1.64× faster |
| in-place subtract | 1,024 elements | 1,150.0 | 700.0 | 1.64× faster |
| in-place bitwise or | 1,024 elements | 1,150.0 | 700.0 | 1.64× faster |
| in-place right shift | 1,024 elements | 1,150.0 | 700.0 | 1.64× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,762.5 | 1,070.8 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| subtract | 1,024 elements | 383.1 | 232.3 | 1.65× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,436.4 | 4,509.1 | 1.65× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 406.0 | 246.0 | 1.65× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 369.0 | 223.5 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,550.0 | 8,200.0 | 1.65× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 345.5 | 209.0 | 1.65× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 3,170.8 | 1,916.7 | 1.65× faster |
| Contour: isfinite all | 2,048 elements | 711.3 | 429.9 | 1.65× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 345.0 | 208.5 | 1.65× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 248,680.0 | 150,260.0 | 1.65× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 13,516.7 | 8,166.7 | 1.66× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 3,208.3 | 1,937.5 | 1.66× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,363.6 | 5,654.5 | 1.66× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 1,766.7 | 1,066.7 | 1.66× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 249,260.0 | 150,400.0 | 1.66× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,177.3 | 710.3 | 1.66× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 597.7 | 360.5 | 1.66× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 368.0 | 222.0 | 1.66× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 403.0 | 243.0 | 1.66× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 332.0 | 200.0 | 1.66× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 219,533.3 | 132,166.7 | 1.66× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 228.5 | 137.5 | 1.66× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 815,619.8 | 490,380.0 | 1.66× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 403.5 | 242.5 | 1.66× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 8,790.9 | 5,281.8 | 1.66× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| sin out **Below 2.0×** | 8 elements | 250.0 | 150.0 | 1.67× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 245.0 | 147.0 | 1.67× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 167.3 | 100.2 | 1.67× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 34,600.0 | 20,733.3 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,190.5 | 2,509.5 | 1.67× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,170.2 | 1,298.2 | 1.67× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 390.5 | 233.5 | 1.67× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 385.5 | 230.5 | 1.67× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 410.0 | 245.0 | 1.67× faster |
| unravel index | 1,024 elements | 1,681.0 | 1,004.5 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 11,671.4 | 6,971.4 | 1.67× faster |
| full | 1,024 elements | 592.5 | 353.2 | 1.68× faster |
| arange: bool | 1 elements | 165.7 | 98.8 | 1.68× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,100.0 | 31,633.3 | 1.68× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 18,300.0 | 10,900.0 | 1.68× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 211,833.3 | 126,100.0 | 1.68× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,566.7 | 16,400.0 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 29,200.0 | 17,366.7 | 1.68× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 3,366.7 | 2,000.0 | 1.68× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,318.2 | 7,909.1 | 1.68× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 414.0 | 245.7 | 1.68× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 404.5 | 240.0 | 1.69× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 388.0 | 230.0 | 1.69× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 85,800.0 | 50,833.3 | 1.69× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 255.8 | 151.5 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 470.7 | 278.8 | 1.69× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 423,366.3 | 250,666.7 | 1.69× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 55,300.0 | 32,700.0 | 1.69× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 389.0 | 230.0 | 1.69× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 663,879.8 | 392,460.0 | 1.69× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 60,233.3 | 35,600.0 | 1.69× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 522.8 | 308.8 | 1.69× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 401.5 | 237.0 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 654.3 | 386.0 | 1.69× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 380.0 | 224.0 | 1.70× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 53,100.0 | 31,300.0 | 1.70× faster |
| empty | 1,024 elements | 123.1 | 72.5 | 1.70× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 211,800.0 | 124,766.3 | 1.70× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 240.3 | 141.5 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 17,166.7 | 10,100.0 | 1.70× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 27,266.7 | 16,033.3 | 1.70× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 85,433.3 | 50,233.3 | 1.70× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 16,733.3 | 9,833.3 | 1.70× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,309.5 | 1,357.1 | 1.70× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 385.0 | 226.0 | 1.70× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 462.0 | 271.0 | 1.70× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 445.0 | 261.0 | 1.70× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 59,966.7 | 35,166.7 | 1.71× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 5,137.5 | 3,012.5 | 1.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,200.0 | 1,290.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,900.0 | 1,700.0 | 1.71× faster |
| Contour: same column | 10,000 × 2, float64 | 145.0 | 85.0 | 1.71× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,270.8 | 1,916.7 | 1.71× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 378.0 | 221.5 | 1.71× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 338.7 | 198.5 | 1.71× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,560.0 | 1,500.0 | 1.71× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,767.2 | 97,662.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 269.1 | 157.6 | 1.71× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,936.4 | 1,718.2 | 1.71× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,233.3 | 15,933.3 | 1.71× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 630.5 | 368.7 | 1.71× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,681.0 | 1,568.0 | 1.71× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 621.5 | 363.3 | 1.71× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 16,766.7 | 9,799.7 | 1.71× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 338.3 | 197.5 | 1.71× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 219,733.3 | 128,266.7 | 1.71× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 479.5 | 279.8 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 686.5 | 400.5 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 361.8 | 211.1 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,566.7 | 32,400.0 | 1.72× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 55,600.0 | 32,366.7 | 1.72× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 5,175.0 | 3,012.5 | 1.72× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,112.5 | 2,975.0 | 1.72× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,863.7 | 97,053.0 | 1.72× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,876.0 | 97,006.2 | 1.72× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 167,105.2 | 97,078.8 | 1.72× faster |
| equal | 1,024 elements | 340.5 | 197.8 | 1.72× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 371.0 | 215.5 | 1.72× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,317.5 | 96,606.5 | 1.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 168,218.3 | 97,681.2 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 387.5 | 225.0 | 1.72× faster |
| integer equal | 1,024 elements, int64 | 333.2 | 193.4 | 1.72× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,814.3 | 6,271.4 | 1.72× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 384.0 | 222.5 | 1.73× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,033.3 | 64,333.3 | 1.73× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 290.0 | 168.0 | 1.73× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 16,666.7 | 9,633.3 | 1.73× faster |
| less equal | 1,024 elements | 345.2 | 199.5 | 1.73× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 279,440.0 | 161,460.0 | 1.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 358.8 | 207.3 | 1.73× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,723.5 | 96,309.0 | 1.73× faster |
| integer less equal | 1,024 elements, int64 | 338.2 | 195.3 | 1.73× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,600.0 | 15,933.3 | 1.73× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 341.5 | 197.0 | 1.73× faster |
| greater | 1,024 elements | 342.9 | 197.7 | 1.73× faster |
| right shift | 1,024 elements | 486.8 | 280.6 | 1.74× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 27,600.0 | 15,900.0 | 1.74× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 388.0 | 223.5 | 1.74× faster |
| isnan | 1,024 elements | 315.2 | 181.5 | 1.74× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 111,200.0 | 63,900.0 | 1.74× faster |
| greater equal | 1,024 elements | 345.7 | 198.6 | 1.74× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 166,745.7 | 95,786.0 | 1.74× faster |
| argmin | 1,024 elements | 729.7 | 419.0 | 1.74× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 53,200.0 | 30,533.3 | 1.74× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 275.0 | 157.8 | 1.74× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,257.1 | 1,295.2 | 1.74× faster |
| integer greater equal | 1,024 elements, int64 | 338.3 | 194.0 | 1.74× faster |
| less | 1,024 elements | 344.2 | 197.3 | 1.74× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 19,766.7 | 11,333.3 | 1.74× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,533.3 | 31,833.3 | 1.74× faster |
| divide | 1,024 elements | 402.2 | 230.5 | 1.74× faster |
| Array method: flatten | 1,024 elements | 272.9 | 156.4 | 1.74× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 326.2 | 187.0 | 1.74× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 59,866.7 | 34,300.0 | 1.75× faster |
| integer add | 1,024 elements, int64 | 391.9 | 224.5 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 274.2 | 157.0 | 1.75× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 218,900.0 | 125,333.3 | 1.75× faster |
| integer less | 1,024 elements, int64 | 336.9 | 192.9 | 1.75× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,891.5 | 1,654.8 | 1.75× faster |
| true divide | 1,024 elements | 403.7 | 231.0 | 1.75× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 481.0 | 275.0 | 1.75× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 488.8 | 279.2 | 1.75× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 356.5 | 203.5 | 1.75× faster |
| integer greater | 1,024 elements, int64 | 337.2 | 192.5 | 1.75× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 55,800.0 | 31,833.3 | 1.75× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,000.0 | 15,400.0 | 1.75× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 266.5 | 152.0 | 1.75× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 376.5 | 214.5 | 1.76× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 398.5 | 227.0 | 1.76× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 164,902.0 | 93,908.0 | 1.76× faster |
| nvarray | 3 elements | 99.5 | 56.6 | 1.76× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 68,620.0 | 39,060.0 | 1.76× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 339.2 | 193.0 | 1.76× faster |
| arange: bool | 2 elements | 177.8 | 101.0 | 1.76× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 390.0 | 221.5 | 1.76× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,271.4 | 2,423.8 | 1.76× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 7,712.5 | 4,375.0 | 1.76× faster |
| left shift | 1,024 elements | 460.8 | 261.2 | 1.76× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 111,000.0 | 62,900.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 195.0 | 110.4 | 1.77× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 110,933.0 | 62,833.3 | 1.77× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,400.0 | 7,583.3 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,657.1 | 6,028.6 | 1.77× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 334.3 | 189.0 | 1.77× faster |
| integer positive | 1,024 elements, int64 | 374.7 | 211.9 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 17,333.3 | 9,800.0 | 1.77× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 7,650.0 | 4,325.0 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 84,566.7 | 47,800.0 | 1.77× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 368.0 | 208.0 | 1.77× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 13,416.7 | 7,583.3 | 1.77× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 7,675.0 | 4,337.5 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 18,066.7 | 10,200.0 | 1.77× faster |
| Arguments: unravel index order | 8 coordinates, F order | 513.8 | 290.0 | 1.77× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 3,354.2 | 1,891.7 | 1.77× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 376.0 | 212.0 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 657.3 | 369.8 | 1.78× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 154,806.0 | 86,908.0 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 550.8 | 309.0 | 1.78× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 820.0 | 460.0 | 1.78× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 330.3 | 185.2 | 1.78× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,466.7 | 15,400.0 | 1.78× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 396.0 | 222.0 | 1.78× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,833.7 | 93,513.0 | 1.78× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 405.0 | 227.0 | 1.78× faster |
| argsort | 16 × 64, bool, strided axis 0 | 10,972.5 | 6,149.3 | 1.78× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 145,132.0 | 81,302.7 | 1.79× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 27,433.3 | 15,366.7 | 1.79× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 250.0 | 140.0 | 1.79× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,884.9 | 1,055.0 | 1.79× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,172.7 | 1,216.0 | 1.79× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 5,137.5 | 2,875.0 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 83,366.7 | 46,633.3 | 1.79× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 167,235.0 | 93,521.8 | 1.79× faster |
| bitwise not | 1,024 elements | 383.6 | 214.4 | 1.79× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 377.0 | 210.5 | 1.79× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 167,147.2 | 93,231.8 | 1.79× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,176.2 | 2,328.6 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,700.0 | 1.79× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 353.5 | 197.0 | 1.79× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 411.0 | 229.0 | 1.79× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 438.0 | 244.0 | 1.80× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 10,771.4 | 6,000.0 | 1.80× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 333.5 | 185.7 | 1.80× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 378.0 | 210.5 | 1.80× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 352.0 | 196.0 | 1.80× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 331.5 | 184.5 | 1.80× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 166,861.5 | 92,806.2 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 5,912.5 | 3,287.5 | 1.80× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place add | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place subtract | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place multiply | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise or | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place bitwise xor | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place right shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 1,000.0 | 1.80× faster |
| in-place left shift | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| in-place bitwise and | 3 elements | 900.0 | 500.0 | 1.80× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,985.7 | 6,100.0 | 1.80× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 5,112.5 | 2,837.5 | 1.80× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 85,533.3 | 47,466.7 | 1.80× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 19,466.7 | 10,800.0 | 1.80× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,478.5 | 820.0 | 1.80× faster |
| integer operator.absolute | 1,024 elements, int64 | 384.5 | 213.3 | 1.80× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 23,740.0 | 13,160.0 | 1.80× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 239.5 | 132.7 | 1.80× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 282,640.0 | 156,660.0 | 1.80× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,834.8 | 1,570.8 | 1.80× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,826.0 | 1,565.0 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 83,200.0 | 46,066.7 | 1.81× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 145,798.7 | 80,723.5 | 1.81× faster |
| ones | 1,024 elements | 633.8 | 350.9 | 1.81× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 155,956.0 | 86,326.0 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 146,625.7 | 81,145.5 | 1.81× faster |
| Arguments: ravel multi index modes | 512 elements | 1,970.0 | 1,090.0 | 1.81× faster |
| bitwise invert | 1,024 elements | 384.0 | 212.5 | 1.81× faster |
| bitwise xor | 1,024 elements | 408.0 | 225.7 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,350.0 | 3,512.5 | 1.81× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,161.9 | 2,300.0 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,087.5 | 3,362.5 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,000.0 | 3,312.5 | 1.81× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 424.5 | 234.2 | 1.81× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 290.0 | 160.0 | 1.81× faster |
| sort | 16 × 64, bool, strided axis 0 | 10,420.7 | 5,749.3 | 1.81× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 330,180.0 | 182,100.0 | 1.81× faster |
| Arguments: astype dtype | 8 × 3, float64 | 170.5 | 94.0 | 1.81× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 5,175.0 | 2,850.0 | 1.82× faster |
| invert | 1,024 elements | 386.2 | 212.6 | 1.82× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 400.0 | 220.0 | 1.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,314.3 | 1,271.4 | 1.82× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 174.7 | 96.0 | 1.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,212.5 | 3,412.5 | 1.82× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,127.3 | 3,909.1 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 10,914.3 | 5,985.7 | 1.82× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 570.7 | 312.9 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 85,433.3 | 46,833.3 | 1.82× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 467.5 | 256.3 | 1.82× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 395.0 | 216.5 | 1.82× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 15,966.7 | 8,750.0 | 1.82× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 3,483.3 | 1,908.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 470.5 | 257.7 | 1.83× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,366.5 | 1,843.0 | 1.83× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 125,833.3 | 68,800.0 | 1.83× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 7,005.0 | 3,821.0 | 1.83× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| integer operator.less | 1,024 elements, int64 | 349.8 | 190.8 | 1.83× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 393.5 | 214.5 | 1.83× faster |
| integer operator.less equal | 1,024 elements, int64 | 353.2 | 192.5 | 1.83× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 1,487.7 | 810.8 | 1.83× faster |
| integer operator.equal | 1,024 elements, int64 | 351.0 | 191.3 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,157.1 | 3,900.0 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 562.9 | 306.6 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 560.2 | 304.7 | 1.84× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 15,966.7 | 8,683.3 | 1.84× faster |
| operator.right shift | 1,024 elements | 502.3 | 273.2 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,014.3 | 3,814.3 | 1.84× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 383.5 | 208.5 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 11,485.7 | 6,242.9 | 1.84× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 368.0 | 200.0 | 1.84× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,100.0 | 3,857.1 | 1.84× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 365.5 | 198.5 | 1.84× faster |
| full like | 1,024 elements | 669.5 | 363.5 | 1.84× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 5,836.4 | 3,163.6 | 1.84× faster |
| integer operator.invert | 1,024 elements, int64 | 387.8 | 210.2 | 1.85× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,869.0 | 1,554.3 | 1.85× faster |
| searchsorted | 1,024 elements | 8,014.2 | 4,340.0 | 1.85× faster |
| bitwise and | 1,024 elements | 414.7 | 224.4 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 86,833.3 | 46,933.3 | 1.85× faster |
| integer operator.greater equal | 1,024 elements, int64 | 351.1 | 189.8 | 1.85× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 411.0 | 222.0 | 1.85× faster |
| operator.left shift | 1,024 elements | 469.3 | 253.4 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 447.7 | 241.8 | 1.85× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 6,985.7 | 3,771.4 | 1.85× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,800.0 | 3,127.3 | 1.85× faster |
| bitwise or | 1,024 elements | 418.3 | 225.4 | 1.86× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 801,139.8 | 431,680.0 | 1.86× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 7,985.7 | 4,300.0 | 1.86× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 287,400.0 | 154,740.0 | 1.86× faster |
| integer operator.positive | 1,024 elements, int64 | 381.4 | 205.3 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 588.7 | 316.8 | 1.86× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 544.5 | 293.0 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 83,400.0 | 44,866.7 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 85,766.7 | 46,100.0 | 1.86× faster |
| integer operator.subtract | 1,024 elements, int64 | 411.6 | 221.1 | 1.86× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 479.5 | 257.5 | 1.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 11,385.7 | 6,114.3 | 1.86× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 246.7 | 132.5 | 1.86× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,603,699.6 | 860,940.0 | 1.86× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,987.5 | 3,750.0 | 1.86× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 403.5 | 216.5 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,085.7 | 3,800.0 | 1.86× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 85,033.3 | 45,600.0 | 1.86× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 628.5 | 337.0 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 419.3 | 224.8 | 1.87× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 5,800.0 | 3,109.1 | 1.87× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 799,320.0 | 428,459.8 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 10,742.9 | 5,757.1 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 280.0 | 150.0 | 1.87× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 392.0 | 210.0 | 1.87× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 406.5 | 217.5 | 1.87× faster |
| integer operator.greater | 1,024 elements, int64 | 351.9 | 188.3 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 6,942.9 | 3,714.3 | 1.87× faster |
| Arguments: ones like shape | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 3,600.0 | 1,925.0 | 1.87× faster |
| Arguments: full like shape | 512 × 3, float64 | 870.0 | 465.0 | 1.87× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 3,938.1 | 2,104.8 | 1.87× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 1,636.8 | 873.7 | 1.87× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,133.3 | 44,900.0 | 1.87× faster |
| sqrt out **Below 2.0×** | 8 elements | 225.0 | 120.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 236.5 | 126.0 | 1.88× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 3,633.3 | 1,933.3 | 1.88× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 125,166.7 | 66,600.0 | 1.88× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 2,500.0 | 1.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 7,900.0 | 4,200.0 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 10,293.8 | 5,469.8 | 1.88× faster |
| not equal | 1,024 elements | 366.6 | 194.8 | 1.88× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 524.5 | 278.5 | 1.88× faster |
| arange: integer step float dtype | 10,000 elements | 3,170.7 | 1,683.0 | 1.88× faster |
| integer not equal | 1,024 elements, int64 | 365.0 | 193.7 | 1.88× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 402.3 | 213.0 | 1.89× faster |
| Array protocol: iter | 1,024 int64 elements | 16,029.0 | 8,485.3 | 1.89× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 412.0 | 218.0 | 1.89× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 295.3 | 156.2 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,332.8 | 1,763.3 | 1.89× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 113,680.0 | 60,066.0 | 1.89× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,854.5 | 2,036.4 | 1.89× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 244.8 | 129.2 | 1.89× faster |
| operator.xor | 1,024 elements | 420.5 | 222.0 | 1.89× faster |
| empty | 3 elements | 99.2 | 52.4 | 1.89× faster |
| size | 1,024 elements | 130.2 | 68.7 | 1.89× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 1,649.1 | 870.2 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 406.5 | 214.2 | 1.90× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 243,520.0 | 128,340.0 | 1.90× faster |
| integer operator.add | 1,024 elements, int64 | 414.3 | 218.3 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 29,100.0 | 15,333.3 | 1.90× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,333.3 | 16,500.0 | 1.90× faster |
| arange: float stop | 576 elements | 396.0 | 208.5 | 1.90× faster |
| in-place true divide | 3 elements | 950.0 | 500.0 | 1.90× faster |
| Arguments: transpose axes | 512 × 3, float64 | 285.0 | 150.0 | 1.90× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 296.9 | 156.2 | 1.90× faster |
| zeros | 3 elements | 100.3 | 52.8 | 1.90× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 208,540.0 | 109,720.0 | 1.90× faster |
| Arguments: empty like shape | 8 × 3, float64 | 210.5 | 110.7 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 398.8 | 209.8 | 1.90× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,632,319.6 | 858,440.0 | 1.90× faster |
| arange: float stop | 10,000 elements | 3,113.5 | 1,636.7 | 1.90× faster |
| size | 3 elements | 131.8 | 69.2 | 1.90× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 28,800.0 | 15,133.3 | 1.90× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,957.5 | 80,201.2 | 1.91× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 200.8 | 105.2 | 1.91× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,836.4 | 2,009.1 | 1.91× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,836.4 | 2,009.1 | 1.91× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,187.7 | 1,145.6 | 1.91× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 8,425.0 | 4,400.0 | 1.91× faster |
| Array protocol: reversed | 1,024 int64 elements | 16,361.0 | 8,542.9 | 1.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 7,950.0 | 4,150.0 | 1.92× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,537.5 | 3,412.5 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 11,414.3 | 5,957.1 | 1.92× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,954.5 | 2,063.6 | 1.92× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,828.2 | 1,475.7 | 1.92× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 31,366.7 | 16,366.7 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| minimum | 512 × 1, float64 | 350.7 | 182.8 | 1.92× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 125,266.7 | 65,200.0 | 1.92× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,512.5 | 3,387.5 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 86,333.3 | 44,866.7 | 1.92× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 199,420.0 | 103,540.0 | 1.93× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 239.5 | 124.2 | 1.93× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,210.5 | 1,145.6 | 1.93× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,278.9 | 1,180.7 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,342.9 | 6,385.7 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 84,100.0 | 43,500.0 | 1.93× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 408.0 | 211.0 | 1.93× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 481.5 | 249.0 | 1.93× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 86,700.0 | 44,800.0 | 1.94× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 437.0 | 225.8 | 1.94× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,877,899.8 | 969,939.8 | 1.94× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,339.8 | 1,208.2 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 586.3 | 302.7 | 1.94× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 129,366.7 | 66,766.7 | 1.94× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 73,733.3 | 38,033.3 | 1.94× faster |
| isfinite | 3 elements | 197.7 | 102.0 | 1.94× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 303.1 | 156.2 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 547.3 | 282.0 | 1.94× faster |
| Array protocol: unpickle | 3 int64 elements | 1,703.9 | 876.1 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 252.0 | 129.5 | 1.95× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 396.0 | 203.5 | 1.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,157.9 | 1,108.8 | 1.95× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,454.3 | 1,260.5 | 1.95× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 279,520.0 | 143,560.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 740.0 | 380.0 | 1.95× faster |
| Contour: same column | 1,000 × 2, float64 | 133.5 | 68.5 | 1.95× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 15,983.3 | 8,200.0 | 1.95× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 27,120.0 | 13,904.0 | 1.95× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 543.0 | 278.1 | 1.95× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,002.2 | 1,537.7 | 1.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 8,200.0 | 4,200.0 | 1.95× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 223,320.0 | 114,380.0 | 1.95× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,342.9 | 3,757.1 | 1.95× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,812,479.4 | 1,950,599.6 | 1.95× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 88,100.0 | 45,033.3 | 1.96× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,289.5 | 1,170.2 | 1.96× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 61,876.5 | 31,618.5 | 1.96× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,780.0 | 1,931.5 | 1.96× faster |
| ndim | 1,024 elements | 105.8 | 54.0 | 1.96× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,347.6 | 2,219.0 | 1.96× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,003.5 | 5,105.0 | 1.96× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 15,950.0 | 8,133.3 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,302.0 | 663.7 | 1.96× faster |
| count nonzero | 3 elements | 158.0 | 80.5 | 1.96× faster |
| Contour: same column | 40 × 2, float64 | 133.5 | 68.0 | 1.96× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 27,291.0 | 13,888.5 | 1.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,862.8 | 1,455.3 | 1.97× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 229.2 | 116.5 | 1.97× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 201,780.0 | 102,540.0 | 1.97× faster |
| arange: float dtype | 10,000 elements | 3,124.0 | 1,587.5 | 1.97× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 505.0 | 256.5 | 1.97× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 304.7 | 154.7 | 1.97× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,860.2 | 1,448.7 | 1.97× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,400.8 | 1,721.9 | 1.98× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 1,962.2 | 993.5 | 1.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 8,200.0 | 4,150.0 | 1.98× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,857.5 | 1,445.8 | 1.98× faster |
| integer operator.not equal | 1,024 elements, int64 | 377.6 | 191.0 | 1.98× faster |
| arange: descending float | 10,000 elements | 3,169.2 | 1,603.2 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,123.8 | 2,085.7 | 1.98× faster |
| concatenate | 1,024 elements | 576.7 | 291.5 | 1.98× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,717.0 | 1,876.0 | 1.98× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 390.5 | 197.0 | 1.98× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 452.0 | 228.0 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 27,233.3 | 13,733.3 | 1.98× faster |
| arange: fractional step | 10,000 elements | 3,186.5 | 1,606.2 | 1.98× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 203,800.0 | 102,700.0 | 1.98× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,876.5 | 1,449.5 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,273.4 | 641.4 | 1.99× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,838.5 | 1,429.2 | 1.99× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,807.0 | 909.8 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 361.7 | 182.0 | 1.99× faster |
| ndim | 3 elements | 94.5 | 47.5 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 438.1 | 220.2 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 440.0 | 221.1 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 409.0 | 205.5 | 1.99× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 437.4 | 219.7 | 1.99× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,243.9 | 1,126.3 | 1.99× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 386.2 | 193.5 | 2.00× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 706.5 | 353.8 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 556.2 | 278.5 | 2.00× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,127.7 | 564.6 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,028.6 | 2,014.3 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 27,533.3 | 13,766.7 | 2.00× faster |
| isscalar | 3 elements | 330.5 | 165.3 | 2.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 780.0 | 390.0 | 2.00× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 119,533.3 | 59,733.3 | 2.00× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 240,840.0 | 120,340.0 | 2.00× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,126.0 | 5,059.0 | 2.00× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 3,783.3 | 1,887.5 | 2.00× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 80,100.0 | 39,933.3 | 2.01× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 14,554.5 | 7,253.0 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,380.1 | 687.1 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 170.7 | 85.0 | 2.01× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 141,766.0 | 70,498.0 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 566.8 | 281.6 | 2.01× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 986.8 | 490.3 | 2.01× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,057.7 | 1,022.2 | 2.01× faster |
| Output reuse: exp | 8 × 3, float64 | 230.5 | 114.5 | 2.01× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 13,309.1 | 6,609.1 | 2.01× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 248.2 | 123.2 | 2.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,390.0 | 690.0 | 2.01× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,280.7 | 1,131.6 | 2.02× faster |
| Output reuse: power | 8 × 3, float64 | 506.0 | 251.0 | 2.02× faster |
| frombuffer | 1,024 elements | 134.2 | 66.5 | 2.02× faster |
| Output reuse: floor | 15 × 9, float64, column-major input and output | 202.0 | 100.0 | 2.02× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 439.5 | 217.5 | 2.02× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,829.8 | 1,400.3 | 2.02× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 258.8 | 128.0 | 2.02× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 728.3 | 360.2 | 2.02× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 11,663.6 | 5,763.6 | 2.02× faster |
| pow | 3 elements | 220.3 | 108.7 | 2.03× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,843.5 | 1,402.8 | 2.03× faster |
| arcsin | 3 elements | 205.7 | 101.5 | 2.03× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 465.3 | 229.2 | 2.03× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 132,738.0 | 65,398.0 | 2.03× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,833.3 | 1,395.2 | 2.03× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,228.0 | 15,869.5 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 426.0 | 209.8 | 2.03× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 119,233.3 | 58,633.3 | 2.03× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 463.0 | 227.5 | 2.04× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,542.9 | 5,671.4 | 2.04× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 28,833.3 | 14,166.7 | 2.04× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 342.0 | 168.0 | 2.04× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 11,314.3 | 5,557.1 | 2.04× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,899.0 | 1,423.3 | 2.04× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 132,024.0 | 64,750.0 | 2.04× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,183.5 | 580.4 | 2.04× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 203.5 | 99.7 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 1,841.8 | 902.8 | 2.04× faster |
| log1p | 3 elements | 198.5 | 97.2 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 360.0 | 176.3 | 2.04× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 14,378.5 | 7,036.5 | 2.04× faster |
| power | 3 elements | 220.4 | 107.8 | 2.04× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 235.2 | 115.0 | 2.05× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 228,000.0 | 111,400.0 | 2.05× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,518.0 | 2,696.0 | 2.05× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,171.4 | 5,942.9 | 2.05× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,725.7 | 1,329.8 | 2.05× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 406.0 | 198.0 | 2.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,338.1 | 2,114.3 | 2.05× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,670.5 | 7,139.0 | 2.05× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 1,920.8 | 933.3 | 2.06× faster |
| expm1 | 3 elements | 193.0 | 93.8 | 2.06× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 120,833.3 | 58,666.7 | 2.06× faster |
| round.decimals | 1,024 elements | 1,744.7 | 847.0 | 2.06× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 379.7 | 184.3 | 2.06× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 1,966.7 | 954.2 | 2.06× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 239.7 | 116.3 | 2.06× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 123,100.0 | 59,666.7 | 2.06× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,203.1 | 582.5 | 2.07× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,199.0 | 580.4 | 2.07× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 20,928.5 | 10,130.5 | 2.07× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 238.7 | 115.5 | 2.07× faster |
| log10 | 3 elements | 200.0 | 96.7 | 2.07× faster |
| Arguments: unique equal nan | 512 elements | 5,460.0 | 2,640.0 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 436.7 | 210.9 | 2.07× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,740.0 | 2,772.0 | 2.07× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,581.8 | 763.6 | 2.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,404.8 | 2,123.8 | 2.07× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,397.5 | 2,118.5 | 2.08× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 209.3 | 100.7 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 2,690.5 | 1,295.2 | 2.08× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 252,333.3 | 121,466.7 | 2.08× faster |
| frombuffer.writable | 1,024 elements | 143.5 | 69.0 | 2.08× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,203.1 | 578.4 | 2.08× faster |
| Arguments: full array fill | 8 × 3, float64 | 350.7 | 168.5 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 376.3 | 180.7 | 2.08× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 261.0 | 125.2 | 2.08× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,210.3 | 580.4 | 2.09× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 30,933.3 | 14,833.3 | 2.09× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 30,966.7 | 14,833.3 | 2.09× faster |
| amax | 1,024 elements | 765.6 | 366.6 | 2.09× faster |
| around.decimals | 1,024 elements | 1,749.5 | 837.5 | 2.09× faster |
| arctan2 | 3 elements | 214.5 | 102.6 | 2.09× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,424.0 | 46,100.3 | 2.09× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 76,000.0 | 36,333.3 | 2.09× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 239.0 | 114.3 | 2.09× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 252,899.7 | 120,833.3 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,994.9 | 953.1 | 2.09× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 28,766.7 | 13,733.3 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,352.0 | 645.3 | 2.10× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,968.5 | 45,777.8 | 2.10× faster |
| ones like | 1,024 elements | 767.0 | 365.8 | 2.10× faster |
| Output reuse: divide | 15 × 9, float64, column-major input and output | 268.0 | 127.8 | 2.10× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,279.2 | 1,562.5 | 2.10× faster |
| in-place mod | 1,024 elements | 2,100.0 | 1,000.0 | 2.10× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,700.0 | 808.8 | 2.10× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,505.0 | 1,191.5 | 2.10× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,012.5 | 1,908.3 | 2.10× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,529.5 | 1,201.7 | 2.10× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 226,060.0 | 107,380.0 | 2.11× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,400.0 | 2,089.0 | 2.11× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 208.0 | 98.8 | 2.11× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,591.7 | 1,704.2 | 2.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,385.7 | 5,400.0 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 383.7 | 182.0 | 2.11× faster |
| Output reuse: minimum | 512 × 3, float64 | 742.5 | 351.7 | 2.11× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 79,600.0 | 37,700.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,387.5 | 1,128.5 | 2.12× faster |
| Contour: flatnonzero sparse | 16,384 elements | 2,416.7 | 1,141.7 | 2.12× faster |
| sinh | 3 elements | 226.5 | 107.0 | 2.12× faster |
| Output reuse: maximum | 512 × 3, float64 | 746.3 | 352.5 | 2.12× faster |
| arcsinh | 3 elements | 210.8 | 99.5 | 2.12× faster |
| isscalar | 1,024 elements | 334.8 | 158.0 | 2.12× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 12,336.4 | 5,818.2 | 2.12× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 12,227.3 | 5,763.6 | 2.12× faster |
| Output reuse: less equal | 512 × 3, float64 | 513.2 | 241.8 | 2.12× faster |
| Output reuse: radians | 8 × 3, float64 | 193.2 | 91.0 | 2.12× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,873.0 | 1,352.5 | 2.12× faster |
| arange: fractional step | 576 elements | 427.5 | 201.2 | 2.12× faster |
| arange: descending float | 576 elements | 426.7 | 200.8 | 2.13× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,338.5 | 2,040.0 | 2.13× faster |
| Output reuse: sign | 512 × 3, float64 | 762.7 | 358.5 | 2.13× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 483.0 | 227.0 | 2.13× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 261.2 | 122.7 | 2.13× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 3,379.2 | 1,587.5 | 2.13× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 29,400.0 | 13,800.0 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 212.2 | 99.5 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,571.9 | 736.7 | 2.13× faster |
| amin | 1,024 elements | 780.4 | 365.7 | 2.13× faster |
| Output reuse: equal | 512 × 3, float64 | 438.7 | 205.5 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,463.3 | 1,153.5 | 2.14× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,734.0 | 5,961.0 | 2.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 603.0 | 282.2 | 2.14× faster |
| Output reuse: less | 512 × 3, float64 | 438.3 | 205.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,441.0 | 673.8 | 2.14× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 598.5 | 279.8 | 2.14× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 598.2 | 279.5 | 2.14× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 102,248.0 | 47,758.0 | 2.14× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 597.5 | 279.0 | 2.14× faster |
| log2 | 3 elements | 196.0 | 91.5 | 2.14× faster |
| Output reuse: greater | 512 × 3, float64 | 515.3 | 240.5 | 2.14× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 231.0 | 107.8 | 2.14× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 230.0 | 107.2 | 2.14× faster |
| Output reuse: greater equal | 512 × 3, float64 | 518.0 | 241.5 | 2.14× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 12,463.6 | 5,809.1 | 2.15× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 245.5 | 114.2 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,005.9 | 933.2 | 2.15× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,134,839.6 | 992,759.8 | 2.15× faster |
| arctan | 3 elements | 197.0 | 91.5 | 2.15× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 246,560.0 | 114,360.0 | 2.16× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,279,239.4 | 1,984,539.6 | 2.16× faster |
| Contour: readonly view | 36 × 2, float64 | 144.5 | 67.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,714.5 | 1,722.3 | 2.16× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 440.6 | 204.3 | 2.16× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 97,834.0 | 45,334.0 | 2.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,949.6 | 903.1 | 2.16× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,633.3 | 1,219.0 | 2.16× faster |
| frombuffer.writable | 3 elements | 144.8 | 67.0 | 2.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 11,700.0 | 5,414.3 | 2.16× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 233.0 | 107.8 | 2.16× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 268.3 | 124.0 | 2.16× faster |
| Array method: flatten | 3 elements | 134.2 | 62.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,726.6 | 1,721.9 | 2.16× faster |
| Output reuse: left shift | 512 × 3, int64 | 607.0 | 280.3 | 2.17× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,010.0 | 2,774.5 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,010.5 | 928.1 | 2.17× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 13,654.5 | 6,300.0 | 2.17× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 97,744.0 | 45,094.0 | 2.17× faster |
| Arguments: index tuple | 8 × 3, float64 | 734.2 | 338.5 | 2.17× faster |
| tan | 3 elements | 186.3 | 85.8 | 2.17× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,760.0 | 2,654.0 | 2.17× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,300.2 | 598.8 | 2.17× faster |
| sign | 1,024 elements | 610.7 | 281.2 | 2.17× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 252,566.3 | 116,233.3 | 2.17× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 270.0 | 124.3 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,533.2 | 705.5 | 2.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 3,966.7 | 1,823.8 | 2.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,610.0 | 740.0 | 2.18× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 350,120.0 | 160,620.0 | 2.18× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 163,132.0 | 74,788.0 | 2.18× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 270.8 | 124.0 | 2.18× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 23,637.5 | 10,825.0 | 2.18× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 154,904.0 | 70,824.0 | 2.19× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,124.6 | 513.8 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 1,995.3 | 909.8 | 2.19× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 232.5 | 106.0 | 2.19× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,833.2 | 9,040.5 | 2.19× faster |
| Contour: fill rows | 40 × 2, float64 | 365.5 | 166.5 | 2.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 29,966.7 | 13,633.3 | 2.20× faster |
| fabs | 3 elements | 188.5 | 85.7 | 2.20× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 256,433.3 | 116,500.0 | 2.20× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 70,886.5 | 32,204.0 | 2.20× faster |
| ravel multi index | 1,024 elements | 3,520.3 | 1,599.2 | 2.20× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,859.0 | 43,493.2 | 2.20× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,961.8 | 43,516.5 | 2.21× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 237.8 | 107.8 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,516.8 | 687.1 | 2.21× faster |
| log | 3 elements | 196.0 | 88.7 | 2.21× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,759.3 | 795.5 | 2.21× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,825.0 | 825.0 | 2.21× faster |
| frombuffer | 3 elements | 135.0 | 61.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,013.7 | 909.8 | 2.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,761.9 | 1,247.6 | 2.21× faster |
| Arguments: bincount minlength | 8 elements | 230.3 | 104.0 | 2.21× faster |
| concatenate | 3 elements | 283.5 | 128.0 | 2.21× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 23,675.0 | 10,687.5 | 2.22× faster |
| Arguments: sort axis | 8 × 3, float64 | 610.5 | 275.5 | 2.22× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 2,714.3 | 1,223.8 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 188.0 | 84.8 | 2.22× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 233,259.8 | 105,080.0 | 2.22× faster |
| square | 3 elements | 191.5 | 86.3 | 2.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 755.0 | 340.0 | 2.22× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 148,288.0 | 66,758.0 | 2.22× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,649.5 | 742.2 | 2.22× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 319.3 | 143.5 | 2.22× faster |
| count nonzero | 1,024 elements | 386.5 | 173.5 | 2.23× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,494.8 | 4,706.5 | 2.23× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 137,724.0 | 61,756.0 | 2.23× faster |
| Array method: copy | 3 elements | 133.8 | 59.9 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 544.9 | 243.8 | 2.24× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,306.2 | 583.5 | 2.24× faster |
| exp | 3 elements | 198.3 | 88.5 | 2.24× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,619.0 | 4,739.8 | 2.24× faster |
| nonzero | 3 elements | 285.7 | 127.5 | 2.24× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,173.5 | 2,754.0 | 2.24× faster |
| empty like | 3 elements | 149.3 | 66.5 | 2.24× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 484.2 | 215.8 | 2.24× faster |
| squared length | 128 values, packed bool | 153.3 | 68.3 | 2.25× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,736.3 | 772.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 595.7 | 264.8 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,250.0 | 1,000.0 | 2.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,333.0 | 1,036.8 | 2.25× faster |
| Output reuse: ceil | 8 × 3, float64 | 188.5 | 83.7 | 2.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 2,733.3 | 1,214.3 | 2.25× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 514.5 | 228.5 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 578.9 | 257.0 | 2.25× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 36,365.5 | 16,145.0 | 2.25× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,864.7 | 42,531.0 | 2.25× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,457.0 | 42,311.2 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 587.1 | 260.2 | 2.26× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 8, float64 | 480.0 | 212.5 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 323.0 | 143.0 | 2.26× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 90,488.0 | 39,970.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,228.9 | 982.4 | 2.27× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,765.5 | 777.5 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 422.3 | 185.9 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,157.1 | 1,828.6 | 2.27× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 2,847.6 | 1,252.4 | 2.27× faster |
| unravel index | 3 elements | 435.5 | 191.5 | 2.27× faster |
| vector norm: ord=1, axis=0 | 512 elements | 939.3 | 413.0 | 2.27× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 323.4 | 142.2 | 2.27× faster |
| Arguments: fromiter count | 8 Python integers | 376.5 | 165.5 | 2.27× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 1,784.2 | 784.2 | 2.28× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,631.0 | 1,155.3 | 2.28× faster |
| Output reuse: assign int to bool | 576 elements | 283.0 | 124.3 | 2.28× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 245.5 | 107.8 | 2.28× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 253,300.0 | 111,160.0 | 2.28× faster |
| Output reuse: clip | 512 × 3, float64 | 1,410.2 | 618.8 | 2.28× faster |
| Array method: readonly_view | 3 elements | 126.5 | 55.5 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,170.7 | 952.0 | 2.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,585.7 | 1,133.3 | 2.28× faster |
| Contour: readonly view | 100 × 2, float64 | 133.5 | 58.5 | 2.28× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,186.5 | 1,834.0 | 2.28× faster |
| Arguments: array dtype | 512 × 3, int64 | 69,190.0 | 30,295.0 | 2.28× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,034,419.6 | 890,760.0 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 539.1 | 235.9 | 2.28× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 130,988.0 | 57,328.0 | 2.28× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,337.5 | 10,650.0 | 2.29× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 252,802.0 | 110,612.0 | 2.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,059,979.4 | 1,776,219.6 | 2.29× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 90,430.0 | 39,560.0 | 2.29× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 86,719.0 | 37,936.0 | 2.29× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,527.5 | 2,855.0 | 2.29× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 252,048.0 | 110,136.0 | 2.29× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,518.5 | 1,970.2 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 745.7 | 325.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,656.6 | 1,157.4 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 558.6 | 243.4 | 2.30× faster |
| Array method: readonly_view | 1,024 elements | 129.3 | 56.2 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,198.0 | 955.9 | 2.30× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 131,680.0 | 57,212.0 | 2.30× faster |
| signbit | 3 elements | 188.8 | 82.0 | 2.30× faster |
| array | 3 elements | 174.1 | 75.6 | 2.30× faster |
| count nonzero | 128 values, packed bool | 149.7 | 65.0 | 2.30× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 267.2 | 116.0 | 2.30× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 7,784.5 | 3,378.7 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 95,655.8 | 41,516.5 | 2.30× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 92,166.7 | 40,000.0 | 2.30× faster |
| cos | 3 elements | 186.3 | 80.8 | 2.31× faster |
| Output reuse: square | 8 × 3, float64 | 194.2 | 84.2 | 2.31× faster |
| fmax | 3 elements | 230.0 | 99.7 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,153.1 | 933.6 | 2.31× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,787.5 | 775.0 | 2.31× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 96,144.2 | 41,677.2 | 2.31× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,670.8 | 724.0 | 2.31× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 95,606.8 | 41,409.7 | 2.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,661.9 | 1,152.4 | 2.31× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 5,520.0 | 2,388.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,143.8 | 927.3 | 2.31× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 2,716.0 | 1,174.4 | 2.31× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,769.5 | 764.5 | 2.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 235.3 | 101.5 | 2.32× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 234.8 | 101.3 | 2.32× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,228.6 | 1,823.8 | 2.32× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 461.5 | 199.0 | 2.32× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 254,834.0 | 109,830.0 | 2.32× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,606.5 | 41,202.0 | 2.32× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 260,722.0 | 112,306.0 | 2.32× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 5,646.0 | 2,430.5 | 2.32× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 276.3 | 118.7 | 2.33× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,266.0 | 1,833.5 | 2.33× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 275.8 | 118.5 | 2.33× faster |
| Contour: readonly view | 1,000 × 2, float64 | 135.0 | 58.0 | 2.33× faster |
| Output reuse: positive | 512 × 3, float64 | 632.2 | 271.5 | 2.33× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 8,333.0 | 3,576.5 | 2.33× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,257.2 | 40,883.0 | 2.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,650.0 | 10,575.0 | 2.33× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,567.0 | 672.2 | 2.33× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 739,259.8 | 317,080.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: assign float to bool | 576 elements | 258.0 | 110.5 | 2.33× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 89,154.0 | 38,177.0 | 2.34× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 613.3 | 262.5 | 2.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,228.5 | 28,772.0 | 2.34× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 271.7 | 116.2 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 802.7 | 343.4 | 2.34× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,442.9 | 1,900.0 | 2.34× faster |
| result type | 3 elements | 106.0 | 45.3 | 2.34× faster |
| rint | 3 elements | 197.7 | 84.5 | 2.34× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,637.2 | 699.5 | 2.34× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 88,909.3 | 37,968.5 | 2.34× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 257,282.0 | 109,818.0 | 2.34× faster |
| sin | 3 elements | 187.5 | 80.0 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 552.3 | 235.5 | 2.34× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 271.0 | 115.5 | 2.35× faster |
| atleast 1d | 1,024 elements | 135.5 | 57.7 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 571.1 | 243.4 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 789.5 | 336.3 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 427.3 | 182.0 | 2.35× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,834.0 | 40,809.8 | 2.35× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,408.5 | 40,621.2 | 2.35× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 272.5 | 116.0 | 2.35× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,700.0 | 2,000.0 | 2.35× faster |
| copy | 1,024 elements | 386.3 | 164.2 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,173.4 | 923.8 | 2.35× faster |
| integer remainder | 3 elements, int64 | 198.5 | 84.4 | 2.35× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 14,277.2 | 6,068.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 317.8 | 135.0 | 2.35× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 95,135.8 | 40,416.5 | 2.35× faster |
| arange: integer step | 576 elements | 425.5 | 180.7 | 2.35× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 94,818.0 | 40,256.0 | 2.36× faster |
| fmin | 3 elements | 245.0 | 104.0 | 2.36× faster |
| copysign | 3 elements | 239.7 | 101.7 | 2.36× faster |
| shape | 1,024 elements | 112.0 | 47.5 | 2.36× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 14,331.7 | 6,077.9 | 2.36× faster |
| Contour: readonly view | 12 × 2, float64 | 141.5 | 60.0 | 2.36× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 233.5 | 99.0 | 2.36× faster |
| Contour: flatnonzero sparse | 10,000 elements | 1,710.0 | 725.0 | 2.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,714.0 | 2,845.0 | 2.36× faster |
| remainder | 3 elements | 208.4 | 88.3 | 2.36× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 278.5 | 118.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 531.2 | 225.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,745.3 | 1,162.1 | 2.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 192.0 | 81.2 | 2.36× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,685.5 | 1,135.9 | 2.36× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 14,293.9 | 6,045.8 | 2.36× faster |
| Output reuse: rint | 8 × 3, float64 | 172.0 | 72.8 | 2.36× faster |
| Output reuse: sqrt | 8 × 3, float64 | 170.3 | 72.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 433.6 | 183.2 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 299.6 | 126.6 | 2.37× faster |
| integer floor divide | 3 elements, int64 | 200.1 | 84.5 | 2.37× faster |
| mod | 3 elements | 209.5 | 88.5 | 2.37× faster |
| Output reuse: not equal | 512 × 3, float64 | 490.2 | 207.0 | 2.37× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 2,809.5 | 1,185.7 | 2.37× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 14,389.7 | 6,072.8 | 2.37× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 95,207.5 | 40,173.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 600.0 | 253.1 | 2.37× faster |
| hypot | 3 elements | 206.9 | 87.3 | 2.37× faster |
| integer mod | 3 elements, int64 | 200.3 | 84.5 | 2.37× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,461.9 | 1,881.0 | 2.37× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,306.5 | 2,658.0 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 298.4 | 125.8 | 2.37× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 3,766.7 | 1,587.5 | 2.37× faster |
| positive | 1,024 elements | 510.1 | 214.9 | 2.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 11,954.5 | 5,036.4 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| atleast 1d | 3 elements | 136.0 | 57.2 | 2.38× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,722.0 | 724.7 | 2.38× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,735.0 | 730.0 | 2.38× faster |
| unique | 1,024 elements | 6,761.5 | 2,844.2 | 2.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,400.0 | 1,850.0 | 2.38× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 96,013.0 | 40,368.2 | 2.38× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 326.5 | 137.2 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 591.0 | 248.4 | 2.38× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 360.0 | 151.3 | 2.38× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 88,878.2 | 37,326.2 | 2.38× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 276.2 | 116.0 | 2.38× faster |
| arccos | 3 elements | 186.6 | 78.3 | 2.38× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,025.0 | 850.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 432.0 | 181.2 | 2.38× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 264,524.0 | 110,944.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,206.6 | 925.4 | 2.38× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 266,206.0 | 111,554.0 | 2.39× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,413.0 | 592.0 | 2.39× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 89,473.3 | 37,474.8 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 2,804.3 | 1,173.4 | 2.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,685.7 | 1,123.8 | 2.39× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 368.2 | 154.0 | 2.39× faster |
| floor divide | 3 elements | 211.6 | 88.5 | 2.39× faster |
| Arguments: bincount weights | 8 elements | 266.3 | 111.3 | 2.39× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 88,533.3 | 36,966.7 | 2.39× faster |
| Output reuse: degrees | 8 × 3, float64 | 186.2 | 77.7 | 2.40× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 266,406.0 | 111,198.0 | 2.40× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 282.7 | 118.0 | 2.40× faster |
| fromiter | 3 elements | 309.8 | 129.2 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 556.2 | 232.0 | 2.40× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 239.7 | 100.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,156.2 | 899.2 | 2.40× faster |
| isnan | 3 elements | 195.5 | 81.5 | 2.40× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,237.5 | 1,765.5 | 2.40× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,612.5 | 671.8 | 2.40× faster |
| Array protocol: repr | 1,024 int64 elements | 11,710.0 | 4,877.3 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,205.9 | 918.0 | 2.40× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,719.5 | 14,442.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,150.8 | 893.8 | 2.41× faster |
| Output reuse: isinf | 8 × 3, float64 | 198.0 | 82.2 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 584.4 | 242.6 | 2.41× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 77,833.3 | 32,300.0 | 2.41× faster |
| isinf | 3 elements | 193.5 | 80.2 | 2.41× faster |
| 2D tile | 48 × 64, reps (2, 3) | 4,900.5 | 2,031.2 | 2.41× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 589.5 | 244.1 | 2.41× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 274.2 | 113.5 | 2.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| arange: float dtype | 576 elements | 413.5 | 171.0 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 604.3 | 249.6 | 2.42× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,150.0 | 1,300.0 | 2.42× faster |
| radians | 3 elements | 179.5 | 74.1 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,208.6 | 910.9 | 2.42× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 650,233.3 | 268,166.3 | 2.42× faster |
| deg2rad | 3 elements | 179.5 | 73.9 | 2.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,265.2 | 932.0 | 2.43× faster |
| rad2deg | 3 elements | 180.6 | 74.3 | 2.43× faster |
| Output reuse: assign bool to bool | 576 elements | 262.2 | 107.7 | 2.43× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,727.0 | 709.3 | 2.43× faster |
| empty like | 1,024 elements | 179.0 | 73.5 | 2.44× faster |
| degrees | 3 elements | 180.2 | 73.9 | 2.44× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 255.0 | 104.5 | 2.44× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,054.5 | 4,936.4 | 2.44× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 276.8 | 113.3 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 578.5 | 236.7 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,677.0 | 1,095.3 | 2.44× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,309.1 | 5,036.4 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 551.2 | 225.4 | 2.45× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 2,740.0 | 1,120.0 | 2.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 178.0 | 72.7 | 2.45× faster |
| copysign | 1,024 elements | 674.7 | 275.5 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 559.8 | 228.5 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,450.0 | 1,000.0 | 2.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,309.1 | 5,018.2 | 2.45× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,309.1 | 5,018.2 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 573.0 | 233.6 | 2.45× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,960.5 | 2,022.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,156.3 | 878.5 | 2.45× faster |
| shape | 3 elements | 116.0 | 47.2 | 2.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,900.0 | 30,499.7 | 2.46× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,882.5 | 1,987.5 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,181.3 | 887.9 | 2.46× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,643.5 | 1,482.5 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,224.6 | 905.1 | 2.46× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,400.0 | 569.2 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| trunc | 3 elements | 215.5 | 87.5 | 2.46× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 12,900.0 | 5,236.4 | 2.46× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 149,408.2 | 60,483.0 | 2.47× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,147.0 | 2,892.0 | 2.47× faster |
| column stack | 1,024 elements | 1,440.0 | 582.3 | 2.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 434.8 | 175.8 | 2.47× faster |
| Array method: totuples | 3 × 3 float64 | 233.8 | 94.5 | 2.47× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 362,540.0 | 146,560.0 | 2.47× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 273.5 | 110.5 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 570.7 | 230.5 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,200.0 | 888.3 | 2.48× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,725.8 | 696.8 | 2.48× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,129,139.8 | 455,640.0 | 2.48× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,054.0 | 828.2 | 2.48× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 329.5 | 132.8 | 2.48× faster |
| Output reuse: positive | 8 × 3, float64 | 178.8 | 72.0 | 2.48× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,488.2 | 94,046.7 | 2.48× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 180.5 | 72.7 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 428.9 | 172.7 | 2.48× faster |
| random.rand | 1,024 elements | 3,519.8 | 1,416.8 | 2.48× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,132,919.8 | 455,200.0 | 2.49× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,035.5 | 93,630.0 | 2.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 424.2 | 170.3 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 568.4 | 228.1 | 2.49× faster |
| Output reuse: floor | 8 × 3, float64 | 186.2 | 74.8 | 2.49× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,218.2 | 4,900.0 | 2.49× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,767.0 | 1,510.5 | 2.49× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 78,466.7 | 31,433.3 | 2.50× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,271,839.6 | 909,539.8 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,143.4 | 857.8 | 2.50× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 13,504.5 | 5,403.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,762.5 | 704.5 | 2.50× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 237,176.2 | 94,768.7 | 2.50× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,000.0 | 798.2 | 2.51× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 78,066.7 | 31,133.3 | 2.51× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,761.5 | 701.5 | 2.51× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,700.0 | 1,871.4 | 2.51× faster |
| clip | 1,024 elements | 1,305.0 | 519.5 | 2.51× faster |
| where(condition): 1d | 512 elements | 955.0 | 380.0 | 2.51× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 330.0 | 131.3 | 2.51× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,681.0 | 1,463.5 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 2,816.4 | 1,119.5 | 2.52× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 289.5 | 115.0 | 2.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 644.5 | 255.9 | 2.52× faster |
| reshape | 1,024 elements | 370.5 | 147.0 | 2.52× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 81,533.3 | 32,333.3 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 588.3 | 233.2 | 2.52× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 278.7 | 110.5 | 2.52× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,151.5 | 1,645.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 551.2 | 218.4 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 597.7 | 236.7 | 2.52× faster |
| where(condition): 2d | 512 × 2 | 3,510.0 | 1,390.0 | 2.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,400.0 | 950.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,217.6 | 877.7 | 2.53× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 25,322,532.2 | 10,018,099.7 | 2.53× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,410.0 | 1,744.5 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,295.7 | 907.8 | 2.53× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,280,779.6 | 901,819.8 | 2.53× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.5 | 699.5 | 2.53× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 87,000.0 | 34,366.7 | 2.53× faster |
| Array protocol: pickle | 3 int64 elements | 2,324.7 | 918.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,217.6 | 875.4 | 2.53× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,847.0 | 2,307.0 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 428.9 | 169.1 | 2.54× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,217.3 | 480.0 | 2.54× faster |
| Output reuse: abs | 8 × 3, float64 | 176.3 | 69.5 | 2.54× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 81,433.3 | 32,100.0 | 2.54× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,545.5 | 609.1 | 2.54× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 149,484.2 | 58,892.5 | 2.54× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,650.0 | 650.0 | 2.54× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,445.5 | 4,900.0 | 2.54× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 624.3 | 245.7 | 2.54× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,685.0 | 663.0 | 2.54× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 76,100.0 | 29,933.3 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 453.1 | 178.1 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 777.3 | 305.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 414.1 | 162.5 | 2.55× faster |
| Output reuse: negative | 8 × 3, float64 | 177.3 | 69.5 | 2.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,881.0 | 1,128.6 | 2.55× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,563.6 | 4,918.2 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,219.5 | 868.4 | 2.56× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,909.5 | 1,138.1 | 2.56× faster |
| Arguments: tile reps | 512 × 3, float64 | 7,210.0 | 2,820.0 | 2.56× faster |
| Output reuse: invert | 8 × 3, int64 | 178.0 | 69.5 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 591.4 | 230.9 | 2.56× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,964.0 | 766.5 | 2.56× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 239,300.5 | 93,388.2 | 2.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,123.8 | 1,219.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,279.3 | 889.1 | 2.56× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,240.4 | 873.7 | 2.56× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 322.0 | 125.5 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 304.7 | 118.8 | 2.57× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,633.3 | 9,600.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 429.3 | 167.2 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,210.9 | 860.5 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 164.8 | 64.1 | 2.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,346.0 | 1,688.5 | 2.57× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,725.0 | 670.0 | 2.57× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 160.9 | 62.5 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,324.2 | 902.3 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,207.8 | 857.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,450.0 | 950.0 | 2.58× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,770.0 | 685.5 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,312.1 | 895.3 | 2.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 600.0 | 2.58× faster |
| Array protocol: contains | 1,024 int64 elements | 1,052.2 | 407.0 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 420.3 | 162.5 | 2.59× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 161.7 | 62.5 | 2.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 255.0 | 98.5 | 2.59× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 9,306.5 | 3,591.5 | 2.59× faster |
| logical or | 1,024 elements | 665.0 | 256.6 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 426.6 | 164.5 | 2.59× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 2,952.4 | 1,138.1 | 2.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,052.4 | 1,176.2 | 2.60× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,682.7 | 648.2 | 2.60× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 82,838.0 | 31,908.0 | 2.60× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 82,482.0 | 31,756.0 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,403.5 | 925.0 | 2.60× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| fromiter | 1,024 elements | 13,241.0 | 5,092.0 | 2.60× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,036.3 | 2,704.0 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 544.1 | 209.0 | 2.60× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,636.4 | 5,236.4 | 2.60× faster |
| logical and | 1,024 elements | 669.7 | 256.8 | 2.61× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,518.2 | 581.8 | 2.61× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 380.3 | 145.5 | 2.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 261,000.0 | 99,720.0 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 415.2 | 158.6 | 2.62× faster |
| sqrt | 3 elements | 178.7 | 68.2 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,423.4 | 924.2 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 361.7 | 137.9 | 2.62× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,329.5 | 1,650.3 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 591.4 | 225.4 | 2.62× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 86,184.0 | 32,840.0 | 2.62× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 164.1 | 62.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.63× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,905.0 | 1,487.5 | 2.63× faster |
| Arguments: argsort axis | 8 × 3, float64 | 739.0 | 281.5 | 2.63× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 548,220.0 | 208,720.0 | 2.63× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,445.6 | 549.1 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| diagonal | 32 × 32 | 370.2 | 140.2 | 2.64× faster |
| result type | 1,024 elements | 112.0 | 42.4 | 2.64× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 18,972.7 | 7,181.7 | 2.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,336.8 | 1,640.5 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 253.2 | 95.8 | 2.64× faster |
| reshape | 3 elements | 390.2 | 147.5 | 2.65× faster |
| integer positive | 3 elements, int64 | 182.2 | 68.8 | 2.65× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 273,066.0 | 103,159.8 | 2.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 204.5 | 77.2 | 2.65× faster |
| operator.floordiv | 3 elements | 209.9 | 79.2 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,267.2 | 855.1 | 2.65× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 322.3 | 121.5 | 2.65× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,469.5 | 102,294.2 | 2.65× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 38,639.5 | 14,553.5 | 2.65× faster |
| Output reuse: sign | 8 × 3, float64 | 199.3 | 75.0 | 2.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 38,642.0 | 14,543.0 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 363.7 | 136.7 | 2.66× faster |
| positive | 3 elements | 183.0 | 68.8 | 2.66× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 272,381.5 | 102,344.0 | 2.66× faster |
| Output reuse: divmod | 512 × 3, float64 | 11,192.0 | 4,203.2 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,307.0 | 866.4 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 424.6 | 159.4 | 2.66× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,314.2 | 1,618.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 421.9 | 158.2 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,158.2 | 809.0 | 2.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,430.5 | 910.9 | 2.67× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 285.5 | 107.0 | 2.67× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,093.0 | 784.2 | 2.67× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,032.0 | 7,131.0 | 2.67× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,853.2 | 101,695.7 | 2.67× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 447.3 | 167.2 | 2.67× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,794.7 | 670.7 | 2.68× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,462.0 | 1,667.0 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,279.7 | 851.6 | 2.68× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 87,900.0 | 32,833.3 | 2.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,441.8 | 538.5 | 2.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,227.7 | 458.5 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,544.1 | 950.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,570.7 | 959.0 | 2.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,304.3 | 859.4 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,532.4 | 943.7 | 2.68× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 261,120.0 | 97,280.0 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 427.7 | 159.0 | 2.69× faster |
| logical not | 3 elements | 182.8 | 67.9 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,595.7 | 1,707.0 | 2.69× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 567.0 | 210.5 | 2.69× faster |
| Arguments: repeat counts | 8 × 3, float64 | 456.0 | 169.2 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,300.8 | 853.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 20,157.0 | 7,464.5 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,568.8 | 951.2 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,288.3 | 847.3 | 2.70× faster |
| floor | 3 elements | 183.4 | 67.9 | 2.70× faster |
| sign | 3 elements | 185.7 | 68.7 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 428.9 | 158.6 | 2.70× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 20,197.0 | 7,467.5 | 2.70× faster |
| arange | 3 elements | 207.4 | 76.6 | 2.71× faster |
| divmod | 1,024 elements | 7,582.5 | 2,800.5 | 2.71× faster |
| integer operator.remainder | 3 elements, int64 | 214.5 | 79.1 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 443.4 | 163.3 | 2.72× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,443.0 | 531.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 576.6 | 212.1 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 554.3 | 203.9 | 2.72× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 96,607,695.3 | 35,531,731.7 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,583.6 | 950.0 | 2.72× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,200.0 | 808.8 | 2.72× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,214,459.8 | 446,440.0 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 429.7 | 157.8 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 423.4 | 155.5 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,648.0 | 1,706.2 | 2.72× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 117,766.0 | 43,201.0 | 2.73× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,832.3 | 672.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 439.1 | 160.9 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 416.0 | 152.3 | 2.73× faster |
| ceil | 3 elements | 184.9 | 67.7 | 2.73× faster |
| atleast 2d | 1,024 elements | 274.0 | 100.2 | 2.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,258.5 | 460.0 | 2.74× faster |
| frombuffer.offset | 3 elements | 249.0 | 91.0 | 2.74× faster |
| fmin.different | 3 elements | 241.5 | 88.3 | 2.74× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 427.7 | 156.2 | 2.74× faster |
| Output reuse: isfinite | 8 × 3, float64 | 202.7 | 74.0 | 2.74× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 642.0 | 234.2 | 2.74× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 404.2 | 147.5 | 2.74× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,222.8 | 810.5 | 2.74× faster |
| integer maximum | 3 elements, int64 | 200.9 | 73.2 | 2.74× faster |
| integer add | 3 elements, int64 | 193.0 | 70.3 | 2.75× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,433.0 | 522.0 | 2.75× faster |
| divide | 3 elements | 197.7 | 72.0 | 2.75× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,109.1 | 4,772.7 | 2.75× faster |
| true divide | 3 elements | 198.3 | 72.2 | 2.75× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,206,439.8 | 438,980.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,566.7 | 933.3 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,400.0 | 2.75× faster |
| integer minimum | 3 elements, int64 | 201.5 | 73.2 | 2.75× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 118,566.5 | 43,083.2 | 2.75× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 71,100.0 | 25,833.3 | 2.75× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 80,100.0 | 29,100.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 417.2 | 151.6 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,336.3 | 848.4 | 2.75× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,308,619.8 | 475,120.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 543.4 | 197.3 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 448.8 | 162.9 | 2.76× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,508.0 | 547.0 | 2.76× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 552.7 | 200.4 | 2.76× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,163.2 | 784.2 | 2.76× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,587.5 | 937.5 | 2.76× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,328.2 | 43,197.0 | 2.76× faster |
| invert | 3 elements | 180.3 | 65.2 | 2.77× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 433.6 | 156.6 | 2.77× faster |
| bitwise not | 3 elements | 180.7 | 65.3 | 2.77× faster |
| bitwise invert | 3 elements | 181.2 | 65.5 | 2.77× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,757.3 | 634.2 | 2.77× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,575.0 | 929.2 | 2.77× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,058.5 | 742.8 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 546.5 | 196.9 | 2.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,694.5 | 969.9 | 2.78× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,720.0 | 619.0 | 2.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,278.5 | 460.0 | 2.78× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,137.2 | 767.5 | 2.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 419.9 | 150.8 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| integer negative | 3 elements, int64 | 181.7 | 65.2 | 2.79× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,612.5 | 937.5 | 2.79× faster |
| integer absolute | 3 elements, int64 | 181.5 | 65.1 | 2.79× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 90,200.0 | 32,333.3 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 445.7 | 159.8 | 2.79× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 3,747.6 | 1,342.9 | 2.79× faster |
| add | 3 elements | 200.4 | 71.8 | 2.79× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,167.7 | 418.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,707.4 | 968.8 | 2.79× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 170.3 | 60.9 | 2.79× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,698.0 | 2,754.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 423.0 | 151.2 | 2.80× faster |
| multiply | 3 elements | 201.8 | 72.1 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 13,528.0 | 4,827.5 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 417.2 | 148.8 | 2.80× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 116,734.0 | 41,622.7 | 2.80× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,385.7 | 4,057.1 | 2.81× faster |
| logical and | 3 elements | 204.8 | 73.0 | 2.81× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 386.0 | 137.5 | 2.81× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 274,340.0 | 97,660.0 | 2.81× faster |
| integer subtract | 3 elements, int64 | 199.2 | 70.9 | 2.81× faster |
| right shift | 3 elements | 199.7 | 71.0 | 2.81× faster |
| logical or | 3 elements | 204.7 | 72.7 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 423.4 | 150.4 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 649,200.0 | 230,320.0 | 2.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,366.2 | 484.6 | 2.82× faster |
| subtract | 3 elements | 203.9 | 72.3 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 427.3 | 151.6 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 429.7 | 152.3 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 585.2 | 207.4 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 23,533.3 | 8,333.3 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 184.7 | 65.4 | 2.82× faster |
| bitwise xor | 3 elements | 200.6 | 71.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.0 | 195.3 | 2.83× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 1,463.2 | 517.5 | 2.83× faster |
| integer multiply | 3 elements, int64 | 198.8 | 70.3 | 2.83× faster |
| transpose | 16 × 64 | 234.7 | 83.0 | 2.83× faster |
| Arguments: reshape copy | 8 × 3, float64 | 500.0 | 176.7 | 2.83× faster |
| around | 1,024 elements | 646.5 | 228.5 | 2.83× faster |
| logical xor | 3 elements | 203.0 | 71.7 | 2.83× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,674.0 | 591.0 | 2.83× faster |
| left shift | 3 elements | 202.6 | 71.5 | 2.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,328.1 | 821.1 | 2.84× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,862.2 | 94,096.3 | 2.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 268,127.7 | 94,511.2 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 423.4 | 149.2 | 2.84× faster |
| bool | scalar 1,024 | 153.2 | 54.0 | 2.84× faster |
| maximum | 3 elements | 203.0 | 71.5 | 2.84× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,217.5 | 780.7 | 2.84× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 39,918.5 | 14,043.7 | 2.84× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,086.0 | 733.3 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,609.8 | 565.8 | 2.85× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,261.4 | 794.7 | 2.85× faster |
| negative | 3 elements | 186.1 | 65.4 | 2.85× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,544.0 | 542.0 | 2.85× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,612.5 | 916.7 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 432.0 | 151.6 | 2.85× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,625.0 | 920.8 | 2.85× faster |
| around.decimals | 3 elements | 1,173.8 | 411.5 | 2.85× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 447.3 | 156.6 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 1,091.5 | 382.0 | 2.86× faster |
| absolute | 3 elements | 186.6 | 65.3 | 2.86× faster |
| 2D vector absolute value | pre-existing rows | 184.8 | 64.6 | 2.86× faster |
| abs | 3 elements | 186.4 | 65.1 | 2.86× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,374.5 | 1,527.5 | 2.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 438.7 | 153.1 | 2.86× faster |
| round.decimals | 3 elements | 1,164.8 | 406.2 | 2.87× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,645.5 | 4,754.5 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 350.0 | 121.9 | 2.87× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,153.2 | 749.3 | 2.87× faster |
| diff | 1,024 elements | 1,151.0 | 400.5 | 2.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.87× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,587.5 | 900.0 | 2.87× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,324.6 | 460.0 | 2.88× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 640.2 | 222.2 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 1,906.3 | 661.7 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 568.4 | 197.3 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 980.0 | 340.0 | 2.88× faster |
| squared distance | 1,024 elements | 1,053.6 | 365.5 | 2.88× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,608.3 | 904.2 | 2.88× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,745.5 | 4,763.6 | 2.89× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,308.3 | 1,491.8 | 2.89× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,310.8 | 453.8 | 2.89× faster |
| Arguments: searchsorted right | 512 elements | 520.0 | 180.0 | 2.89× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 84,266.7 | 29,166.3 | 2.89× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,012.0 | 1,388.5 | 2.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 554.3 | 191.8 | 2.89× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 275,320.0 | 95,220.0 | 2.89× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 83,866.7 | 28,999.7 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 550.4 | 190.2 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 427.3 | 147.7 | 2.89× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,037.5 | 358.3 | 2.90× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 4,720.0 | 1,630.0 | 2.90× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,536.0 | 530.0 | 2.90× faster |
| squeeze | 1 × 3 | 173.3 | 59.7 | 2.90× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,047.5 | 360.7 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 418.8 | 144.1 | 2.91× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 17,620.7 | 6,063.3 | 2.91× faster |
| Output reuse: hypot | 8 × 3, float64 | 423.0 | 145.5 | 2.91× faster |
| atleast 2d | 3 elements | 274.8 | 94.5 | 2.91× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 626.3 | 215.3 | 2.91× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,633.6 | 904.7 | 2.91× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,295.5 | 445.0 | 2.91× faster |
| Output reuse: fabs | 8 × 3, float64 | 214.0 | 73.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,666.8 | 915.6 | 2.91× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,334.3 | 1,487.5 | 2.91× faster |
| Arguments: diag offset | 512 × 3, float64 | 510.0 | 175.0 | 2.91× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 7,219.0 | 2,476.2 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 445.3 | 152.7 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 419.1 | 143.8 | 2.92× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 530.2 | 181.7 | 2.92× faster |
| Array method: prod | 3 elements | 359.0 | 123.0 | 2.92× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 289.7 | 99.3 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 439.1 | 150.4 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| divmod | 3 elements | 478.9 | 163.8 | 2.92× faster |
| round | 1,024 elements | 641.7 | 219.4 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,689.1 | 919.1 | 2.93× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,300.0 | 786.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,685.5 | 916.8 | 2.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 3,376.2 | 1,152.4 | 2.93× faster |
| intp | scalar 3 | 156.7 | 53.5 | 2.93× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.6 | 190.6 | 2.93× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,071.9 | 707.0 | 2.93× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 71,533.3 | 24,400.0 | 2.93× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 272,819.8 | 93,020.0 | 2.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 3,395.2 | 1,157.1 | 2.93× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 17,741.3 | 6,045.0 | 2.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,341.5 | 456.9 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,666.8 | 908.2 | 2.94× faster |
| integer abs | 3 elements, int64 | 196.8 | 67.0 | 2.94× faster |
| arange | 1,024 elements | 499.1 | 169.8 | 2.94× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 478.9 | 162.9 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 578.5 | 196.5 | 2.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,322.0 | 1,467.5 | 2.95× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,166.7 | 2,433.3 | 2.95× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 835,680.0 | 283,640.0 | 2.95× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 18,137.5 | 6,150.0 | 2.95× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,190.8 | 742.2 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 596.5 | 202.0 | 2.95× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 17,987.5 | 6,087.5 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.0 | 3,350.0 | 2.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 3,350.0 | 2.96× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 28,400.0 | 9,600.0 | 2.96× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 9,257.1 | 3,128.6 | 2.96× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,373.7 | 801.8 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 440.6 | 148.8 | 2.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 23,600.0 | 7,966.7 | 2.96× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,721,519.6 | 581,060.0 | 2.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 3,428.6 | 1,157.1 | 2.96× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 477.3 | 160.9 | 2.97× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 553.9 | 186.7 | 2.97× faster |
| operator.divmod | 3 elements | 480.3 | 161.8 | 2.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 9,242.9 | 3,114.3 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,674.2 | 900.4 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 3,400.0 | 2.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 9,171.4 | 3,085.7 | 2.97× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 483.2 | 162.5 | 2.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 235.0 | 79.0 | 2.97× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 23,800.0 | 8,000.0 | 2.97× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,513.5 | 86,838.7 | 2.98× faster |
| bitwise and | 3 elements | 210.9 | 70.8 | 2.98× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,153.7 | 86,698.5 | 2.98× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,687.7 | 566.7 | 2.98× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 452.8 | 152.0 | 2.98× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,061.0 | 1,363.0 | 2.98× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,009.0 | 1,345.5 | 2.98× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 23,912.5 | 8,025.0 | 2.98× faster |
| bitwise or | 3 elements | 211.7 | 71.0 | 2.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 834.5 | 279.8 | 2.98× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 84,900.0 | 28,433.3 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 425.8 | 142.6 | 2.99× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,687.7 | 564.9 | 2.99× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,201.8 | 736.8 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,686.7 | 898.8 | 2.99× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,616.5 | 2,548.0 | 2.99× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,545,239.6 | 516,739.8 | 2.99× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 84,533.3 | 28,266.7 | 2.99× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,113.5 | 372.2 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 425.4 | 142.2 | 2.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,140.0 | 1,383.8 | 2.99× faster |
| arange: integer step | 10,000 elements | 3,093.7 | 1,033.5 | 2.99× faster |
| transpose | 1 × 3 | 238.0 | 79.5 | 2.99× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 786.5 | 262.2 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| Arguments: eye dtype | 512 × 3, int64 | 750.0 | 250.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 452.3 | 150.8 | 3.00× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 23,800.0 | 7,933.3 | 3.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,000.0 | 3,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| bool | scalar 3 | 140.5 | 46.7 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 425.0 | 141.4 | 3.01× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 9,285.7 | 3,085.7 | 3.01× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,096.5 | 696.5 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 423.4 | 140.6 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 418.8 | 139.1 | 3.01× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,989.5 | 1,656.5 | 3.01× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,335.0 | 1,438.5 | 3.01× faster |
| logical xor | 1,024 elements | 769.9 | 255.4 | 3.01× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,342.0 | 85,692.5 | 3.01× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,445.6 | 810.5 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 460.9 | 152.7 | 3.02× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 272,860.0 | 90,400.0 | 3.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,569.0 | 85,650.2 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 365.6 | 121.1 | 3.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,346.8 | 1,439.0 | 3.02× faster |
| integer divmod | 3 elements, int64 | 458.0 | 151.5 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 431.3 | 142.6 | 3.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,128.0 | 1,364.7 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 485.5 | 160.5 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,048.3 | 1,338.2 | 3.03× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,652.5 | 1,537.5 | 3.03× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 560.5 | 185.2 | 3.03× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,278.0 | 1,412.8 | 3.03× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,121.5 | 1,360.3 | 3.03× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 72,533.3 | 23,933.3 | 3.03× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,375.7 | 453.8 | 3.03× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,323.8 | 1,425.7 | 3.03× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 10,628.6 | 3,500.0 | 3.04× faster |
| integer less equal | 3 elements, int64 | 202.9 | 66.8 | 3.04× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 53,400.0 | 17,566.7 | 3.04× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 189.3 | 62.2 | 3.04× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 53,333.3 | 17,533.3 | 3.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 17,887.5 | 5,874.9 | 3.04× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,713.0 | 1,547.0 | 3.05× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 127,977.5 | 41,999.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,050.0 | 3.05× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 17,925.0 | 5,875.0 | 3.05× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,313.0 | 1,412.7 | 3.05× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 469.9 | 153.9 | 3.05× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,682.5 | 1,531.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 435.2 | 142.2 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,100.0 | 3,300.0 | 3.06× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 216,240.0 | 70,620.0 | 3.06× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,136.0 | 42,164.5 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 70,400.0 | 22,966.7 | 3.07× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 218,579.8 | 71,280.0 | 3.07× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,200.0 | 3,000.0 | 3.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,200.0 | 3,000.0 | 3.07× faster |
| integer equal | 3 elements, int64 | 201.3 | 65.6 | 3.07× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 502.0 | 163.7 | 3.07× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,962.5 | 8,137.5 | 3.07× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 563.7 | 183.6 | 3.07× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 3,952.0 | 1,287.0 | 3.07× faster |
| diagonal | 1 × 3 | 372.5 | 121.3 | 3.07× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 457.8 | 148.8 | 3.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,976.6 | 966.0 | 3.08× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 271,971.7 | 88,257.2 | 3.08× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 10,742.9 | 3,485.7 | 3.08× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 497.3 | 161.3 | 3.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,250.0 | 3,000.0 | 3.08× faster |
| flip | 3 elements | 265.2 | 86.0 | 3.08× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 217,520.0 | 70,480.0 | 3.09× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,716,959.8 | 556,199.8 | 3.09× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 218,679.8 | 70,840.0 | 3.09× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,365.0 | 1,411.5 | 3.09× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,273.7 | 735.1 | 3.09× faster |
| integer less | 3 elements, int64 | 203.5 | 65.8 | 3.09× faster |
| less equal | 3 elements | 206.0 | 66.5 | 3.10× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,150.0 | 1,340.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,909.8 | 939.1 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,300.0 | 3,000.0 | 3.10× faster |
| interp.periodic | 1,024 elements | 26,861.8 | 8,664.5 | 3.10× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 24,700.0 | 7,966.7 | 3.10× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 270,709.7 | 87,271.2 | 3.10× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 605.9 | 195.3 | 3.10× faster |
| Output reuse: take | 8 × 3, float64 | 718.3 | 231.5 | 3.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,000.0 | 2,900.0 | 3.10× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,912.5 | 8,025.0 | 3.10× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,786.2 | 87,483.2 | 3.11× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,939.5 | 87,527.7 | 3.11× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,895.0 | 87,511.5 | 3.11× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 271,214.5 | 87,278.0 | 3.11× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 18,887.5 | 6,075.0 | 3.11× faster |
| integer not equal | 3 elements, int64 | 204.4 | 65.7 | 3.11× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 272,532.7 | 87,573.0 | 3.11× faster |
| array equal | 1,024 elements | 881.3 | 283.0 | 3.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 498.8 | 160.2 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 1,913.3 | 614.1 | 3.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 272,590.7 | 87,477.0 | 3.12× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 272,730.7 | 87,479.0 | 3.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 272,404.5 | 87,255.5 | 3.12× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 272,021.5 | 87,097.7 | 3.12× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 10,757.1 | 3,442.9 | 3.12× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,000.0 | 3,200.0 | 3.12× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,000.0 | 3,200.0 | 3.12× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 272,896.5 | 87,288.5 | 3.13× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.2 | 194.5 | 3.13× faster |
| integer greater | 3 elements, int64 | 205.3 | 65.6 | 3.13× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,981.8 | 1,590.9 | 3.13× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,357.1 | 1,390.5 | 3.13× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 877,060.0 | 279,740.0 | 3.14× faster |
| random.uniform | 1,024 elements | 4,426.7 | 1,411.8 | 3.14× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 86,300.0 | 27,500.0 | 3.14× faster |
| integer operator.negative | 3 elements, int64 | 192.5 | 61.3 | 3.14× faster |
| integer operator.positive | 3 elements, int64 | 193.6 | 61.7 | 3.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 490.6 | 156.3 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,987.5 | 951.2 | 3.14× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,070.5 | 1,295.7 | 3.14× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,315.8 | 736.8 | 3.14× faster |
| not equal | 3 elements | 206.4 | 65.7 | 3.14× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 250,720.2 | 79,653.3 | 3.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 471.1 | 149.6 | 3.15× faster |
| integer operator.add | 3 elements, int64 | 204.1 | 64.7 | 3.15× faster |
| integer greater equal | 3 elements, int64 | 206.8 | 65.5 | 3.16× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 392,159.8 | 124,220.0 | 3.16× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 42,365.2 | 13,419.0 | 3.16× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 850,433.3 | 269,366.7 | 3.16× faster |
| less | 3 elements | 206.8 | 65.5 | 3.16× faster |
| greater | 3 elements | 205.1 | 64.9 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 453.1 | 143.4 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 482.8 | 152.7 | 3.16× faster |
| vecdot | 1,024 elements | 724.8 | 229.2 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 500.8 | 158.2 | 3.17× faster |
| equal | 3 elements | 206.9 | 65.3 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,364.8 | 1,378.3 | 3.17× faster |
| integer operator.invert | 3 elements, int64 | 194.1 | 61.3 | 3.17× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,675.4 | 844.6 | 3.17× faster |
| integer operator.absolute | 3 elements, int64 | 196.0 | 61.8 | 3.17× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 18,675.0 | 5,887.5 | 3.17× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,027.7 | 1,269.8 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 474.6 | 149.6 | 3.17× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,945.5 | 1,554.5 | 3.18× faster |
| fliplr | 1,024 elements | 228.5 | 71.8 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 250,730.5 | 78,656.0 | 3.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 29,033.3 | 9,100.0 | 3.19× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,386.3 | 1,373.3 | 3.19× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,892.6 | 905.5 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,903.9 | 907.8 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,013.7 | 1,254.0 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 197.7 | 61.7 | 3.20× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,050.0 | 640.0 | 3.20× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 87,133.3 | 27,200.0 | 3.20× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 252,031.5 | 78,650.8 | 3.20× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,444.0 | 7,316.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 461.5 | 144.0 | 3.20× faster |
| int64 | scalar 1,024 | 160.2 | 50.0 | 3.21× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 2,692.3 | 840.0 | 3.21× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.5 | 188.3 | 3.21× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 803.0 | 250.5 | 3.21× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 877,799.7 | 273,700.0 | 3.21× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 500.0 | 155.9 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 564.1 | 175.8 | 3.21× faster |
| minimum | 3 elements | 224.5 | 69.9 | 3.21× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,018.0 | 1,250.7 | 3.21× faster |
| cumprod | 1,024 elements | 3,554.4 | 1,106.4 | 3.21× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,312.5 | 408.3 | 3.21× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 631.6 | 196.5 | 3.21× faster |
| greater equal | 3 elements | 209.6 | 65.2 | 3.22× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,076.2 | 1,266.7 | 3.22× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 252,563.5 | 78,442.0 | 3.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 532.0 | 165.2 | 3.22× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,316.7 | 408.3 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,580.0 | 2,040.0 | 3.23× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 455.5 | 141.0 | 3.23× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 27,366.7 | 8,466.7 | 3.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 492.6 | 152.3 | 3.23× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,510.0 | 467.0 | 3.23× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 500.4 | 154.7 | 3.23× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,193.0 | 368.7 | 3.24× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,269.0 | 392.0 | 3.24× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,675.4 | 517.5 | 3.24× faster |
| 2D vector unary plus | pre-existing rows | 196.3 | 60.6 | 3.24× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 28,387.0 | 8,767.0 | 3.24× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,200.0 | 4,072.7 | 3.24× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,028.5 | 625.8 | 3.24× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 186.7 | 3.24× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 484.0 | 149.2 | 3.24× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,380.0 | 733.5 | 3.24× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 509.8 | 157.0 | 3.25× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 550.5 | 169.5 | 3.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,550.0 | 4,170.0 | 3.25× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,465.0 | 1,374.0 | 3.25× faster |
| intp | scalar 1,024 | 162.5 | 50.0 | 3.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 603.1 | 185.5 | 3.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 475.4 | 146.1 | 3.25× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 28,582.5 | 8,783.5 | 3.25× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,644.6 | 812.3 | 3.26× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 27,366.7 | 8,400.0 | 3.26× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,630.0 | 500.0 | 3.26× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 848.5 | 260.3 | 3.26× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,313.3 | 709.2 | 3.26× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 890,166.3 | 272,866.3 | 3.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 504.7 | 154.7 | 3.26× faster |
| 2D vector component-wise division | pre-existing rows | 215.8 | 66.1 | 3.26× faster |
| 3D vector component-wise division | pre-existing rows | 216.5 | 66.3 | 3.26× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,066.5 | 1,245.2 | 3.27× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,030.0 | 1,233.5 | 3.27× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 475.0 | 145.3 | 3.27× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,930.0 | 1,507.5 | 3.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 84,266.7 | 25,766.7 | 3.27× faster |
| Array method: sum | 1,024 elements | 433.7 | 132.6 | 3.27× faster |
| integer operator.subtract | 3 elements, int64 | 215.8 | 65.9 | 3.27× faster |
| 2D vector subtraction | pre-existing rows | 216.9 | 66.3 | 3.27× faster |
| where | 3 elements | 406.4 | 124.0 | 3.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 531.3 | 162.1 | 3.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 85,533.0 | 26,100.0 | 3.28× faster |
| operator.right shift | 3 elements | 217.2 | 66.3 | 3.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,770.0 | 540.0 | 3.28× faster |
| Arguments: take wrap | 8 × 3, float64 | 506.5 | 154.5 | 3.28× faster |
| Contour: assign row | 40 × 2, float64 | 146.0 | 44.5 | 3.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 633.6 | 193.0 | 3.28× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 821.0 | 250.0 | 3.28× faster |
| 3D vector negation | pre-existing rows | 200.7 | 61.1 | 3.28× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,278.0 | 389.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 920.0 | 280.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| bincount | 3 elements | 249.8 | 76.0 | 3.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 536.7 | 163.3 | 3.29× faster |
| integer operator.multiply | 3 elements, int64 | 217.8 | 66.2 | 3.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 29,166.7 | 8,866.7 | 3.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 519.1 | 157.8 | 3.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 491.0 | 149.2 | 3.29× faster |
| integer operator.bitwise and | 3 elements, int64 | 214.8 | 65.3 | 3.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 502.7 | 152.7 | 3.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 513.3 | 155.9 | 3.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 11,528.6 | 3,500.0 | 3.29× faster |
| operator.left shift | 3 elements | 218.6 | 66.4 | 3.29× faster |
| Array method: all | 1,024 elements | 631.8 | 191.7 | 3.30× faster |
| unique: return index | 512 elements | 7,250.0 | 2,200.0 | 3.30× faster |
| 3D vector subtraction | pre-existing rows | 219.3 | 66.5 | 3.30× faster |
| operator.xor | 3 elements | 219.8 | 66.7 | 3.30× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 14,326.5 | 4,345.5 | 3.30× faster |
| 2D vector addition | pre-existing rows | 218.7 | 66.3 | 3.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 5,940.0 | 1,800.0 | 3.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 604.7 | 183.2 | 3.30× faster |
| 3D vector component-wise multiplication | pre-existing rows | 219.9 | 66.6 | 3.30× faster |
| 2D vector component-wise multiplication | pre-existing rows | 218.8 | 66.3 | 3.30× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 6,990.5 | 2,114.3 | 3.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 29,333.3 | 8,866.7 | 3.31× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,562,239.8 | 472,179.8 | 3.31× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,274.0 | 385.0 | 3.31× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 487.5 | 147.3 | 3.31× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 400,060.0 | 120,800.0 | 3.31× faster |
| 3D vector addition | pre-existing rows | 221.4 | 66.8 | 3.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,112.5 | 1,241.5 | 3.31× faster |
| hstack | 1,024 elements | 1,046.9 | 315.9 | 3.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 637.5 | 192.2 | 3.32× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 6,966.7 | 2,100.0 | 3.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 530.1 | 159.8 | 3.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,048.5 | 1,219.7 | 3.32× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,159.0 | 349.0 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 584.4 | 175.8 | 3.32× faster |
| diag | 32 elements | 779.0 | 234.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 473.0 | 141.8 | 3.34× faster |
| 2D vector negation | pre-existing rows | 200.0 | 59.9 | 3.34× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,345.5 | 1,302.0 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,598.5 | 778.5 | 3.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,163.8 | 947.5 | 3.34× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 240,620.0 | 72,060.0 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 18,575.0 | 5,562.5 | 3.34× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 11,600.0 | 3,471.4 | 3.34× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 811.0 | 242.5 | 3.34× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 500.0 | 149.5 | 3.34× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 538.3 | 160.9 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 2,846.2 | 850.8 | 3.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,061.2 | 1,212.7 | 3.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 516.8 | 154.3 | 3.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,101.5 | 1,223.5 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 17,575.0 | 5,237.5 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 700.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 700.0 | 3.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 478.9 | 142.6 | 3.36× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 507.8 | 151.2 | 3.36× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 51,866.7 | 15,433.3 | 3.36× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,347.4 | 698.2 | 3.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 546.5 | 162.5 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 17,700.0 | 5,262.5 | 3.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 505.9 | 150.4 | 3.36× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 53,033.3 | 15,766.7 | 3.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 503.5 | 149.6 | 3.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 625.8 | 185.9 | 3.37× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 242,200.0 | 71,940.0 | 3.37× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 11,845.5 | 3,518.1 | 3.37× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,118.5 | 1,223.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,210.0 | 359.0 | 3.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 53,400.0 | 15,833.3 | 3.37× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,758.5 | 521.2 | 3.37× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 75,600.0 | 22,400.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| fliplr | 3 elements | 220.3 | 65.3 | 3.38× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,320.5 | 76,819.0 | 3.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,057.1 | 3,571.4 | 3.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 480.1 | 142.2 | 3.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 507.8 | 150.4 | 3.38× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 775,360.0 | 229,600.0 | 3.38× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 805.5 | 238.5 | 3.38× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,812,139.6 | 536,340.0 | 3.38× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,625.0 | 7,287.5 | 3.38× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 78,133.3 | 23,100.0 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 556.2 | 164.5 | 3.38× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 3,914.3 | 1,157.1 | 3.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 626.6 | 185.2 | 3.38× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,283.3 | 379.2 | 3.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 650.0 | 3.38× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,065.8 | 905.8 | 3.38× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 51,000.0 | 15,066.7 | 3.38× faster |
| array equiv | 1,024 elements | 988.5 | 292.0 | 3.39× faster |
| rollaxis | 16 × 64 | 353.0 | 104.3 | 3.39× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 250,780.0 | 74,040.0 | 3.39× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 522.7 | 154.3 | 3.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 529.3 | 156.2 | 3.39× faster |
| trace | 1 × 3 | 572.5 | 169.0 | 3.39× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 509.8 | 150.4 | 3.39× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 534.0 | 157.4 | 3.39× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,109.5 | 2,095.2 | 3.39× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,636,559.4 | 1,071,319.8 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,265.2 | 667.2 | 3.40× faster |
| ix | 1,024 elements | 1,097.3 | 323.1 | 3.40× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,530.0 | 745.0 | 3.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 529.3 | 155.9 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 510.9 | 150.4 | 3.40× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 12,042.9 | 3,542.9 | 3.40× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,275.0 | 375.0 | 3.40× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 60,010.5 | 17,643.5 | 3.40× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 3,942.9 | 1,157.1 | 3.41× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,106.5 | 76,011.5 | 3.41× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,352.5 | 396.2 | 3.41× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 296.3 | 86.8 | 3.41× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 53,733.3 | 15,733.3 | 3.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 515.2 | 150.8 | 3.42× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 774,720.0 | 226,560.0 | 3.42× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 804.0 | 235.0 | 3.42× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,735.1 | 507.0 | 3.42× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 438.3 | 128.0 | 3.42× faster |
| Contour: column slice add | 40 × 2, float64 | 462.5 | 135.0 | 3.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,128.6 | 1,204.8 | 3.43× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,196.5 | 349.1 | 3.43× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,555.5 | 13,288.5 | 3.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| flip | 1,024 elements | 272.7 | 79.5 | 3.43× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,171.0 | 923.5 | 3.43× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,412.3 | 701.8 | 3.44× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,154.0 | 917.0 | 3.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 500.4 | 145.3 | 3.44× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,255.0 | 1,816.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 550.4 | 159.8 | 3.44× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,471.2 | 74,952.2 | 3.45× faster |
| random.rand | 3 elements | 347.5 | 100.8 | 3.45× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 87,733.3 | 25,433.3 | 3.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 630.9 | 182.8 | 3.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,133.7 | 75,000.0 | 3.46× faster |
| copy | 3 elements | 252.2 | 73.0 | 3.46× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,225.0 | 4,403.0 | 3.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 229.0 | 66.2 | 3.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 494.5 | 143.0 | 3.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 52,133.3 | 15,066.7 | 3.46× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,285.7 | 2,104.8 | 3.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 2,924.6 | 844.6 | 3.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 555.1 | 160.2 | 3.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 162.9 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,635.5 | 759.0 | 3.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 509.0 | 146.5 | 3.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 525.4 | 151.2 | 3.48× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,647.0 | 3,638.5 | 3.48× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 30,833.3 | 8,866.7 | 3.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 260,249.5 | 74,837.2 | 3.48× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 508.2 | 146.1 | 3.48× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 17,525.0 | 5,037.5 | 3.48× faster |
| Output reuse: logical not | 512 × 3, float64 | 742.0 | 213.2 | 3.48× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 530.1 | 152.3 | 3.48× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 495.3 | 142.2 | 3.48× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 1,974.7 | 566.7 | 3.48× faster |
| Output reuse: copysign | 8 × 3, float64 | 292.7 | 84.0 | 3.49× faster |
| Array protocol: iter | 3 int64 elements | 289.7 | 83.1 | 3.49× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 498.4 | 143.0 | 3.49× faster |
| broadcast arrays | 3 elements | 708.8 | 203.2 | 3.49× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,285.7 | 1,228.6 | 3.49× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 530.1 | 152.0 | 3.49× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,476.2 | 2,142.9 | 3.49× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 2,920.0 | 836.9 | 3.49× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 960.0 | 275.0 | 3.49× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 534.8 | 153.1 | 3.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,435.5 | 983.5 | 3.49× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 260,814.7 | 74,630.5 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 562.9 | 160.9 | 3.50× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,733.3 | 21,366.7 | 3.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,333.3 | 2,095.2 | 3.50× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 668.5 | 191.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,143.7 | 1,183.7 | 3.50× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,403.0 | 400.0 | 3.51× faster |
| rollaxis | 1 × 3 | 353.5 | 100.7 | 3.51× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,352.0 | 4,370.0 | 3.51× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,080.2 | 1,160.0 | 3.52× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,395.8 | 396.5 | 3.52× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,499.0 | 1,846.0 | 3.52× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,180.3 | 902.7 | 3.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 30,973.5 | 8,788.0 | 3.52× faster |
| dot | 1,024 elements | 639.4 | 181.4 | 3.53× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 29,733.3 | 8,433.3 | 3.53× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,472.7 | 3,536.4 | 3.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 431.2 | 122.3 | 3.53× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 78,333.3 | 22,200.0 | 3.53× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,400.0 | 2,095.2 | 3.53× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,456.0 | 412.0 | 3.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 6,923.8 | 1,957.1 | 3.54× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,254.5 | 3,463.6 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 650.0 | 3.54× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,409.0 | 398.0 | 3.54× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,775.0 | 1,348.5 | 3.54× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 12,400.0 | 3,500.0 | 3.54× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,129.7 | 883.2 | 3.54× faster |
| distance | 1,024 elements | 1,398.9 | 394.6 | 3.55× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,706.0 | 4,429.8 | 3.55× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,046.5 | 858.5 | 3.55× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 26,755.5 | 7,537.0 | 3.55× faster |
| Contour: add row in-place | 32 × 3, float64 | 463.5 | 130.5 | 3.55× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,090.5 | 307.0 | 3.55× faster |
| integer operator.less | 3 elements, int64 | 214.0 | 60.1 | 3.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,470.0 | 1,817.5 | 3.56× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,055.0 | 1,139.0 | 3.56× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 264,339.8 | 74,180.0 | 3.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 53,500.0 | 15,000.0 | 3.57× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,100.5 | 1,149.0 | 3.57× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 11,210.0 | 3,140.0 | 3.57× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 2,443.0 | 684.0 | 3.57× faster |
| Contour: flatnonzero sparse | 2,048 elements | 810.3 | 226.8 | 3.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,680.0 | 470.0 | 3.57× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 26,874.5 | 7,512.0 | 3.58× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,329.7 | 1,210.0 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 499.2 | 139.5 | 3.58× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 53,866.7 | 15,033.3 | 3.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,406.0 | 392.0 | 3.59× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,454.0 | 405.0 | 3.59× faster |
| integer operator.equal | 3 elements, int64 | 216.7 | 60.3 | 3.59× faster |
| ix | 3 elements | 1,085.9 | 302.3 | 3.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 18,737.5 | 5,212.5 | 3.59× faster |
| Contour: multiply row | 31 × 3, float64 | 503.5 | 140.0 | 3.60× faster |
| integer operator.less equal | 3 elements, int64 | 216.8 | 60.3 | 3.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 18,575.0 | 5,162.5 | 3.60× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 258,457.0 | 71,807.7 | 3.60× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,612.5 | 6,837.5 | 3.60× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 520.5 | 144.5 | 3.60× faster |
| integer operator.not equal | 3 elements, int64 | 216.9 | 60.2 | 3.60× faster |
| logical not | 1,024 elements | 596.6 | 165.6 | 3.60× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,028.0 | 562.7 | 3.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 18,662.5 | 5,175.0 | 3.61× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 880.0 | 244.0 | 3.61× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 2,992.8 | 829.5 | 3.61× faster |
| integer operator.greater | 3 elements, int64 | 217.5 | 60.3 | 3.61× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,247.6 | 1,176.2 | 3.61× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,045.8 | 843.0 | 3.61× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,040.7 | 53,424.2 | 3.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,350.0 | 650.0 | 3.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 54,600.0 | 15,100.0 | 3.62× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,737.5 | 6,837.5 | 3.62× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,562.5 | 6,787.5 | 3.62× faster |
| Output reuse: argmin | 8 × 3, float64 | 443.5 | 122.5 | 3.62× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,572.7 | 3,472.7 | 3.62× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,399.7 | 71,365.7 | 3.62× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,402.0 | 387.0 | 3.62× faster |
| vecdot | 3 elements | 361.5 | 99.8 | 3.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 556.6 | 153.5 | 3.63× faster |
| Output reuse: fmax | 8 × 3, float64 | 298.2 | 82.2 | 3.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 17,412.5 | 4,800.0 | 3.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,670.0 | 460.0 | 3.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 7,609.5 | 2,095.2 | 3.63× faster |
| integer operator.greater equal | 3 elements, int64 | 217.6 | 59.9 | 3.63× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,420.8 | 391.0 | 3.63× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,924.2 | 71,213.7 | 3.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 517.2 | 142.2 | 3.64× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 258,570.0 | 71,052.2 | 3.64× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 257,994.7 | 70,883.7 | 3.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 5,710.5 | 1,568.7 | 3.64× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,185.5 | 53,344.5 | 3.64× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,724.6 | 473.7 | 3.64× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 259,135.0 | 71,171.7 | 3.64× faster |
| vstack | 1,024 elements | 1,347.7 | 369.8 | 3.65× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,076.5 | 52,962.0 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 730.0 | 200.0 | 3.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 2,976.9 | 815.4 | 3.65× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,623.2 | 718.5 | 3.65× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 528.5 | 144.7 | 3.65× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,674.0 | 1,827.0 | 3.65× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,750.0 | 6,775.0 | 3.65× faster |
| Contour: add row in-place | 47 × 2, float64 | 469.5 | 128.5 | 3.65× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,313.2 | 52,893.3 | 3.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,853.1 | 507.0 | 3.65× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,700.0 | 3,472.7 | 3.66× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 346,260.0 | 94,660.0 | 3.66× faster |
| Output reuse: fmin | 8 × 3, float64 | 303.7 | 83.0 | 3.66× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 373,163.2 | 101,909.2 | 3.66× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,715.8 | 468.4 | 3.66× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,407.0 | 384.0 | 3.66× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,166.0 | 863.5 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 515.6 | 140.6 | 3.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 25,037.5 | 6,825.0 | 3.67× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,912.5 | 6,787.5 | 3.67× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,085.5 | 840.5 | 3.67× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 78,966.7 | 21,500.0 | 3.67× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 12,366.7 | 3,366.7 | 3.67× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 866.0 | 235.8 | 3.67× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 77,300.0 | 21,033.3 | 3.68× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 2,687.7 | 730.8 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 553.9 | 150.4 | 3.68× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 48,055.0 | 13,046.8 | 3.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 950.0 | 3.68× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 360.2 | 97.7 | 3.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 435.5 | 118.0 | 3.69× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,329.0 | 360.0 | 3.69× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,012.5 | 6,775.0 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 489.1 | 132.4 | 3.69× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 357.8 | 96.9 | 3.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,148.8 | 852.0 | 3.70× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,292.0 | 349.5 | 3.70× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,427.0 | 386.0 | 3.70× faster |
| Contour: add row in-place | 40 × 2, float64 | 458.5 | 124.0 | 3.70× faster |
| trace | 32 × 32 | 605.0 | 163.5 | 3.70× faster |
| Output reuse: minimum | 8 × 3, float64 | 348.0 | 94.0 | 3.70× faster |
| nonzero | 1,024 elements | 1,916.2 | 517.0 | 3.71× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 55,600.0 | 15,000.0 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 491.0 | 132.4 | 3.71× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 2,902.2 | 782.3 | 3.71× faster |
| Output reuse: maximum | 8 × 3, float64 | 349.2 | 94.0 | 3.72× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,490.0 | 401.0 | 3.72× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 25,325.0 | 6,812.5 | 3.72× faster |
| Contour: add row in-place | 36 × 2, float64 | 450.0 | 121.0 | 3.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 588.7 | 158.2 | 3.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,835.2 | 493.0 | 3.72× faster |
| Contour: multiply row | 36 × 2, float64 | 504.5 | 135.5 | 3.72× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,784.0 | 1,016.0 | 3.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 569.1 | 152.7 | 3.73× faster |
| Output reuse: prod | 512 × 3, float64 | 3,560.3 | 954.8 | 3.73× faster |
| Arguments: full like array fill | 8 × 3, float64 | 457.8 | 122.7 | 3.73× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,615.7 | 969.0 | 3.73× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 2,721.5 | 729.2 | 3.73× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,037.5 | 5,100.0 | 3.73× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 18,737.5 | 5,012.5 | 3.74× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 530.1 | 141.8 | 3.74× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,580,239.8 | 422,140.0 | 3.74× faster |
| Output reuse: add | 8 × 3, float64 | 296.7 | 79.2 | 3.74× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 363.3 | 96.9 | 3.75× faster |
| Contour: add row in-place | 31 × 3, float64 | 482.0 | 128.5 | 3.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 536.3 | 143.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 511.7 | 136.3 | 3.75× faster |
| Output reuse: all | 512 × 3, float64 | 4,340.3 | 1,156.0 | 3.75× faster |
| broadcast arrays | 1,024 elements | 719.2 | 191.2 | 3.76× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,197.7 | 849.7 | 3.76× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 275,688.2 | 73,256.2 | 3.76× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,495.0 | 397.0 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 1,857.0 | 493.0 | 3.77× faster |
| Output reuse: floor divide | 8 × 3, float64 | 449.5 | 119.3 | 3.77× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,975.0 | 6,625.0 | 3.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,732.3 | 724.6 | 3.77× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,450.2 | 384.2 | 3.77× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,091.5 | 819.0 | 3.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,880.5 | 498.0 | 3.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,066.0 | 812.0 | 3.78× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,351.0 | 357.7 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1,962.5 | 518.4 | 3.79× faster |
| Output reuse: any | 512 × 3, float64 | 4,341.5 | 1,146.5 | 3.79× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,780.0 | 470.0 | 3.79× faster |
| int64 | scalar 3 | 169.5 | 44.7 | 3.79× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,404.8 | 1,161.9 | 3.79× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 361.7 | 95.3 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,018.7 | 268.4 | 3.80× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,120.2 | 295.0 | 3.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 368.0 | 96.9 | 3.80× faster |
| Contour: multiply row | 40 × 2, float64 | 518.5 | 136.5 | 3.80× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 625.3 | 164.0 | 3.81× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,089.7 | 809.5 | 3.82× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,931.5 | 506.0 | 3.82× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,585.0 | 415.0 | 3.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.0 | 450.0 | 3.82× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,181.7 | 832.0 | 3.82× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 2,924.6 | 764.6 | 3.82× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1,895.3 | 495.3 | 3.83× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 1,959.5 | 512.0 | 3.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: divide | 8 × 3, float64 | 304.7 | 79.5 | 3.83× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 14,353.0 | 3,741.5 | 3.84× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,502.5 | 391.5 | 3.84× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,923.5 | 3,615.5 | 3.85× faster |
| 2D vector cross product | pre-existing rows | 245.5 | 63.7 | 3.85× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,067.0 | 536.5 | 3.85× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,054.7 | 533.0 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 541.0 | 140.2 | 3.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 1,890.2 | 489.8 | 3.86× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 314,360.2 | 81,397.0 | 3.86× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 2,927.7 | 756.9 | 3.87× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,132.5 | 1,582.0 | 3.88× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 364.1 | 93.7 | 3.88× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 659.0 | 169.5 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,235.9 | 1,088.7 | 3.89× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 1,836.0 | 471.2 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 488.7 | 125.4 | 3.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,178.3 | 815.5 | 3.90× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,024.8 | 775.3 | 3.90× faster |
| diag | 3 elements | 629.5 | 161.2 | 3.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,335.0 | 1,110.0 | 3.91× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 399,189.5 | 102,105.7 | 3.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,036.2 | 776.2 | 3.91× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 492.2 | 125.8 | 3.91× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,134.3 | 800.7 | 3.91× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 611.0 | 156.0 | 3.92× faster |
| Contour: multiply row | 32 × 3, float64 | 546.5 | 139.5 | 3.92× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,968.5 | 30,607.2 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 429.4 | 109.5 | 3.92× faster |
| Arguments: interp boundaries | 8 elements | 771.8 | 196.7 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,743.7 | 954.3 | 3.92× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 550.8 | 140.2 | 3.93× faster |
| Arguments: full dtype | 8 × 3, int64 | 475.2 | 121.0 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 489.5 | 124.6 | 3.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 52,766.7 | 13,433.3 | 3.93× faster |
| Output reuse: subtract | 8 × 3, float64 | 314.2 | 80.0 | 3.93× faster |
| Contour: add row in-place | 48 × 2, float64 | 505.0 | 128.5 | 3.93× faster |
| Arguments: diff order axis | 8 × 3, float64 | 1,839.8 | 467.7 | 3.93× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,401.5 | 5,187.0 | 3.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 7,252.4 | 1,842.9 | 3.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 2,986.1 | 758.5 | 3.94× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,444.2 | 30,587.0 | 3.94× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,434.2 | 872.0 | 3.94× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 349.0 | 88.5 | 3.94× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,025.7 | 767.0 | 3.94× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,220,999.6 | 562,520.0 | 3.95× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,501.0 | 380.0 | 3.95× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,823.3 | 967.8 | 3.95× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 620.5 | 157.0 | 3.95× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,036.5 | 768.2 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 446.9 | 113.1 | 3.95× faster |
| Arguments: diag offset | 8 × 3, float64 | 504.0 | 127.5 | 3.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,150.0 | 1,300.0 | 3.96× faster |
| repeat | 1,024 elements | 1,484.8 | 374.7 | 3.96× faster |
| Contour: multiply row | 47 × 2, float64 | 557.0 | 140.5 | 3.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 639.8 | 161.3 | 3.97× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,425.0 | 359.0 | 3.97× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,051.3 | 768.5 | 3.97× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,207,019.6 | 555,579.8 | 3.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 490.6 | 123.4 | 3.97× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,455.0 | 366.0 | 3.98× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 1,970.3 | 495.3 | 3.98× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,076.5 | 773.0 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 432.2 | 108.6 | 3.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,110.0 | 530.0 | 3.98× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 240,438.2 | 60,365.5 | 3.98× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,984.2 | 748.7 | 3.99× faster |
| Contour: multiply row | 48 × 2, float64 | 560.0 | 140.5 | 3.99× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,096,139.8 | 274,340.0 | 4.00× faster |
| flatnonzero | 1,024 elements | 2,132.5 | 533.5 | 4.00× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,088,539.8 | 272,140.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| unique: return counts | 512 elements | 5,680.0 | 1,420.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,045.0 | 1,010.0 | 4.00× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 12,511.2 | 3,123.9 | 4.00× faster |
| normalize | 1,024 elements | 1,484.3 | 370.5 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 435.5 | 108.6 | 4.01× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 25,125.0 | 6,262.5 | 4.01× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,735.0 | 1,180.0 | 4.01× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,268.4 | 315.8 | 4.02× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 2,898.5 | 721.5 | 4.02× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 2,893.8 | 720.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 480.5 | 119.5 | 4.02× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,194.0 | 297.0 | 4.02× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 683.5 | 170.0 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 447.8 | 111.3 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 9,705.0 | 2,410.0 | 4.03× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,440.5 | 357.5 | 4.03× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,402.0 | 1,588.5 | 4.03× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 240,911.0 | 59,719.7 | 4.03× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,416.0 | 351.0 | 4.03× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 678.0 | 168.0 | 4.04× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 12,634.2 | 3,130.0 | 4.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 298.0 | 73.7 | 4.04× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,063.0 | 758.0 | 4.04× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 241,024.7 | 59,620.2 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 461.3 | 114.1 | 4.04× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 24,680.0 | 6,100.0 | 4.05× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 637.5 | 157.5 | 4.05× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,722.0 | 425.0 | 4.05× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,025.7 | 499.7 | 4.05× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,018.2 | 47,853.5 | 4.05× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,839.7 | 453.5 | 4.06× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 1,997.3 | 492.2 | 4.06× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 1,884.2 | 464.2 | 4.06× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 692.5 | 170.5 | 4.06× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 2,806.7 | 691.0 | 4.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,314.3 | 1,800.0 | 4.06× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,618.2 | 3,100.0 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,479.5 | 47,743.5 | 4.07× faster |
| 2D vector addition | indexed row, tuple as left operand | 442.8 | 108.7 | 4.07× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,073.7 | 754.3 | 4.08× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 54,766.7 | 13,433.3 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 51,145.7 | 12,540.7 | 4.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,550.0 | 380.0 | 4.08× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,064.5 | 751.2 | 4.08× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 673.5 | 165.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 453.4 | 111.0 | 4.08× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,250.0 | 4,954.5 | 4.09× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,215.0 | 297.0 | 4.09× faster |
| Arguments: isclose atol | 512 × 3, float64 | 8,470.0 | 2,070.0 | 4.09× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,103.5 | 1,736.0 | 4.09× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 54,733.3 | 13,366.7 | 4.09× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 893.7 | 218.2 | 4.10× faster |
| flatnonzero | 3 elements | 574.8 | 140.2 | 4.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,500.0 | 3,050.0 | 4.10× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,151.2 | 47,353.5 | 4.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,674.2 | 407.0 | 4.11× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,452.0 | 353.0 | 4.11× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 2,838.2 | 690.0 | 4.11× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 55,400.0 | 13,466.7 | 4.11× faster |
| Output reuse: less equal | 8 × 3, float64 | 350.7 | 85.2 | 4.11× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 1,790.6 | 435.2 | 4.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,799.2 | 437.1 | 4.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,235.0 | 300.0 | 4.12× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 205,200.0 | 49,820.0 | 4.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 1,791.8 | 434.8 | 4.12× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 438.6 | 106.4 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,194.7 | 289.5 | 4.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,800.0 | 3,100.0 | 4.13× faster |
| interp.unordered | 3 elements | 476.0 | 115.3 | 4.13× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,794.5 | 434.4 | 4.13× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,314.0 | 44,840.5 | 4.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 615.2 | 148.8 | 4.13× faster |
| Output reuse: multiply | 8 × 3, float64 | 330.7 | 80.0 | 4.13× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 8,500.0 | 2,055.0 | 4.14× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,717.0 | 415.0 | 4.14× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,055.2 | 738.2 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 443.7 | 107.1 | 4.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,700.0 | 410.0 | 4.15× faster |
| squared length | 1,024 elements | 672.5 | 162.1 | 4.15× faster |
| Array method: min | 3 elements | 300.2 | 72.3 | 4.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,791.4 | 431.3 | 4.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,900.0 | 3,100.0 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 456.2 | 109.6 | 4.16× faster |
| Array method: sum | 3 elements | 287.4 | 69.0 | 4.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 2,400.0 | 4.17× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 980.0 | 235.0 | 4.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,081.7 | 738.7 | 4.17× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 1,979.5 | 474.5 | 4.17× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 192,744.0 | 46,165.2 | 4.18× faster |
| 2D vector addition | indexed row, tuple as right operand | 450.6 | 107.9 | 4.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 194,406.0 | 46,549.2 | 4.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,420.0 | 340.0 | 4.18× faster |
| array equal | 3 elements | 642.3 | 153.8 | 4.18× faster |
| integer divide | 1,024 elements, int64 | 1,010.3 | 241.8 | 4.18× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,201.7 | 46,203.2 | 4.18× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,811.0 | 46,328.2 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 640.6 | 153.1 | 4.18× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 611.0 | 146.0 | 4.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 1,885.5 | 450.4 | 4.19× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,133.2 | 44,452.7 | 4.19× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,438.1 | 1,776.2 | 4.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,835.9 | 438.3 | 4.19× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 194,243.0 | 46,354.5 | 4.19× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,358.7 | 46,137.7 | 4.19× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,982.5 | 711.3 | 4.19× faster |
| Array method: max | 3 elements | 297.9 | 71.0 | 4.20× faster |
| Output reuse: equal | 8 × 3, float64 | 299.0 | 71.3 | 4.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,856.6 | 442.2 | 4.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 1,886.3 | 449.2 | 4.20× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,971.0 | 707.5 | 4.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,600.0 | 3,000.0 | 4.20× faster |
| Output reuse: less | 8 × 3, float64 | 299.5 | 71.3 | 4.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,640.0 | 390.0 | 4.21× faster |
| 3D vector addition | indexed row, tuple as right operand | 466.2 | 110.8 | 4.21× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,220.5 | 527.8 | 4.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,100.0 | 2,400.0 | 4.21× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 15,074.5 | 3,582.0 | 4.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,725.7 | 46,001.2 | 4.21× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,622.5 | 45,969.2 | 4.21× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 3,475.0 | 825.0 | 4.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,657.1 | 1,814.3 | 4.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 37,204.5 | 8,811.0 | 4.22× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 6,961.0 | 1,648.5 | 4.22× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,542.9 | 1,785.7 | 4.22× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 2,995.3 | 708.8 | 4.23× faster |
| Output reuse: greater | 8 × 3, float64 | 354.0 | 83.8 | 4.23× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,156.0 | 746.5 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 459.5 | 108.7 | 4.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 1,871.1 | 442.2 | 4.23× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 113,920.0 | 26,920.0 | 4.23× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,052.7 | 248.8 | 4.23× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 242,878.2 | 57,383.8 | 4.23× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 37,253.0 | 8,800.0 | 4.23× faster |
| Output reuse: greater equal | 8 × 3, float64 | 353.5 | 83.5 | 4.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 787,379.8 | 185,699.8 | 4.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,962.0 | 698.5 | 4.24× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 193,262.5 | 45,571.5 | 4.24× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 5,797.3 | 1,366.0 | 4.24× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 632.5 | 149.0 | 4.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 638.7 | 150.4 | 4.25× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,909.8 | 449.5 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 2,400.0 | 4.25× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 38,180.0 | 8,980.0 | 4.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,510.0 | 355.0 | 4.25× faster |
| stack | 1,024 elements | 1,399.7 | 328.9 | 4.26× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 1,829.2 | 429.7 | 4.26× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 174,356.0 | 40,955.7 | 4.26× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 174,295.5 | 40,930.0 | 4.26× faster |
| cumsum | 1,024 elements | 3,604.0 | 846.3 | 4.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,912.0 | 683.8 | 4.26× faster |
| inner | 1,024 elements | 743.0 | 174.2 | 4.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,450.0 | 2,450.0 | 4.27× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,107.0 | 28,145.0 | 4.27× faster |
| matmul | 1,024 elements | 727.4 | 170.4 | 4.27× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,927.2 | 918.5 | 4.28× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,619.0 | 1,313.0 | 4.28× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,656.2 | 28,193.5 | 4.28× faster |
| logical and: int64 / float scalar first | 10,000 elements | 5,781.0 | 1,350.0 | 4.28× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,909.0 | 445.8 | 4.28× faster |
| eye | 32 × 32 | 823.7 | 192.3 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,000.0 | 1,400.0 | 4.29× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,056.3 | 712.7 | 4.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 2,400.0 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,300.0 | 2,400.0 | 4.29× faster |
| logical and: int64 / int scalar | 10,000 elements | 5,788.3 | 1,348.0 | 4.29× faster |
| zeros like: dtype=float | 8 elements | 580.0 | 135.0 | 4.30× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,543.0 | 359.0 | 4.30× faster |
| Arguments: ones dtype | 8 × 3, int64 | 453.8 | 105.5 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 635.2 | 147.7 | 4.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,898.0 | 440.6 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,307.7 | 43,015.2 | 4.31× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 402,855.0 | 93,459.7 | 4.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 820.0 | 190.0 | 4.32× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,476.2 | 43,130.7 | 4.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,935.2 | 447.3 | 4.33× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,684.7 | 27,891.7 | 4.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 185,484.0 | 42,844.5 | 4.33× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,283.7 | 27,781.8 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 780.0 | 180.0 | 4.33× faster |
| interp | 3 elements | 460.5 | 106.3 | 4.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 588.5 | 135.8 | 4.34× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 665.5 | 153.5 | 4.34× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,395.2 | 27,753.2 | 4.34× faster |
| integer true divide | 1,024 elements, int64 | 1,060.9 | 244.0 | 4.35× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 3,875.0 | 890.0 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,100.0 | 1,400.0 | 4.36× faster |
| zeros like: dtype=bool | 512 elements | 610.0 | 140.0 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,005.1 | 230.5 | 4.36× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 2,854.5 | 654.5 | 4.36× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 10,885.0 | 2,490.0 | 4.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 450.4 | 103.0 | 4.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,500.0 | 2,400.0 | 4.37× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,840.0 | 27,603.7 | 4.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 363.5 | 83.0 | 4.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,925.0 | 439.5 | 4.38× faster |
| zeros like: dtype=int | 8 elements | 570.0 | 130.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 650.0 | 4.38× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,090.5 | 704.2 | 4.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,098.3 | 250.3 | 4.39× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,403.7 | 319.7 | 4.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,118.7 | 2,759.4 | 4.39× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,003.2 | 683.5 | 4.39× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 5,862.5 | 1,334.0 | 4.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,670.0 | 380.0 | 4.39× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,964.8 | 673.5 | 4.40× faster |
| Arguments: eye dtype | 8 × 3, int64 | 592.5 | 134.5 | 4.41× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 3,637.5 | 825.0 | 4.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,124.2 | 2,746.5 | 4.41× faster |
| Arguments: full like dtype | 8 × 3, int64 | 577.5 | 130.8 | 4.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,128.1 | 2,745.3 | 4.42× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,918.0 | 660.5 | 4.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 603.3 | 136.5 | 4.42× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 5,828.7 | 1,318.0 | 4.42× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 1,949.6 | 440.6 | 4.42× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,997.5 | 677.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 9,570.0 | 2,160.0 | 4.43× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 5,704.0 | 1,287.0 | 4.43× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 5,871.0 | 1,324.5 | 4.43× faster |
| repeat | 3 elements | 498.0 | 112.2 | 4.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,923.0 | 433.2 | 4.44× faster |
| radians | 1,024 elements | 996.3 | 224.4 | 4.44× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,232.7 | 502.5 | 4.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,946.0 | 663.0 | 4.44× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 184,118.0 | 41,430.0 | 4.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 494.6 | 111.3 | 4.44× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,601.5 | 4,409.5 | 4.45× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,578.7 | 804.5 | 4.45× faster |
| Arguments: full like shape | 8 × 3, float64 | 615.0 | 138.2 | 4.45× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 184,526.5 | 41,464.8 | 4.45× faster |
| rad2deg | 1,024 elements | 998.2 | 224.2 | 4.45× faster |
| Arguments: index range | 512 × 3, float64 | 15,760.0 | 3,540.0 | 4.45× faster |
| outer | 1,024 elements | 5,902.5 | 1,325.3 | 4.45× faster |
| Arguments: searchsorted right | 8 elements | 484.7 | 108.8 | 4.46× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 632.3 | 141.7 | 4.46× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,269.5 | 4,991.8 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,800.0 | 1,300.0 | 4.46× faster |
| zeros like: dtype=bool | 8 elements | 580.0 | 130.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 183,466.2 | 41,115.2 | 4.46× faster |
| degrees | 1,024 elements | 997.8 | 223.5 | 4.46× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,337.2 | 2,314.7 | 4.47× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 184,245.7 | 41,253.5 | 4.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,500.0 | 2,350.0 | 4.47× faster |
| zeros like: dtype=float | 512 elements | 715.0 | 160.0 | 4.47× faster |
| logical and: int64 / int scalar first | 10,000 elements | 5,846.5 | 1,308.2 | 4.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,939.8 | 657.8 | 4.47× faster |
| logical and: int64 / float scalar | 10,000 elements | 5,793.0 | 1,296.0 | 4.47× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 2,845.5 | 636.4 | 4.47× faster |
| Arguments: allclose atol | 512 × 3, float64 | 9,620.0 | 2,150.0 | 4.47× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,965.6 | 2,673.4 | 4.48× faster |
| argsort | 3 elements, non-monotonic | 594.7 | 132.8 | 4.48× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,960.9 | 437.5 | 4.48× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 357.5 | 79.8 | 4.48× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,922.3 | 650.5 | 4.49× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,156.0 | 1,369.0 | 4.50× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,489.5 | 998.2 | 4.50× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 205,080.0 | 45,600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| zeros like: dtype=int | 512 elements | 720.0 | 160.0 | 4.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,957.8 | 2,655.5 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 340.4 | 75.6 | 4.51× faster |
| array | 1,024 elements | 16,195.0 | 3,592.6 | 4.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 661.7 | 146.5 | 4.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 11,989.5 | 2,651.6 | 4.52× faster |
| array equiv | 3 elements | 760.0 | 168.0 | 4.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,956.3 | 432.0 | 4.53× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,764.8 | 389.5 | 4.53× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,017.2 | 665.3 | 4.54× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 25,287.5 | 5,575.0 | 4.54× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 435.8 | 96.0 | 4.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,466.4 | 2,744.9 | 4.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,463.7 | 2,744.1 | 4.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,468.4 | 2,744.1 | 4.54× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,930.3 | 644.8 | 4.54× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,156.8 | 4,873.8 | 4.55× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,276.0 | 1,600.0 | 4.55× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 1,984.7 | 436.2 | 4.55× faster |
| Output reuse: left shift | 8 × 3, int64 | 366.3 | 80.5 | 4.55× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,428.0 | 24,488.5 | 4.55× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,879.5 | 632.5 | 4.55× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 1,916.7 | 420.8 | 4.55× faster |
| Arguments: argsort descending | 8 × 3, float64 | 913.3 | 200.5 | 4.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,933.2 | 641.0 | 4.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,092.9 | 238.7 | 4.58× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,901.3 | 633.5 | 4.58× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,653.5 | 4,285.5 | 4.59× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,882.0 | 40,520.5 | 4.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,234.7 | 40,524.7 | 4.60× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 185,671.5 | 40,351.5 | 4.60× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 1,933.0 | 419.7 | 4.61× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 203,740.0 | 44,240.0 | 4.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,270.0 | 710.0 | 4.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,301.7 | 40,441.5 | 4.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,848.0 | 400.8 | 4.61× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,296.5 | 40,166.3 | 4.61× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,933.5 | 635.2 | 4.62× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,831.6 | 396.5 | 4.62× faster |
| Arguments: index range | 8 × 3, float64 | 984.2 | 213.0 | 4.62× faster |
| take | 3 elements | 500.3 | 108.3 | 4.62× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 27,925.0 | 6,039.0 | 4.62× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,009.5 | 650.8 | 4.62× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 25,212.5 | 5,450.0 | 4.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 1,977.7 | 427.3 | 4.63× faster |
| inner | 3 elements | 374.0 | 80.7 | 4.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,089.8 | 451.2 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 4,795.7 | 1,034.0 | 4.64× faster |
| ptp | 3 elements | 1,061.0 | 228.5 | 4.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,232.4 | 480.5 | 4.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,224.6 | 477.7 | 4.66× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,507.0 | 966.7 | 4.66× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 112,835.0 | 24,197.5 | 4.66× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 27,593.0 | 5,917.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 373.7 | 80.0 | 4.67× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,575.4 | 978.9 | 4.67× faster |
| operator.matmul | 1,024 elements | 726.3 | 155.0 | 4.69× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,920.3 | 623.0 | 4.69× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,554.4 | 331.6 | 4.69× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 87,136.2 | 18,582.0 | 4.69× faster |
| column stack | 3 elements | 917.0 | 195.5 | 4.69× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 205,780.0 | 43,860.0 | 4.69× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,729.3 | 367.5 | 4.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,641.8 | 561.3 | 4.71× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 28,640.0 | 6,080.0 | 4.71× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 190,240.0 | 40,380.0 | 4.71× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 25,912.5 | 5,500.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,315.2 | 490.6 | 4.72× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 25,900.0 | 5,475.0 | 4.73× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,226.0 | 259.0 | 4.73× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 84,180.0 | 17,780.0 | 4.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,855.9 | 391.8 | 4.74× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 2,972.0 | 627.3 | 4.74× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,581.5 | 544.6 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 361.1 | 76.2 | 4.74× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 217,460.0 | 45,860.0 | 4.74× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 25,737.5 | 5,425.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,855.9 | 390.6 | 4.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,587.7 | 544.6 | 4.75× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 178,949.0 | 37,660.7 | 4.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,583.1 | 543.1 | 4.76× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 179,408.7 | 37,717.5 | 4.76× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,126.5 | 38,917.2 | 4.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,598.5 | 546.2 | 4.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,868.0 | 392.6 | 4.76× faster |
| diff | 3 elements | 975.8 | 205.0 | 4.76× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 17,437.5 | 3,662.5 | 4.76× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 186,456.0 | 39,121.0 | 4.77× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,666.2 | 38,944.7 | 4.77× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 185,910.2 | 38,971.8 | 4.77× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,269.0 | 266.0 | 4.77× faster |
| full | 3 elements | 371.0 | 77.8 | 4.77× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 186,264.0 | 39,001.8 | 4.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 378.7 | 79.2 | 4.78× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,371.9 | 914.0 | 4.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,062.1 | 430.9 | 4.79× faster |
| vstack | 3 elements | 975.3 | 203.8 | 4.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 2,647.7 | 552.3 | 4.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,873.8 | 390.6 | 4.80× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 1,956.0 | 407.8 | 4.80× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 185,467.2 | 38,630.5 | 4.80× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,633.3 | 963.2 | 4.81× faster |
| eye | 2 × 2 | 583.7 | 121.3 | 4.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,896.1 | 393.7 | 4.82× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,134.0 | 235.0 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 369.7 | 76.6 | 4.83× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 372.7 | 77.2 | 4.83× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,785.5 | 4,303.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,493.0 | 928.1 | 4.84× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,327.0 | 274.0 | 4.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,599.2 | 330.1 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 367.2 | 75.7 | 4.85× faster |
| 2D vector addition | existing row, tuple as left operand | 368.7 | 75.9 | 4.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,891.4 | 389.1 | 4.86× faster |
| Output reuse: right shift | 8 × 3, int64 | 390.3 | 80.3 | 4.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 17,875.0 | 3,675.0 | 4.86× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,920.0 | 394.3 | 4.87× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 1,887.5 | 387.5 | 4.87× faster |
| Arguments: index memoryview | 8 × 3, float64 | 515.3 | 105.7 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 386.0 | 79.1 | 4.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,887.1 | 386.7 | 4.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,394.9 | 490.6 | 4.88× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 743.5 | 152.0 | 4.89× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,899.2 | 388.3 | 4.89× faster |
| 3D vector addition | existing row, tuple as left operand | 385.4 | 78.8 | 4.89× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 1,433.3 | 293.0 | 4.89× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,043.5 | 35,743.5 | 4.90× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 178,934.0 | 36,532.0 | 4.90× faster |
| Contour: bound column add | 40 × 2, float64 | 272.0 | 55.5 | 4.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 369.9 | 75.4 | 4.90× faster |
| meshgrid | two 32-element vectors | 6,054.0 | 1,234.8 | 4.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 385.6 | 78.6 | 4.90× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 217,720.0 | 44,360.0 | 4.91× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,261,119.8 | 256,859.8 | 4.91× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,010.5 | 205.5 | 4.92× faster |
| Array method: any | 3 elements | 562.3 | 114.3 | 4.92× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 179,511.5 | 36,472.2 | 4.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| identity | 32 × 32 | 1,240.2 | 251.7 | 4.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,212.5 | 35,315.3 | 4.93× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,567.5 | 1,533.5 | 4.93× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 2,885.8 | 584.5 | 4.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 2,787.7 | 564.6 | 4.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,371.7 | 277.8 | 4.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 369.7 | 74.8 | 4.94× faster |
| Output reuse: radians | 512 × 3, float64 | 1,372.3 | 277.5 | 4.95× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,892.3 | 382.5 | 4.95× faster |
| vector norm: ord=2, axis=0 | 8 elements | 940.0 | 190.0 | 4.95× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,160.0 | 840.0 | 4.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 383.2 | 77.2 | 4.96× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,061.0 | 1,019.0 | 4.97× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,896.5 | 381.7 | 4.97× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,657.9 | 936.8 | 4.97× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,273.4 | 456.6 | 4.98× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,300.0 | 261.0 | 4.98× faster |
| interp.unordered | 1,024 elements | 32,657.3 | 6,554.0 | 4.98× faster |
| 2D vector addition | existing row, tuple as right operand | 374.2 | 75.1 | 4.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,945.7 | 389.8 | 4.99× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 230,920.0 | 46,240.0 | 4.99× faster |
| 3D vector addition | existing row, tuple as right operand | 388.7 | 77.8 | 4.99× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 6,928.6 | 1,385.7 | 5.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,000.0 | 2,000.0 | 5.00× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 25,437.5 | 5,087.5 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,216.3 | 643.2 | 5.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,168.8 | 433.6 | 5.00× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 420,060.0 | 83,959.8 | 5.00× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,210.0 | 241.0 | 5.02× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,973.8 | 393.0 | 5.02× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,552.6 | 905.3 | 5.03× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 29,524.5 | 5,870.7 | 5.03× faster |
| Arguments: flip axis | 512 × 3, float64 | 755.0 | 150.0 | 5.03× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,219.0 | 242.0 | 5.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,385.5 | 34,609.2 | 5.04× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 10,242.5 | 2,030.5 | 5.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,236.2 | 641.5 | 5.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 2,000.0 | 5.05× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,468.0 | 34,507.0 | 5.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,600.0 | 1,700.0 | 5.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,600.0 | 1,700.0 | 5.06× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,885.5 | 2,942.0 | 5.06× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,670.5 | 725.0 | 5.06× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 1,827.7 | 361.0 | 5.06× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 17,537.5 | 3,462.5 | 5.06× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,814.5 | 357.8 | 5.07× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,210.0 | 238.0 | 5.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,201.6 | 432.4 | 5.09× faster |
| moveaxis | 16 × 64 | 1,303.7 | 256.0 | 5.09× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,540.0 | 695.0 | 5.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,215.6 | 433.6 | 5.11× faster |
| full like | 3 elements | 458.8 | 89.8 | 5.11× faster |
| Arguments: sort axis | 512 × 3, float64 | 22,140.0 | 4,330.0 | 5.11× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 27,812.5 | 5,437.5 | 5.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,547.7 | 496.9 | 5.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,230.1 | 434.8 | 5.13× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,246.7 | 243.0 | 5.13× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 2,695.4 | 524.6 | 5.14× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,677.5 | 715.7 | 5.14× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 231,100.0 | 44,960.0 | 5.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,259.8 | 439.5 | 5.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,380.8 | 657.3 | 5.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,300.0 | 2,000.0 | 5.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 2,000.0 | 5.15× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,743.1 | 532.3 | 5.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,650.0 | 320.0 | 5.16× faster |
| isneginf | 1,024 elements | 933.5 | 180.8 | 5.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,239.1 | 432.8 | 5.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,800.0 | 1,700.0 | 5.18× faster |
| linspace: dtype=int64 | 512 samples | 3,160.0 | 610.0 | 5.18× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,025.5 | 583.2 | 5.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,258.2 | 435.2 | 5.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,285.9 | 439.8 | 5.20× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,290.5 | 633.0 | 5.20× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,472,419.6 | 475,460.0 | 5.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,302.3 | 442.2 | 5.21× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,471,179.6 | 474,580.0 | 5.21× faster |
| Output reuse: round | 8 × 3, float64 | 478.2 | 91.8 | 5.21× faster |
| remainder | 1,024 elements | 7,281.3 | 1,396.6 | 5.21× faster |
| mod | 1,024 elements | 7,282.0 | 1,395.3 | 5.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,208.0 | 423.0 | 5.22× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,064.9 | 970.2 | 5.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,313.3 | 443.0 | 5.22× faster |
| floor divide | 1,024 elements | 7,279.1 | 1,393.6 | 5.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 2,744.6 | 524.6 | 5.23× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 2,906.2 | 555.4 | 5.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,269.3 | 242.5 | 5.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,900.0 | 1,700.0 | 5.24× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,400.0 | 36,680.0 | 5.25× faster |
| deg2rad | 1,024 elements | 1,153.0 | 219.7 | 5.25× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,323.0 | 252.0 | 5.25× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,113.0 | 212.0 | 5.25× faster |
| indices | 32 × 32 | 2,007.0 | 381.8 | 5.26× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 44,711.5 | 8,502.0 | 5.26× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 12,270.3 | 2,331.3 | 5.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,364.5 | 638.8 | 5.27× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 2,709.2 | 513.8 | 5.27× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 574.7 | 109.0 | 5.27× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,865.3 | 353.5 | 5.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,610.0 | 305.0 | 5.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,548.0 | 33,063.5 | 5.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 12,247.3 | 2,319.1 | 5.28× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 113,108.2 | 21,409.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 52,866.7 | 10,000.0 | 5.29× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 191,840.0 | 36,280.0 | 5.29× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,252.4 | 1,371.4 | 5.29× faster |
| coplanar: integer points | 10,000 elements | 63,531.2 | 11,997.5 | 5.30× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,450.0 | 840.0 | 5.30× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 53,066.7 | 10,000.0 | 5.31× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 113,378.2 | 21,323.7 | 5.32× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,382.7 | 21,298.2 | 5.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,948.2 | 32,849.5 | 5.33× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 193,820.0 | 36,380.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,800.0 | 2,400.0 | 5.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,800.0 | 2,400.0 | 5.33× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,228,919.8 | 230,040.0 | 5.34× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 175,265.5 | 32,801.5 | 5.34× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 174,790.5 | 32,681.7 | 5.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,209.4 | 225.8 | 5.36× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,227,779.8 | 229,160.0 | 5.36× faster |
| argwhere | 1,024 elements | 2,593.6 | 483.7 | 5.36× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 12,244.1 | 2,281.3 | 5.37× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,746.2 | 32,541.5 | 5.37× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 114,710.5 | 21,357.0 | 5.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 175,291.5 | 32,607.3 | 5.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,620.0 | 300.0 | 5.40× faster |
| Arguments: unique options | 512 elements | 13,290.0 | 2,460.0 | 5.40× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,868.0 | 345.7 | 5.40× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,476.0 | 20,997.7 | 5.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,374.5 | 624.0 | 5.41× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,459.6 | 824.6 | 5.41× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,225.0 | 20,933.0 | 5.41× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 113,512.7 | 20,972.5 | 5.41× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,839.5 | 339.7 | 5.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,000.0 | 2,400.0 | 5.42× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,742.1 | 875.4 | 5.42× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 29,600.0 | 5,462.5 | 5.42× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 24,513.7 | 4,517.2 | 5.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 17,450.0 | 3,212.5 | 5.43× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 12,280.2 | 2,259.7 | 5.43× faster |
| all | 1,024 elements | 983.7 | 181.0 | 5.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,163.2 | 214.0 | 5.44× faster |
| Array method: any | 1,024 elements | 670.0 | 123.3 | 5.44× faster |
| Output reuse: stack | 8 × 3, float64 | 1,152.7 | 212.0 | 5.44× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,675.4 | 859.6 | 5.44× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,200.0 | 771.5 | 5.44× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,283.0 | 235.5 | 5.45× faster |
| searchsorted | 3 elements | 493.2 | 90.5 | 5.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,100.0 | 2,400.0 | 5.46× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 437,980.0 | 80,220.0 | 5.46× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 17,475.0 | 3,200.0 | 5.46× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 26,087.5 | 4,775.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 12,489.5 | 2,282.4 | 5.47× faster |
| moveaxis | 1 × 3 | 1,316.7 | 240.2 | 5.48× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,484.2 | 817.5 | 5.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,195.5 | 31,758.0 | 5.49× faster |
| Arguments: interp period | 512 elements | 9,270.0 | 1,690.0 | 5.49× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 12,204.3 | 2,224.6 | 5.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 12,539.8 | 2,285.5 | 5.49× faster |
| unique: return index, return counts, return inverse | 512 elements | 13,505.0 | 2,460.0 | 5.49× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,608.6 | 293.0 | 5.49× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,700.0 | 309.5 | 5.49× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 12,495.3 | 2,274.6 | 5.49× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 1,636.2 | 297.7 | 5.50× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,681.7 | 31,784.2 | 5.50× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,568.0 | 7,558.0 | 5.50× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,789.7 | 31,752.0 | 5.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,264.3 | 774.3 | 5.51× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 202,679.8 | 36,760.0 | 5.51× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 174,788.2 | 31,670.8 | 5.52× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 174,692.0 | 31,622.0 | 5.52× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,326.0 | 240.0 | 5.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 12,210.2 | 2,209.8 | 5.53× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 169,521.5 | 30,638.2 | 5.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 428.5 | 77.4 | 5.53× faster |
| Arguments: identity dtype | 8 × 8, int64 | 896.5 | 162.0 | 5.53× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 174,597.2 | 31,537.3 | 5.54× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,536.8 | 817.5 | 5.55× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 170,225.0 | 30,649.7 | 5.55× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,547.0 | 638.0 | 5.56× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,580.5 | 7,471.0 | 5.57× faster |
| Output reuse: floor divide | 512 × 3, float64 | 10,882.2 | 1,954.5 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,315.0 | 236.0 | 5.57× faster |
| Output reuse: remainder | 512 × 3, float64 | 10,922.0 | 1,958.5 | 5.58× faster |
| Arguments: argsort axis | 512 × 3, float64 | 25,005.0 | 4,480.0 | 5.58× faster |
| mean: empty rows | 576 elements | 3,254.0 | 580.8 | 5.60× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,617.5 | 822.8 | 5.61× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 4,890.0 | 870.0 | 5.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 6,719.0 | 1,195.2 | 5.62× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,386.8 | 246.5 | 5.63× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,621.1 | 821.1 | 5.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 1,912.9 | 339.8 | 5.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,403.0 | 604.3 | 5.63× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,211.0 | 215.0 | 5.63× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 201,760.0 | 35,820.0 | 5.63× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,410.0 | 250.0 | 5.64× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 6,723.8 | 1,190.5 | 5.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 6,733.3 | 1,190.5 | 5.66× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 6,733.3 | 1,190.5 | 5.66× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,100.0 | 900.0 | 5.67× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 268,383.5 | 47,338.0 | 5.67× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,743.0 | 660.0 | 5.67× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 2,946.2 | 518.5 | 5.68× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 170,115.0 | 29,918.8 | 5.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 18,212.5 | 3,200.0 | 5.69× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 169,514.0 | 29,781.2 | 5.69× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,055.0 | 711.0 | 5.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 51,233.3 | 8,966.7 | 5.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,000.0 | 1,400.0 | 5.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 1,400.0 | 5.71× faster |
| integer operator.matmul | 3 elements, int64 | 380.2 | 66.5 | 5.72× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 109,849.2 | 19,203.0 | 5.72× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,549.1 | 794.7 | 5.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 936.8 | 163.5 | 5.73× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,726.3 | 824.6 | 5.73× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,719.3 | 822.8 | 5.74× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,196.9 | 208.6 | 5.74× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 837,626.7 | 145,324.7 | 5.76× faster |
| around | 3 elements | 494.5 | 85.7 | 5.77× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,559.0 | 616.0 | 5.78× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,200.0 | 900.0 | 5.78× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 111,224.0 | 19,231.5 | 5.78× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 201,240.0 | 34,779.8 | 5.79× faster |
| Output reuse: mean | 512 × 3, float64 | 4,787.8 | 825.2 | 5.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 5,568.0 | 957.5 | 5.82× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,691.2 | 803.5 | 5.84× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,501.8 | 770.2 | 5.85× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 204,020.0 | 34,840.0 | 5.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,200.0 | 1,400.0 | 5.86× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 18,475.0 | 3,150.0 | 5.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,699.0 | 3,692.5 | 5.88× faster |
| cross | 1,024 × 3 | 12,658.5 | 2,152.0 | 5.88× faster |
| tile | 1,024 elements | 1,561.5 | 264.8 | 5.90× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 7,509.5 | 1,271.4 | 5.91× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,300.0 | 1,400.0 | 5.93× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 5,392.5 | 909.5 | 5.93× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,780.0 | 3,669.0 | 5.94× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 349.0 | 58.7 | 5.94× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,296.5 | 722.5 | 5.95× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 50,766.7 | 8,533.3 | 5.95× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 348.3 | 58.3 | 5.98× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,682.4 | 782.5 | 5.98× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 200,480.0 | 33,500.0 | 5.98× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,289.8 | 2,219.5 | 5.99× faster |
| isclose | 1,024 elements | 8,468.5 | 1,414.2 | 5.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,190.5 | 1,200.0 | 5.99× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 156,426.7 | 26,068.8 | 6.00× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 54,733.3 | 9,100.0 | 6.01× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,824.6 | 801.8 | 6.02× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,203.3 | 199.7 | 6.02× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 5,544.0 | 920.0 | 6.03× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,225.0 | 3,187.5 | 6.03× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,687.7 | 775.4 | 6.05× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,214.3 | 1,190.5 | 6.06× faster |
| Output reuse: sum | 512 × 3, float64 | 3,802.3 | 626.8 | 6.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 54,633.0 | 9,000.0 | 6.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 7,290.0 | 1,200.0 | 6.08× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,149.1 | 847.4 | 6.08× faster |
| broadcast to | 1,024 elements | 1,177.5 | 193.7 | 6.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 54,400.0 | 8,933.3 | 6.09× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,428.6 | 1,219.0 | 6.09× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,314.3 | 1,200.0 | 6.10× faster |
| ones like | 3 elements | 546.0 | 89.5 | 6.10× faster |
| integer divide | 3 elements, int64 | 456.6 | 74.7 | 6.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 850.0 | 6.12× faster |
| linalg.norm | 1,024 elements | 909.0 | 148.5 | 6.12× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,780.0 | 617.0 | 6.13× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,847.5 | 301.5 | 6.13× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,719.5 | 606.5 | 6.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,200.0 | 1,500.0 | 6.13× faster |
| Array method: mean | 1,024 elements | 1,161.3 | 189.3 | 6.14× faster |
| Output reuse: std | 512 × 3, float64 | 13,179.3 | 2,147.5 | 6.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 7,125.0 | 1,160.0 | 6.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 7,130.0 | 1,160.0 | 6.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,077.8 | 175.3 | 6.15× faster |
| unique: return index | 8 elements | 2,290.0 | 370.0 | 6.19× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,772.5 | 609.0 | 6.19× faster |
| identity | 2 × 2 | 836.3 | 134.5 | 6.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,215.0 | 2,125.0 | 6.22× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 5,793.0 | 931.5 | 6.22× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,582.5 | 736.8 | 6.22× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 946.0 | 152.0 | 6.22× faster |
| Output reuse: stack | 512 × 3, float64 | 4,217.0 | 677.3 | 6.23× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,279.7 | 205.5 | 6.23× faster |
| broadcast shapes | 1,024 elements | 717.7 | 115.2 | 6.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,305.0 | 2,135.0 | 6.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,405.0 | 4,075.0 | 6.23× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,409.5 | 1,185.7 | 6.25× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,440.0 | 230.0 | 6.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 1,500.0 | 6.27× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,205.0 | 4,335.0 | 6.28× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,650.0 | 900.0 | 6.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,653.5 | 263.3 | 6.28× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| outer | 3 elements | 851.8 | 135.5 | 6.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,215.2 | 193.0 | 6.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 17,025.0 | 2,700.0 | 6.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,200.0 | 1,300.0 | 6.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 17,050.0 | 2,700.0 | 6.31× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 17,050.0 | 2,700.0 | 6.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,348.0 | 2,905.0 | 6.32× faster |
| allclose | 1,024 elements | 9,353.5 | 1,480.8 | 6.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,355.0 | 2,110.0 | 6.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 1,500.0 | 6.33× faster |
| random.randint | 1,024 elements | 7,454.8 | 1,177.0 | 6.33× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 54,066.7 | 8,533.3 | 6.34× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 17,050.0 | 2,687.5 | 6.34× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 200,260.0 | 31,440.0 | 6.37× faster |
| hstack | 3 elements | 716.6 | 112.5 | 6.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 1,300.0 | 6.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,300.0 | 1,300.0 | 6.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,003.5 | 157.0 | 6.39× faster |
| integer true divide | 3 elements, int64 | 459.3 | 71.8 | 6.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| matmul | 3 elements | 378.0 | 59.0 | 6.41× faster |
| operator.matmul | 3 elements | 363.8 | 56.8 | 6.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,872.5 | 602.0 | 6.43× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,615.8 | 717.5 | 6.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,400.0 | 1,300.0 | 6.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 1,500.0 | 6.47× faster |
| broadcast shapes | 3 elements | 720.0 | 111.3 | 6.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 50,100.0 | 7,733.3 | 6.48× faster |
| logical and: int64 / float scalar | 576 elements | 850.8 | 131.3 | 6.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 50,166.3 | 7,733.3 | 6.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,661.3 | 255.9 | 6.49× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,055.0 | 470.0 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| ones | 3 elements | 449.0 | 69.0 | 6.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 50,133.3 | 7,700.0 | 6.51× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,014.0 | 155.5 | 6.52× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,518.0 | 232.5 | 6.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 50,066.7 | 7,666.7 | 6.53× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,270.5 | 2,338.0 | 6.53× faster |
| zeros like | 1,024 elements | 693.6 | 106.0 | 6.54× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,900.0 | 900.0 | 6.56× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,265.0 | 345.0 | 6.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,090.2 | 166.0 | 6.57× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 106,431.7 | 16,199.2 | 6.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 1,400.0 | 6.57× faster |
| broadcast to | 3 elements | 1,179.8 | 179.5 | 6.57× faster |
| isposinf | 1,024 elements | 1,190.7 | 181.0 | 6.58× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,428.2 | 217.0 | 6.58× faster |
| nanmax | 1,024 elements, finite/NaN | 1,509.7 | 227.7 | 6.63× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 106,231.5 | 16,004.7 | 6.64× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,602.0 | 691.5 | 6.66× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,565.0 | 3,990.0 | 6.66× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 961.2 | 144.2 | 6.66× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,180.2 | 476.7 | 6.67× faster |
| Output reuse: var | 512 × 3, float64 | 12,700.2 | 1,903.5 | 6.67× faster |
| linspace: dtype=bool | 512 samples | 2,805.0 | 420.0 | 6.68× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,210.0 | 630.0 | 6.68× faster |
| Output reuse: clip | 8 × 3, float64 | 1,095.3 | 163.2 | 6.71× faster |
| sum | 1,024 elements | 841.7 | 125.4 | 6.71× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,454.8 | 216.8 | 6.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,400.0 | 6.71× faster |
| logical and: int64 / float scalar first | 576 elements | 879.3 | 130.7 | 6.72× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,744.5 | 1,300.0 | 6.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 986.5 | 145.5 | 6.78× faster |
| Array method: all | 3 elements | 501.2 | 73.8 | 6.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,450.0 | 800.0 | 6.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,450.0 | 800.0 | 6.81× faster |
| nanmin | 1,024 elements, finite/NaN | 1,571.5 | 229.0 | 6.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 4,732.5 | 687.7 | 6.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,240.0 | 180.0 | 6.89× faster |
| Arguments: split axis | 512 × 3, float64 | 2,825.0 | 410.0 | 6.89× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 105,448.5 | 15,243.5 | 6.92× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,716.0 | 681.5 | 6.92× faster |
| cumsum | 3 elements | 749.7 | 108.3 | 6.93× faster |
| integer operator.true divide | 3 elements, int64 | 462.5 | 66.7 | 6.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 750.0 | 6.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 750.0 | 6.93× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,818.3 | 406.2 | 6.94× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,008.2 | 144.9 | 6.96× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,240.5 | 14,983.5 | 6.96× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 779.2 | 111.7 | 6.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 929.7 | 133.2 | 6.98× faster |
| logical and: int64 / int scalar first | 576 elements | 923.5 | 132.2 | 6.98× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,269.5 | 611.0 | 6.99× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,600.0 | 3,945.0 | 7.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,249.0 | 463.3 | 7.01× faster |
| Arguments: var correction | 512 × 3, float64 | 13,120.0 | 1,870.0 | 7.02× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,930.0 | 3,685.0 | 7.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,235.0 | 1,880.0 | 7.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,096.1 | 297.7 | 7.04× faster |
| logical and: int64 / int scalar | 576 elements | 919.3 | 130.5 | 7.04× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,105.0 | 1,860.0 | 7.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 989.1 | 140.2 | 7.05× faster |
| clip | 3 elements | 1,029.8 | 146.0 | 7.05× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,121.2 | 442.3 | 7.06× faster |
| expand dims | 1,024 elements | 837.5 | 118.5 | 7.07× faster |
| linspace: subnormal scalar endpoints | 512 samples | 2,970.0 | 420.0 | 7.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,358.5 | 192.0 | 7.08× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,073.5 | 575.5 | 7.08× faster |
| argmin | 3 elements | 534.5 | 75.5 | 7.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,027.3 | 144.9 | 7.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,340.2 | 188.2 | 7.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,700.0 | 800.0 | 7.13× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,400.0 | 3,975.0 | 7.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 28,770.0 | 4,025.0 | 7.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 2,645.0 | 370.0 | 7.15× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,193.5 | 585.5 | 7.16× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,589.0 | 501.0 | 7.16× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,093.4 | 152.3 | 7.18× faster |
| meshgrid | two 3-element vectors | 5,539.8 | 771.5 | 7.18× faster |
| round | 3 elements | 496.4 | 69.1 | 7.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,750.0 | 800.0 | 7.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 750.0 | 7.20× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,200.0 | 860.0 | 7.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 3,376.2 | 466.7 | 7.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 800.0 | 7.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,540.0 | 350.0 | 7.26× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,012.0 | 277.0 | 7.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,011.3 | 139.1 | 7.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,102.5 | 559.5 | 7.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 750.0 | 7.33× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 230,120.0 | 31,380.0 | 7.33× faster |
| random.uniform | 3 elements | 1,074.3 | 146.3 | 7.35× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,250.0 | 170.0 | 7.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,900.0 | 800.0 | 7.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,900.0 | 800.0 | 7.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,900.0 | 800.0 | 7.38× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 28,250.0 | 3,820.0 | 7.40× faster |
| Output reuse: prod | 8 × 3, float64 | 839.5 | 113.5 | 7.40× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,244.0 | 573.5 | 7.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,465.7 | 467.8 | 7.41× faster |
| 2D vector dot product | pre-existing rows | 277.0 | 37.3 | 7.42× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 974.8 | 131.2 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| Output reuse: any | 8 × 3, float64 | 932.3 | 125.2 | 7.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,110.9 | 148.8 | 7.46× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 221,700.0 | 29,700.0 | 7.46× faster |
| diagflat | 32 elements | 2,174.3 | 290.5 | 7.48× faster |
| Arguments: flip axis | 8 × 3, float64 | 783.0 | 104.5 | 7.49× faster |
| Output reuse: all | 8 × 3, float64 | 893.8 | 119.0 | 7.51× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,359.8 | 313.7 | 7.52× faster |
| linspace: dtype=int64 | 8 samples | 2,560.0 | 340.0 | 7.53× faster |
| 3D vector dot product | pre-existing rows | 282.2 | 37.4 | 7.54× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,675.2 | 14,022.0 | 7.54× faster |
| dot | 3 elements | 284.7 | 37.8 | 7.54× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 240.0 | 7.54× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,222.5 | 559.5 | 7.55× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 105,132.5 | 13,906.5 | 7.56× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,489.8 | 460.8 | 7.57× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,051.7 | 13,861.0 | 7.58× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,350.0 | 441.0 | 7.60× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,598.5 | 341.5 | 7.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,100.0 | 800.0 | 7.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,100.0 | 800.0 | 7.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,100.0 | 800.0 | 7.63× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,479.3 | 456.0 | 7.63× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 238,460.0 | 31,120.0 | 7.66× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 3,542.9 | 461.9 | 7.67× faster |
| isneginf | 3 elements | 641.3 | 83.5 | 7.68× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,420.0 | 3,305.0 | 7.69× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 105,153.0 | 13,662.5 | 7.70× faster |
| argmax | 3 elements | 546.8 | 71.0 | 7.70× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 237,740.0 | 30,840.0 | 7.71× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,624.7 | 13,700.0 | 7.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,575.4 | 333.8 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,400.0 | 700.0 | 7.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,400.0 | 700.0 | 7.71× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,251.2 | 162.0 | 7.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 750.0 | 7.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,800.0 | 750.0 | 7.73× faster |
| determinant | 3 × 3 | 1,077.7 | 139.3 | 7.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,200.0 | 800.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 864.2 | 111.5 | 7.75× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,877.7 | 13,641.5 | 7.76× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,116.5 | 142.5 | 7.84× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 31,534.5 | 4,024.0 | 7.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 700.0 | 7.86× faster |
| fabs | 1,024 elements | 1,805.2 | 229.5 | 7.87× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,640.7 | 462.2 | 7.88× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,454.8 | 437.7 | 7.89× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,075.8 | 769.5 | 7.90× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 60,764.5 | 7,689.5 | 7.90× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,201.3 | 152.0 | 7.90× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,065.0 | 3,285.0 | 7.93× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,838,299.8 | 230,900.0 | 7.96× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,449.8 | 431.5 | 7.99× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,700,779.6 | 462,779.8 | 8.00× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,010.8 | 501.2 | 8.00× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,665.5 | 453.5 | 8.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 1,940.0 | 240.0 | 8.08× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,317.3 | 654.0 | 8.13× faster |
| squared length | 3 elements | 319.0 | 39.2 | 8.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,700.0 | 700.0 | 8.14× faster |
| 3D vector squared length | pre-existing rows | 322.8 | 39.6 | 8.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,070.0 | 2,950.0 | 8.16× faster |
| Output reuse: amin | 8 × 3, float64 | 943.0 | 115.5 | 8.16× faster |
| mean function: out | 512 × 4 × 3, float64 | 25,800.0 | 3,140.0 | 8.22× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,458.8 | 177.5 | 8.22× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,095.0 | 2,925.0 | 8.24× faster |
| 2D vector squared length | pre-existing rows | 319.6 | 38.8 | 8.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,683.5 | 446.2 | 8.25× faster |
| array split | 1,024 elements | 3,153.2 | 382.0 | 8.25× faster |
| prod | 3 elements | 735.0 | 88.7 | 8.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 700.0 | 8.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,800.0 | 700.0 | 8.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 700.0 | 8.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 700.0 | 8.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,800.0 | 700.0 | 8.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,755.5 | 452.3 | 8.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| Output reuse: sum | 8 × 3, float64 | 1,014.5 | 121.5 | 8.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,011.5 | 480.0 | 8.36× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,430.2 | 649.0 | 8.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,420.0 | 2,910.0 | 8.39× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,264.8 | 150.5 | 8.40× faster |
| expand dims | 3 elements | 831.3 | 98.7 | 8.42× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,745.0 | 2,935.0 | 8.43× faster |
| stack | 3 elements | 1,012.7 | 119.8 | 8.45× faster |
| linspace: dtype=bool | 8 samples | 2,380.0 | 280.0 | 8.50× faster |
| Arguments: split axis | 8 × 3, float64 | 2,993.5 | 351.8 | 8.51× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 9,242.9 | 1,085.7 | 8.51× faster |
| linalg.det | 3 × 3 | 1,090.6 | 128.1 | 8.51× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,622.3 | 425.3 | 8.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 894.8 | 105.0 | 8.52× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,535.0 | 530.0 | 8.56× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,733.5 | 436.0 | 8.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,270.0 | 2,935.0 | 8.61× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,372.2 | 623.2 | 8.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 634.5 | 73.5 | 8.63× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,313.0 | 615.3 | 8.64× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,248.3 | 144.5 | 8.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,050.0 | 700.0 | 8.64× faster |
| Output reuse: logical xor | 8 × 3, float64 | 816.0 | 94.3 | 8.66× faster |
| Arguments: size axis | 512 × 3, float64 | 1,040.0 | 120.0 | 8.67× faster |
| zeros like | 3 elements | 509.8 | 58.8 | 8.67× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,319.7 | 152.3 | 8.67× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,460.0 | 2,930.0 | 8.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,345.0 | 2,915.0 | 8.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,435.2 | 164.5 | 8.72× faster |
| Output reuse: logical and | 8 × 3, float64 | 833.2 | 95.5 | 8.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,400.0 | 2,910.0 | 8.73× faster |
| Array method: mean | 3 elements | 1,042.5 | 119.0 | 8.76× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,459.5 | 165.5 | 8.82× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,934.8 | 446.0 | 8.82× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 5,170.0 | 585.0 | 8.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 10,595.0 | 1,190.0 | 8.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,300.0 | 2,835.0 | 8.92× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,875.0 | 2,775.0 | 8.96× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,445.0 | 2,725.0 | 8.97× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,254.0 | 138.8 | 9.04× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,939.8 | 435.8 | 9.04× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,368.2 | 703.5 | 9.05× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,044.2 | 115.0 | 9.08× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 36,827.5 | 4,054.0 | 9.08× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,550.0 | 2,700.0 | 9.09× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,671.5 | 183.0 | 9.13× faster |
| Arguments: tile reps | 8 × 3, float64 | 1,632.8 | 178.5 | 9.15× faster |
| split | 1,024 elements | 3,489.7 | 381.3 | 9.15× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,447.0 | 158.0 | 9.16× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,110.0 | 230.0 | 9.17× faster |
| linspace: endpoint=False | 512 samples | 2,250.0 | 245.0 | 9.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| cumprod | 3 elements | 660.8 | 71.8 | 9.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,210.0 | 240.0 | 9.21× faster |
| mean | 1,024 elements | 1,356.3 | 147.0 | 9.23× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,170,619.6 | 235,220.0 | 9.23× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,759.0 | 7,755.5 | 9.25× faster |
| split | 3 elements | 2,798.7 | 302.2 | 9.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 831.7 | 89.8 | 9.27× faster |
| indices | 2 × 2 | 1,370.7 | 147.2 | 9.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,537.0 | 272.2 | 9.32× faster |
| diagflat | 3 elements | 1,912.5 | 205.0 | 9.33× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,337,279.4 | 462,860.0 | 9.37× faster |
| Arguments: interp period | 8 elements | 4,674.5 | 497.0 | 9.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,140.0 | 2,565.0 | 9.41× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 23,533.3 | 2,500.0 | 9.41× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,280.0 | 240.0 | 9.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 2,712.0 | 283.5 | 9.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,115.0 | 220.0 | 9.61× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 9,757.1 | 1,014.3 | 9.62× faster |
| Output reuse: amax | 8 × 3, float64 | 963.0 | 100.0 | 9.63× faster |
| linspace: retstep=True | 512 samples | 2,415.0 | 250.0 | 9.66× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,397.0 | 144.5 | 9.67× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,873.3 | 607.3 | 9.67× faster |
| isposinf | 3 elements | 813.7 | 83.3 | 9.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,077.2 | 505.0 | 10.05× faster |
| interp.periodic | 3 elements | 4,404.5 | 437.0 | 10.08× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,798.2 | 177.2 | 10.15× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,256.0 | 9,833.5 | 10.20× faster |
| linspace: dtype=float64 | 512 samples | 2,550.0 | 250.0 | 10.20× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,636.2 | 9,785.0 | 10.28× faster |
| array split | 3 elements | 2,624.0 | 255.0 | 10.29× faster |
| linspace | 1,024 elements | 2,584.4 | 250.3 | 10.33× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 79,149.7 | 7,656.2 | 10.34× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 5,402.0 | 520.5 | 10.38× faster |
| roll | 1,024 elements | 3,118.7 | 299.7 | 10.40× faster |
| Output reuse: cumsum | 8 × 3, float64 | 942.7 | 90.0 | 10.48× faster |
| amax | 3 elements | 657.9 | 62.6 | 10.51× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,105.0 | 200.0 | 10.53× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,297.8 | 123.3 | 10.53× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 25,633.3 | 2,433.3 | 10.53× faster |
| amin | 3 elements | 682.8 | 64.6 | 10.57× faster |
| linspace: endpoint=False | 8 samples | 1,910.0 | 180.0 | 10.61× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,820.2 | 17,767.7 | 10.63× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,170.3 | 17,585.2 | 10.64× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,675.2 | 17,300.8 | 10.79× faster |
| squared distance | 3 elements | 517.2 | 47.9 | 10.79× faster |
| Output reuse: isposinf | 8 × 3, float64 | 795.5 | 73.5 | 10.82× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,589.7 | 17,215.2 | 10.90× faster |
| argwhere | 3 elements | 1,126.9 | 103.2 | 10.92× faster |
| linspace: retstep=True | 8 samples | 2,080.0 | 190.0 | 10.95× faster |
| sum | 3 elements | 696.5 | 63.1 | 11.03× faster |
| 3D vector squared distance | pre-existing rows | 533.1 | 48.1 | 11.09× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,013.3 | 451.8 | 11.10× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,010.8 | 451.5 | 11.10× faster |
| tile | 3 elements | 1,279.7 | 115.0 | 11.13× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,595.2 | 142.8 | 11.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 194,448.0 | 17,302.5 | 11.24× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 5,924.0 | 527.0 | 11.24× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,590.0 | 230.0 | 11.26× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 209,100.0 | 18,560.0 | 11.27× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,029.0 | 91.2 | 11.28× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 194,822.3 | 17,247.5 | 11.30× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 3,826.7 | 338.3 | 11.31× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 210,440.0 | 18,580.0 | 11.33× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,739.9 | 153.5 | 11.33× faster |
| any | 3 elements | 927.0 | 81.5 | 11.37× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 72,600.0 | 6,366.7 | 11.40× faster |
| Arguments: unique equal nan | 8 elements | 3,771.5 | 329.5 | 11.45× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 14,200.0 | 1,240.0 | 11.45× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 5,273.5 | 459.5 | 11.48× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,188.3 | 29,289.5 | 11.48× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,945.0 | 1,298.2 | 11.51× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,146.0 | 1,227.7 | 11.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,441.2 | 471.5 | 11.54× faster |
| linspace: dtype=float64 | 8 samples | 2,195.0 | 190.0 | 11.55× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 341,003.0 | 29,504.0 | 11.56× faster |
| nanmax | 3 elements, finite/NaN | 1,377.7 | 118.5 | 11.63× faster |
| 3D vector distance | pre-existing rows | 792.8 | 68.1 | 11.65× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,910.2 | 28,912.5 | 11.65× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 14,425.0 | 1,230.0 | 11.73× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,081.0 | 432.7 | 11.74× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 74,000.0 | 6,300.0 | 11.75× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 205,512.0 | 17,476.7 | 11.76× faster |
| 2D vector squared distance | pre-existing rows | 518.7 | 44.0 | 11.78× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 341,109.2 | 28,924.0 | 11.79× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 205,370.7 | 17,386.0 | 11.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 208,617.5 | 17,623.5 | 11.84× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,525.0 | 463.5 | 11.92× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 207,415.3 | 17,342.0 | 11.96× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,823.2 | 652.5 | 11.99× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,819.0 | 651.8 | 12.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 6,005.0 | 500.0 | 12.01× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 3,811.7 | 316.2 | 12.05× faster |
| roll | 3 elements | 2,776.5 | 228.8 | 12.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 6,733.3 | 552.4 | 12.19× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,700.0 | 630.0 | 12.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 5,739.0 | 467.0 | 12.29× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 6,723.8 | 542.9 | 12.39× faster |
| distance | 3 elements | 848.2 | 68.3 | 12.42× faster |
| linalg.norm | 3 elements | 572.6 | 46.0 | 12.46× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,725.0 | 620.0 | 12.46× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 217,709.5 | 17,407.7 | 12.51× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,043.2 | 83.3 | 12.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 215,965.7 | 17,197.5 | 12.56× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 220,828.7 | 17,490.5 | 12.63× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 220,353.7 | 17,424.5 | 12.65× faster |
| 3D vector length (norm) | pre-existing rows | 573.8 | 45.3 | 12.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 368,091.2 | 28,965.8 | 12.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 223,111.5 | 17,533.0 | 12.73× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,570.0 | 200.0 | 12.85× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 223,409.8 | 17,312.0 | 12.90× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 368,876.0 | 28,542.0 | 12.92× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 20,162.5 | 1,560.0 | 12.92× faster |
| sum | 16,384 values, packed bool | 7,781.5 | 597.8 | 13.02× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 241,760.0 | 18,540.0 | 13.04× faster |
| 2D vector length (norm) | pre-existing rows | 577.2 | 44.1 | 13.10× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 240,360.0 | 18,100.0 | 13.28× faster |
| Arguments: size axis | 8 × 3, float64 | 1,051.0 | 78.8 | 13.35× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 86,235.8 | 6,437.0 | 13.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 235,413.5 | 17,422.7 | 13.51× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,269.7 | 240.3 | 13.61× faster |
| any | 1,024 elements | 1,057.5 | 77.3 | 13.69× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 235,532.5 | 17,173.3 | 13.72× faster |
| 2D vector distance | pre-existing rows | 882.3 | 64.2 | 13.74× faster |
| nanmin | 3 elements, finite/NaN | 1,403.3 | 102.0 | 13.76× faster |
| normalize | 3 elements | 946.8 | 68.1 | 13.89× faster |
| isclose | 16 × 16, strided int64, broadcast column | 9,309.8 | 660.2 | 14.10× faster |
| unique: return index, return counts, return inverse | 8 elements | 6,635.0 | 470.0 | 14.12× faster |
| unique: return counts | 8 elements | 3,840.0 | 270.0 | 14.22× faster |
| 3D vector normalization | pre-existing rows | 956.9 | 67.1 | 14.26× faster |
| mean | 3 elements | 1,246.0 | 86.5 | 14.40× faster |
| Arguments: unique options | 8 elements | 6,464.5 | 444.5 | 14.54× faster |
| 2D vector normalization | pre-existing rows | 961.7 | 66.0 | 14.57× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 18,120.0 | 1,220.0 | 14.85× faster |
| unique: axis=0, return counts | 512 × 2 | 121,645.0 | 8,140.0 | 14.94× faster |
| Output reuse: amax | 512 × 3, float64 | 7,214.2 | 480.5 | 15.01× faster |
| Output reuse: amin | 512 × 3, float64 | 7,211.3 | 479.5 | 15.04× faster |
| all | 3 elements | 904.7 | 60.0 | 15.08× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 47,416.2 | 3,140.5 | 15.10× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,261.5 | 147.5 | 15.33× faster |
| Output reuse: mean | 8 × 3, float64 | 1,659.0 | 107.0 | 15.50× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,239.5 | 143.0 | 15.66× faster |
| unique: axis=0, return index | 512 × 2 | 128,260.0 | 8,105.0 | 15.82× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 51,720.0 | 3,240.0 | 15.96× faster |
| Output reuse: var | 8 × 3, float64 | 4,140.8 | 258.8 | 16.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 134,160.0 | 8,380.0 | 16.01× faster |
| var | 1,024 elements | 4,644.5 | 289.3 | 16.06× faster |
| sum | 128 values, packed bool | 1,127.0 | 69.5 | 16.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 17,012.5 | 1,037.5 | 16.40× faster |
| allclose | 16 × 16, strided float64, broadcast column | 10,197.2 | 618.0 | 16.50× faster |
| isclose | 16 × 16, strided float64, broadcast column | 9,108.7 | 551.7 | 16.51× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,505.0 | 150.0 | 16.70× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 17,125.0 | 1,025.0 | 16.71× faster |
| nansum | 1,024 elements, finite/NaN | 3,732.0 | 223.0 | 16.74× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,429.8 | 144.8 | 16.79× faster |
| Arguments: var correction | 8 × 3, float64 | 4,301.0 | 255.0 | 16.87× faster |
| Output reuse: std | 8 × 3, float64 | 4,428.0 | 256.3 | 17.28× faster |
| random.randint | 3 elements | 1,894.5 | 109.3 | 17.34× faster |
| std | 1,024 elements | 4,991.3 | 285.3 | 17.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,702.7 | 96.5 | 17.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 162,230.0 | 9,110.0 | 17.81× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 315,743.5 | 17,576.3 | 17.96× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,351.0 | 242.0 | 17.98× faster |
| linspace: array endpoints, axis=1 | 8 samples | 5,580.0 | 310.0 | 18.00× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 315,720.3 | 17,519.3 | 18.02× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 320,370.5 | 17,693.5 | 18.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 9,610.0 | 530.0 | 18.13× faster |
| Arguments: std correction | 8 × 3, float64 | 4,586.0 | 252.0 | 18.20× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 321,071.2 | 17,517.5 | 18.33× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 50,066.7 | 2,700.0 | 18.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 2,937.1 | 157.0 | 18.70× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,248.7 | 226.0 | 18.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 50,133.3 | 2,600.0 | 19.28× faster |
| coplanar: integer points | 576 elements | 14,662.7 | 757.8 | 19.35× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,615.8 | 237.0 | 19.48× faster |
| linspace | 3 elements | 2,010.8 | 103.2 | 19.48× faster |
| Array protocol: contains | 3 int64 elements | 767.7 | 39.2 | 19.59× faster |
| nansum | 3 elements, finite/NaN | 1,899.7 | 96.7 | 19.64× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,535.5 | 229.0 | 19.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 345,166.0 | 17,366.3 | 19.88× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 345,751.8 | 17,293.5 | 19.99× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,118.5 | 105.0 | 20.18× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,133.5 | 149.3 | 20.99× faster |
| random.seed | seed value | 1,057.0 | 47.5 | 22.25× faster |
| unique: axis=0, return index | 8 × 2 | 10,675.0 | 405.0 | 26.36× faster |
| unique: axis=0, return counts | 8 × 2 | 12,020.0 | 440.0 | 27.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 13,004.2 | 460.8 | 28.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 15,030.0 | 510.0 | 29.47× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 8,424.8 | 268.8 | 31.35× faster |
| Arguments: allclose atol | 8 × 3, float64 | 7,601.5 | 236.8 | 32.11× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 7,548.3 | 235.0 | 32.12× faster |
| var | 3 elements | 3,977.8 | 119.2 | 33.36× faster |
| allclose | 3 elements | 7,466.5 | 218.5 | 34.17× faster |
| std | 3 elements | 4,190.0 | 121.7 | 34.41× faster |
| Arguments: isclose atol | 8 × 3, float64 | 6,534.0 | 188.5 | 34.66× faster |
| unique | 3 elements | 3,700.0 | 106.0 | 34.90× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 7,342.0 | 204.3 | 35.95× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 6,529.7 | 172.0 | 37.96× faster |
| isclose | 3 elements | 6,534.0 | 162.5 | 40.21× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 51,561.0 | 1,042.3 | 49.47× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 18,781.0 | 140.5 | 133.67× faster |
| 3D vector cross product | pre-existing rows | 7,810.1 | 55.5 | 140.67× faster |
| cross | 3 elements | 7,860.2 | 55.8 | 140.97× faster |
| Array protocol: repr | 3 int64 elements | 8,665.3 | 60.7 | 142.82× faster |
| coplanar | 4 points | 9,765.5 | 62.5 | 156.25× faster |
| coplanar | 1,024 points | 613,239.5 | 856.0 | 716.40× faster |
| get vector math | Python setting | — | 33.6 | — |
| set vector math | Python setting | — | 28.9 | — |
| vector math | Python setting | — | 591.9 | — |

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

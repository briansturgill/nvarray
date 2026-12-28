# nvarray common-path full benchmark (x86_64, linux)

**Run started** 2026-12-28 14:20 MST on **george2**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4351/5042**
Output reuse at or above 2.0× NumPy: **657/1372**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.86× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,324.8 | 145,104.2 | 7.51× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,969.2 | 156,628.0 | 7.47× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,349.0 | 144,503.2 | 7.47× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,628.6 | 145,037.8 | 7.39× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,212.8 | 156,008.8 | 7.35× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,941.0 | 145,693.4 | 7.31× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,559.2 | 156,131.8 | 7.24× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,365.8 | 144,487.8 | 7.09× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,980.6 | 155,908.4 | 7.09× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,134.2 | 156,070.8 | 7.05× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,186.0 | 155,987.4 | 7.03× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,869.8 | 157,392.6 | 6.88× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,863.8 | 156,972.2 | 6.87× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,152.0 | 144,076.4 | 6.81× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,337.2 | 144,300.6 | 6.76× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,425.6 | 144,599.2 | 6.75× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,357.0 | 156,923.0 | 6.72× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,434.6 | 156,922.0 | 6.70× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,566.4 | 146,507.2 | 6.49× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,688.0 | 146,529.0 | 6.46× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,775.4 | 145,780.6 | 6.40× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,913.4 | 146,535.8 | 6.40× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,867.2 | 145,753.8 | 6.37× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,986.2 | 145,970.4 | 6.35× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,990.8 | 145,750.6 | 6.34× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,627.2 | 146,395.4 | 6.20× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,857.0 | 146,629.8 | 6.15× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,233.4 | 173,336.6 | 6.14× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,027.2 | 146,973.8 | 6.12× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,397.6 | 173,476.2 | 6.11× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,830.2 | 157,648.4 | 6.10× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,013.4 | 157,724.6 | 6.06× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,936.4 | 156,943.2 | 6.05× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,093.2 | 157,690.0 | 6.04× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,988.0 | 180,812.6 | 6.03× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,945.4 | 180,184.8 | 6.02× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,090.2 | 146,460.4 | 5.84× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,280.8 | 147,057.6 | 5.82× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,514.6 | 146,622.4 | 5.75× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,553.4 | 146,050.4 | 5.72× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,960.0 | 147,242.6 | 5.67× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,978.8 | 157,205.8 | 5.62× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,057.4 | 146,380.0 | 5.62× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,989.4 | 157,029.8 | 5.61× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,392.6 | 158,216.6 | 5.38× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,833.4 | 158,837.4 | 5.32× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,981.2 | 158,811.4 | 5.30× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,491.2 | 159,539.2 | 5.23× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,006.2 | 149,404.6 | 5.15× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 28,866.6 | 148,314.2 | 5.14× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,329.2 | 149,085.4 | 5.08× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 30,432.2 | 148,944.8 | 4.89× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,278.8 | 148,334.6 | 4.60× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,630.6 | 149,329.4 | 4.58× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,866.6 | 149,491.4 | 4.55× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,935.4 | 149,060.2 | 4.53× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 10,446.6 | 40,317.8 | 3.86× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 10,456.2 | 38,860.5 | 3.72× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,696.4 | 34,783.2 | 3.59× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 43,581.6 | 156,198.8 | 3.58× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 43,799.4 | 156,774.8 | 3.58× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 44,997.4 | 156,375.8 | 3.48× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 45,362.6 | 156,042.4 | 3.44× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 47,088.0 | 158,354.6 | 3.36× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 48,245.2 | 159,290.2 | 3.30× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,523.6 | 34,439.2 | 3.27× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 48,652.2 | 158,556.2 | 3.26× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,517.4 | 33,981.0 | 3.23× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 57,292.4 | 181,775.8 | 3.17× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 57,812.2 | 180,388.4 | 3.12× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 57,625.2 | 177,437.4 | 3.08× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,274.8 | 176,648.0 | 3.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 54,533.2 | 163,447.8 | 3.00× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,537.8 | 34,415.7 | 2.98× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 6,927.9 | 19,212.2 | 2.77× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 9,600.2 | 26,559.6 | 2.77× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,291.9 | 22,475.4 | 2.71× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,311.3 | 22,445.9 | 2.70× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 61,057.6 | 164,285.2 | 2.69× slower |
| Column-major output: equal **NumPy wins** | 99 × 331, float64, transposed | 8,493.8 | 22,498.9 | 2.65× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 63,423.0 | 167,782.2 | 2.65× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,036.0 | 164,063.8 | 2.56× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,776.0 | 52,134.0 | 2.51× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,174.3 | 20,461.9 | 2.50× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,181.6 | 20,467.6 | 2.50× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 9,299.7 | 23,214.6 | 2.50× slower |
| Column-major output: not equal **NumPy wins** | 99 × 331, float64, transposed | 8,344.5 | 20,560.5 | 2.46× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 66,546.2 | 163,292.8 | 2.45× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,703.8 | 52,465.0 | 2.42× slower |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 749.6 | 1,790.5 | 2.39× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 7,055.8 | 16,851.0 | 2.39× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,773.2 | 20,744.7 | 2.36× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,718.3 | 20,578.2 | 2.36× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,139.4 | 51,993.4 | 2.35× slower |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 757.7 | 1,772.7 | 2.34× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,161.7 | 21,393.2 | 2.34× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,353.3 | 45,091.7 | 2.33× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,684.2 | 52,684.0 | 2.32× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,985.1 | 13,883.2 | 2.32× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,792.6 | 52,564.0 | 2.31× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,370.7 | 44,563.9 | 2.30× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,101.4 | 23,134.7 | 2.29× slower |
| ceil **NumPy wins** | 1,024 elements | 621.5 | 1,391.2 | 2.24× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,221.2 | 18,263.3 | 2.22× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,221.6 | 18,232.1 | 2.22× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,225.5 | 18,181.0 | 2.21× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,236.1 | 18,190.7 | 2.21× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 85,753.4 | 187,356.4 | 2.18× slower |
| Column-major output: greater **NumPy wins** | 99 × 331, float64, transposed | 8,403.1 | 18,295.1 | 2.18× slower |
| Column-major output: less **NumPy wins** | 99 × 331, float64, transposed | 8,401.9 | 18,242.6 | 2.17× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,054.4 | 41,243.6 | 2.16× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,252.0 | 22,129.7 | 2.16× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,194.2 | 41,158.6 | 2.14× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,046.0 | 45,079.0 | 2.14× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,242.8 | 17,627.1 | 2.14× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,241.1 | 17,579.6 | 2.13× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,770.8 | 18,506.3 | 2.11× slower |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,630.4 | 68,083.1 | 2.09× slower |
| Column-major output: greater equal **NumPy wins** | 99 × 331, float64, transposed | 8,469.8 | 17,660.3 | 2.09× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,871.7 | 18,453.5 | 2.08× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 752.5 | 1,558.4 | 2.07× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,538.8 | 44,596.0 | 2.07× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,179.0 | 16,888.5 | 2.06× slower |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,997.9 | 68,104.1 | 2.06× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,177.0 | 16,847.7 | 2.06× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,807.4 | 53,149.4 | 2.06× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,385.8 | 52,165.2 | 2.05× slower |
| Contour: minimum identical **NumPy wins** | 16,384 elements | 4,650.5 | 9,426.3 | 2.03× slower |
| Column-major output: less equal **NumPy wins** | 99 × 331, float64, transposed | 8,383.4 | 16,979.1 | 2.03× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,878.8 | 46,045.8 | 2.01× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,841.6 | 45,897.2 | 2.01× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,016.0 | 44,230.0 | 2.01× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,962.6 | 19,697.6 | 1.98× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 9,923.4 | 19,619.9 | 1.98× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 9,941.2 | 19,606.5 | 1.97× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,037.7 | 19,782.8 | 1.97× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 41,796.0 | 82,045.5 | 1.96× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,784.7 | 17,197.2 | 1.96× slower |
| floor **NumPy wins** | 1,024 elements | 606.5 | 1,186.5 | 1.96× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 23,059.5 | 44,932.7 | 1.95× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,922.5 | 11,525.2 | 1.95× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,923.8 | 11,507.4 | 1.94× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,142.4 | 41,023.6 | 1.94× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,866.8 | 17,185.5 | 1.94× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,801.4 | 53,647.2 | 1.93× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,373.0 | 41,205.0 | 1.93× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,307.1 | 6,374.2 | 1.93× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,326.9 | 6,403.0 | 1.92× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 658,727.6 | 1,265,929.2 | 1.92× slower |
| Contour: minimum identical **NumPy wins** | 10,000 elements | 2,696.6 | 5,154.1 | 1.91× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 9,912.8 | 18,699.9 | 1.89× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,913.5 | 11,148.2 | 1.89× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 9,950.9 | 18,749.3 | 1.88× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 9,883.5 | 18,603.3 | 1.88× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 4,701.4 | 8,733.7 | 1.86× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,032.4 | 18,612.4 | 1.86× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,717.8 | 41,932.4 | 1.85× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,402.6 | 54,236.8 | 1.84× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,610.4 | 41,548.2 | 1.84× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,967.8 | 42,164.8 | 1.84× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,078.2 | 55,105.6 | 1.83× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,704.2 | 41,509.4 | 1.83× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,639.8 | 46,816.8 | 1.83× slower |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 14,956.7 | 27,180.8 | 1.82× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,017.4 | 34,258.2 | 1.80× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,526.4 | 45,714.0 | 1.79× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 822,310.2 | 1,471,412.6 | 1.79× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 147,911.3 | 264,547.7 | 1.79× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,172.0 | 264,498.7 | 1.79× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,884.0 | 46,112.6 | 1.78× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,180.2 | 46,613.2 | 1.78× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,074.8 | 33,936.0 | 1.78× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,080.4 | 266,331.3 | 1.77× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 101,182.0 | 179,201.6 | 1.77× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,101.6 | 265,803.7 | 1.77× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 36,856.2 | 64,783.4 | 1.76× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 397.0 | 693.6 | 1.75× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 386.1 | 671.9 | 1.74× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 859,854.7 | 1,490,652.8 | 1.73× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,918.6 | 41,423.4 | 1.73× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 154,009.9 | 266,506.3 | 1.73× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 154,214.0 | 266,086.7 | 1.73× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,076.7 | 3,574.7 | 1.72× slower |
| divmod **NumPy wins** | 1,024 elements | 10,352.1 | 17,723.3 | 1.71× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,531.2 | 9,449.2 | 1.71× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,690.0 | 19,914.2 | 1.70× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,352.1 | 3,979.7 | 1.69× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 14,023.4 | 23,724.0 | 1.69× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,774.8 | 19,820.3 | 1.68× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,805.0 | 23,145.5 | 1.68× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 123,370.2 | 206,831.0 | 1.68× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 123,414.8 | 206,399.4 | 1.67× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,741.5 | 22,958.8 | 1.67× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,356.4 | 42,326.0 | 1.67× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,950.7 | 23,282.7 | 1.67× slower |
| interp **NumPy wins** | 1,024 elements | 7,490.2 | 12,489.2 | 1.67× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,762.2 | 45,756.0 | 1.65× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 124,692.0 | 205,252.6 | 1.65× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,671.4 | 48,837.4 | 1.65× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 3,304.4 | 5,429.4 | 1.64× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,486.6 | 41,835.4 | 1.64× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 124,609.4 | 203,990.6 | 1.64× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,834.5 | 22,633.8 | 1.64× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,647.8 | 41,913.4 | 1.63× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,870.8 | 22,652.5 | 1.63× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 44,805.7 | 73,145.0 | 1.63× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,391.4 | 47,963.8 | 1.63× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,333.2 | 47,735.0 | 1.63× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 659,667.7 | 1,071,591.0 | 1.62× slower |
| trunc **NumPy wins** | 1,024 elements | 670.6 | 1,084.7 | 1.62× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 34,105.2 | 55,119.8 | 1.62× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 14,098.3 | 22,766.0 | 1.61× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 14,130.3 | 22,796.2 | 1.61× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,565.0 | 36,212.8 | 1.60× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,199.4 | 46,834.6 | 1.60× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 344,823.9 | 549,412.6 | 1.59× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 349,337.7 | 550,836.7 | 1.58× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,024.2 | 33,098.0 | 1.57× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,309.6 | 33,182.4 | 1.56× slower |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 660.5 | 1,023.5 | 1.55× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,747.4 | 35,189.2 | 1.55× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,584.0 | 37,944.4 | 1.54× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,008.8 | 44,725.4 | 1.54× slower |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 767.7 | 1,180.0 | 1.54× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,869.6 | 35,132.2 | 1.54× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,079.6 | 44,327.6 | 1.52× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 680.4 | 1,032.2 | 1.52× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,136.5 | 3,229.0 | 1.51× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 687.8 | 1,033.3 | 1.50× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 71,469.4 | 107,110.3 | 1.50× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 1,480.5 | 2,212.7 | 1.49× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 832,170.2 | 1,240,762.8 | 1.49× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 69,918.7 | 104,118.7 | 1.49× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 344,322.4 | 512,302.9 | 1.49× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 35,831.7 | 53,252.0 | 1.49× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 707.0 | 1,047.8 | 1.48× slower |
| right shift **NumPy wins** | 1,024 elements | 788.6 | 1,152.8 | 1.46× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 35,753.6 | 51,986.7 | 1.45× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 683.4 | 993.6 | 1.45× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,336.3 | 12,105.8 | 1.45× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,883.8 | 34,661.4 | 1.45× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 848,331.4 | 1,228,021.8 | 1.45× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,065.3 | 28,979.3 | 1.44× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 364,233.4 | 525,905.2 | 1.44× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 153,681.0 | 221,810.0 | 1.44× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,334.0 | 12,025.4 | 1.44× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,070.1 | 2,982.9 | 1.44× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 746.8 | 1,075.2 | 1.44× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 368,905.9 | 528,355.9 | 1.43× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 31,687.8 | 45,371.2 | 1.43× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 155,440.4 | 221,906.2 | 1.43× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 120,537.8 | 171,829.4 | 1.43× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 802.5 | 1,142.5 | 1.42× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,125.3 | 10,131.0 | 1.42× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,597.4 | 12,212.9 | 1.42× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,927.3 | 11,242.4 | 1.42× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,052.7 | 29,833.0 | 1.42× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,633.8 | 46,139.4 | 1.41× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,812.5 | 8,212.4 | 1.41× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,170.0 | 15,775.1 | 1.41× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 47,103.8 | 66,381.4 | 1.41× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 708.1 | 997.1 | 1.41× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,281.7 | 11,652.8 | 1.41× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 10,840.9 | 15,253.6 | 1.41× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 10,860.3 | 15,270.0 | 1.41× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 757.7 | 1,064.3 | 1.40× slower |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 806.0 | 1,132.2 | 1.40× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 48,095.6 | 67,554.4 | 1.40× slower |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,068.5 | 1,499.8 | 1.40× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,012.5 | 15,455.0 | 1.40× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 742.4 | 1,040.5 | 1.40× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,394.8 | 35,583.8 | 1.40× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 155,930.6 | 218,435.8 | 1.40× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 743.1 | 1,040.8 | 1.40× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 682.7 | 955.7 | 1.40× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 10,852.1 | 15,184.3 | 1.40× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 767.7 | 1,073.9 | 1.40× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,992.8 | 15,369.6 | 1.40× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 43,787.8 | 61,126.4 | 1.40× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,578.8 | 11,972.4 | 1.40× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 14,195.5 | 19,794.6 | 1.39× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 18,163.0 | 25,249.3 | 1.39× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 50,173.6 | 69,715.2 | 1.39× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,169.9 | 15,508.1 | 1.39× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,289.4 | 11,488.7 | 1.39× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 679.8 | 942.1 | 1.39× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 157,019.2 | 217,571.2 | 1.39× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,163.1 | 15,437.6 | 1.38× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,001.3 | 13,825.7 | 1.38× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 18,196.6 | 25,147.6 | 1.38× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,985.4 | 15,177.6 | 1.38× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 58,083.4 | 80,175.8 | 1.38× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 675.9 | 931.9 | 1.38× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,158.2 | 15,351.2 | 1.38× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,146.0 | 27,715.0 | 1.38× slower |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 829.2 | 1,138.0 | 1.37× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 748.1 | 1,026.4 | 1.37× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,176.3 | 12,542.6 | 1.37× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,652.2 | 79,987.0 | 1.36× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,846.0 | 9,320.3 | 1.36× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,999.4 | 69,388.2 | 1.36× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,449.0 | 15,515.4 | 1.36× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 69,403.6 | 93,949.3 | 1.35× slower |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 681.3 | 920.2 | 1.35× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 45,440.0 | 61,355.4 | 1.35× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,412.5 | 15,334.9 | 1.34× slower |
| Contour: minimum identical **NumPy wins** | 2,048 elements | 869.1 | 1,165.9 | 1.34× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,546.9 | 15,489.3 | 1.34× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,347.4 | 3,145.6 | 1.34× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,442.5 | 15,323.1 | 1.34× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,424.4 | 15,281.7 | 1.34× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,793.3 | 7,734.8 | 1.34× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,573.1 | 15,449.3 | 1.33× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,134.0 | 14,844.7 | 1.33× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,258.8 | 8,343.9 | 1.33× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 700.8 | 933.4 | 1.33× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 741.1 | 985.4 | 1.33× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,558.8 | 15,364.4 | 1.33× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,398.4 | 118,724.0 | 1.33× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,961.1 | 9,239.2 | 1.33× slower |
| fmin.different **NumPy wins** | 1,024 elements | 754.7 | 1,001.5 | 1.33× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,122.3 | 49,260.0 | 1.33× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 43,726.8 | 57,979.0 | 1.33× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,939.6 | 11,848.3 | 1.33× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,497.7 | 1,984.1 | 1.32× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,374.3 | 49,482.6 | 1.32× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,559.3 | 11,328.7 | 1.32× slower |
| not equal **NumPy wins** | 1,024 elements | 548.2 | 724.7 | 1.32× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,771.8 | 41,994.8 | 1.32× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,367.4 | 13,695.1 | 1.32× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,026.4 | 11,919.6 | 1.32× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,486.3 | 15,157.7 | 1.32× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 35,578.7 | 46,942.3 | 1.32× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 35,732.0 | 47,143.3 | 1.32× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,578.8 | 11,316.7 | 1.32× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,315.5 | 8,323.2 | 1.32× slower |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,047.8 | 14,549.2 | 1.32× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,051.4 | 14,540.5 | 1.32× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,384.1 | 13,651.1 | 1.31× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 9,771.0 | 12,841.0 | 1.31× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,505.6 | 15,077.2 | 1.31× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 9,830.7 | 12,878.0 | 1.31× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,238.9 | 8,172.2 | 1.31× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,446.6 | 1,893.9 | 1.31× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 44,868.6 | 58,701.8 | 1.31× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,068.9 | 14,479.1 | 1.31× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 780,040.7 | 1,019,508.4 | 1.31× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 19,537.0 | 25,524.3 | 1.31× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,934.3 | 12,977.7 | 1.31× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 739.1 | 965.5 | 1.31× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 72,321.0 | 94,275.4 | 1.30× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,179.1 | 14,566.2 | 1.30× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 32,554.0 | 42,410.8 | 1.30× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,873.7 | 49,336.3 | 1.30× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,166.2 | 14,529.0 | 1.30× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,980.1 | 11,673.9 | 1.30× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 714.5 | 926.8 | 1.30× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,936.5 | 11,589.5 | 1.30× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,150.2 | 14,452.6 | 1.30× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 19,674.0 | 25,487.3 | 1.30× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,261.7 | 6,814.5 | 1.30× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 6,960.0 | 9,009.0 | 1.29× slower |
| rint **NumPy wins** | 1,024 elements | 667.0 | 862.9 | 1.29× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 60,897.4 | 78,748.0 | 1.29× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,211.2 | 9,323.9 | 1.29× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 753.4 | 974.0 | 1.29× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,093.9 | 14,342.1 | 1.29× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 58,726.8 | 75,908.0 | 1.29× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 711.2 | 917.7 | 1.29× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,097.8 | 14,311.0 | 1.29× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,626.8 | 75,530.0 | 1.29× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,094.2 | 14,282.2 | 1.29× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 38,062.3 | 48,991.0 | 1.29× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 512 × 17, float64/float64 | 9,821.0 | 12,639.4 | 1.29× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 122,913.9 | 158,129.5 | 1.29× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 2,687.8 | 3,435.6 | 1.28× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 723.4 | 923.9 | 1.28× slower |
| Strided predicates: isneginf **NumPy wins** | 256 × 128, float64, fully reversed | 21,170.6 | 27,029.5 | 1.28× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 2,670.5 | 3,402.2 | 1.27× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 5,022.2 | 6,397.0 | 1.27× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 755.6 | 959.1 | 1.27× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,561.6 | 1,979.4 | 1.27× slower |
| Contour: isfinite all **NumPy wins** | 4,096 elements | 1,930.8 | 2,440.8 | 1.26× slower |
| isfinite **NumPy wins** | 1,024 elements | 640.8 | 809.8 | 1.26× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 56.1 | 70.9 | 1.26× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 5,072.1 | 6,406.6 | 1.26× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 6,821.0 | 8,614.9 | 1.26× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,259.3 | 6,634.5 | 1.26× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 742.7 | 936.5 | 1.26× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 125,341.8 | 158,007.3 | 1.26× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 751.5 | 947.3 | 1.26× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 804.5 | 1,014.0 | 1.26× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 60,476.8 | 76,151.0 | 1.26× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 125,370.7 | 157,733.5 | 1.26× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 55.9 | 70.4 | 1.26× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 125,806.2 | 158,171.8 | 1.26× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 125,559.7 | 157,166.8 | 1.25× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,288.0 | 4,115.5 | 1.25× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 126,412.2 | 157,979.2 | 1.25× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 127,147.1 | 158,876.5 | 1.25× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,327.0 | 2,901.1 | 1.25× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 731.3 | 911.2 | 1.25× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 766.9 | 954.5 | 1.24× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,449.6 | 80,199.6 | 1.24× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 746.6 | 927.3 | 1.24× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,289.2 | 11,531.8 | 1.24× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,401.0 | 6,688.4 | 1.24× slower |
| equal **NumPy wins** | 1,024 elements | 591.4 | 732.2 | 1.24× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 733.5 | 907.9 | 1.24× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,307.2 | 2,855.4 | 1.24× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,425.2 | 7,951.1 | 1.24× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 2,672.1 | 3,306.2 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,641.6 | 5,736.9 | 1.24× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,047.3 | 13,628.4 | 1.23× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 534,717.5 | 658,006.7 | 1.23× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,290.1 | 7,739.4 | 1.23× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 534,407.4 | 656,770.6 | 1.23× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,642.8 | 3,247.6 | 1.23× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,363.7 | 7,819.7 | 1.23× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 776,844.5 | 954,538.6 | 1.23× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,276.9 | 7,711.6 | 1.23× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,045.3 | 13,570.1 | 1.23× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 512 × 4 | 1,488.4 | 1,827.5 | 1.23× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,269.6 | 27,342.8 | 1.23× slower |
| Strided predicates: isposinf **NumPy wins** | 256 × 128, float64, fully reversed | 22,651.7 | 27,811.8 | 1.23× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,353.0 | 2,880.8 | 1.22× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 826.6 | 1,010.8 | 1.22× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,320.4 | 2,835.9 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,676.5 | 5,696.4 | 1.22× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 752.2 | 915.9 | 1.22× slower |
| argmin: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 10,027.0 | 12,197.3 | 1.22× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 249,686.0 | 303,472.0 | 1.22× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 806.7 | 980.1 | 1.21× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 2,647.4 | 3,214.2 | 1.21× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,869.1 | 4,694.4 | 1.21× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,439.0 | 6,592.9 | 1.21× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,516.1 | 12,745.3 | 1.21× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,541.6 | 12,773.7 | 1.21× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 225,621.7 | 273,195.7 | 1.21× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,689.6 | 3,252.9 | 1.21× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 64,232.6 | 77,528.8 | 1.21× slower |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 623.5 | 752.2 | 1.21× slower |
| argmax: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 10,095.3 | 12,141.3 | 1.20× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 2,658.8 | 3,197.5 | 1.20× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,323.7 | 2,792.3 | 1.20× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,293.8 | 5,147.4 | 1.20× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 741.2 | 888.0 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,612.5 | 6,717.4 | 1.20× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,344.3 | 6,382.4 | 1.19× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 10,057.0 | 11,986.7 | 1.19× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 230,764.7 | 274,922.0 | 1.19× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,336.4 | 6,353.1 | 1.19× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 10,044.5 | 11,952.9 | 1.19× slower |
| fmin **NumPy wins** | 1,024 elements | 868.4 | 1,032.6 | 1.19× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 512 × 17, float64/float64 | 9,766.2 | 11,608.3 | 1.19× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,061.2 | 11,946.7 | 1.19× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 245,016.7 | 290,561.0 | 1.19× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,287.6 | 5,084.2 | 1.19× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,601.1 | 6,634.5 | 1.18× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 2,726.3 | 3,227.2 | 1.18× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,792.3 | 3,300.2 | 1.18× slower |
| less **NumPy wins** | 1,024 elements | 566.9 | 669.4 | 1.18× slower |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 804.2 | 941.6 | 1.17× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,319.3 | 2,713.9 | 1.17× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,465.1 | 16,922.6 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,923.0 | 5,758.9 | 1.17× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,307.9 | 2,698.8 | 1.17× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,362.6 | 2,760.3 | 1.17× slower |
| left shift **NumPy wins** | 1,024 elements | 673.3 | 785.9 | 1.17× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,647.7 | 17,088.6 | 1.17× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 36,615.3 | 42,661.3 | 1.17× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 724.7 | 842.8 | 1.16× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 36,645.6 | 42,605.0 | 1.16× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 832.1 | 966.1 | 1.16× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,679.5 | 6,590.7 | 1.16× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,699.5 | 17,054.5 | 1.16× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 4,926.4 | 5,711.8 | 1.16× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,931.1 | 17,293.2 | 1.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,934.1 | 5,711.9 | 1.16× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,674.3 | 6,565.0 | 1.16× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,581.6 | 6,448.7 | 1.16× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 4,955.5 | 5,717.7 | 1.15× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 733.1 | 845.3 | 1.15× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,862.7 | 17,085.2 | 1.15× slower |
| isinf **NumPy wins** | 1,024 elements | 663.0 | 760.3 | 1.15× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 704.0 | 806.4 | 1.15× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,683.7 | 6,508.4 | 1.15× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,480.3 | 6,267.8 | 1.14× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,785.5 | 6,615.6 | 1.14× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 126,309.4 | 144,426.6 | 1.14× slower |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 815.6 | 931.5 | 1.14× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,159.6 | 5,891.9 | 1.14× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 662.4 | 755.7 | 1.14× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,858.0 | 2,119.6 | 1.14× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 126,182.1 | 143,855.9 | 1.14× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 543,401.2 | 619,168.7 | 1.14× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 512 × 3 | 1,348.8 | 1,536.7 | 1.14× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,733.4 | 16,782.3 | 1.14× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 15,368.2 | 17,497.0 | 1.14× slower |
| less equal **NumPy wins** | 1,024 elements | 570.6 | 649.7 | 1.14× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 730.9 | 832.0 | 1.14× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,594.8 | 16,594.5 | 1.14× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,348.1 | 3,803.5 | 1.14× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 4,974.5 | 5,646.2 | 1.14× slower |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,660.2 | 16,623.0 | 1.13× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 666.7 | 755.8 | 1.13× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 15,243.4 | 17,276.9 | 1.13× slower |
| argmin: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 5,395.5 | 6,111.7 | 1.13× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,808.9 | 6,569.7 | 1.13× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 704.9 | 796.8 | 1.13× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,619.2 | 13,125.6 | 1.13× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 125,953.6 | 142,218.7 | 1.13× slower |
| argmin: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 4,080.0 | 4,604.1 | 1.13× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,195.7 | 5,856.7 | 1.13× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 126,654.7 | 142,702.2 | 1.13× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 705.8 | 794.9 | 1.13× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,219.7 | 5,878.5 | 1.13× slower |
| argmax: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 5,409.0 | 6,091.2 | 1.13× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,634.0 | 16,478.8 | 1.13× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 557,430.6 | 627,590.0 | 1.13× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,146.5 | 5,786.1 | 1.12× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,849.1 | 16,691.4 | 1.12× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,640.8 | 16,449.3 | 1.12× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,868.2 | 16,656.0 | 1.12× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 41,118.7 | 45,974.0 | 1.12× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 38,320.0 | 42,843.3 | 1.12× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,922.9 | 16,674.9 | 1.12× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,034.1 | 16,774.1 | 1.12× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 38,424.7 | 42,856.7 | 1.12× slower |
| argmax: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 4,128.8 | 4,589.5 | 1.11× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 41,207.7 | 45,793.3 | 1.11× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 38,816.3 | 43,047.4 | 1.11× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 38,826.4 | 43,030.1 | 1.11× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,847.6 | 16,417.5 | 1.11× slower |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 590.3 | 652.5 | 1.11× slower |
| logical xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,827.0 | 16,390.9 | 1.11× slower |
| fmax **NumPy wins** | 1,024 elements | 831.2 | 918.6 | 1.11× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 125,119.5 | 138,243.1 | 1.10× slower |
| greater **NumPy wins** | 1,024 elements | 608.1 | 671.7 | 1.10× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,901.1 | 16,394.1 | 1.10× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,704.7 | 4,073.5 | 1.10× slower |
| greater equal **NumPy wins** | 1,024 elements | 591.3 | 649.5 | 1.10× slower |
| logical and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,801.1 | 16,255.1 | 1.10× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 639.7 | 702.2 | 1.10× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,768.4 | 16,210.1 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 69,871.7 | 76,526.0 | 1.10× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,105.6 | 5,589.7 | 1.09× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 4,357.9 | 4,769.1 | 1.09× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 38,432.3 | 42,056.0 | 1.09× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,508.5 | 10,398.0 | 1.09× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,723.8 | 16,099.5 | 1.09× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,674.3 | 4,014.8 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 83.2 | 90.8 | 1.09× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 38,382.7 | 41,854.3 | 1.09× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 4,358.4 | 4,749.8 | 1.09× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,752.6 | 24,794.4 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 90.4 | 1.09× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 714.3 | 776.9 | 1.09× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,339.5 | 10,139.9 | 1.09× slower |
| argmax: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,306.7 | 3,589.5 | 1.09× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 20,115.8 | 21,834.4 | 1.09× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 20,160.1 | 21,874.5 | 1.09× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 2,394.8 | 2,593.8 | 1.08× slower |
| maximum **NumPy wins** | 1,024 elements | 727.1 | 787.2 | 1.08× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 44,355.3 | 47,984.4 | 1.08× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 156,821.8 | 169,603.8 | 1.08× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,674.4 | 10,460.8 | 1.08× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 44,418.7 | 48,020.7 | 1.08× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 44,051.3 | 47,569.0 | 1.08× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 717.3 | 773.5 | 1.08× slower |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,636.2 | 15,764.5 | 1.08× slower |
| stack: rank 2, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 | 9,408.9 | 10,112.4 | 1.07× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 654.2 | 702.5 | 1.07× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,033.3 | 22,557.6 | 1.07× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 44,490.7 | 47,711.7 | 1.07× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,940.6 | 6,368.2 | 1.07× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 71,034.2 | 75,825.0 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 113,110.6 | 120,709.0 | 1.07× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,644.3 | 15,620.3 | 1.07× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,573.6 | 20,877.0 | 1.07× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 157,727.0 | 168,225.4 | 1.07× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 45,339.3 | 48,317.7 | 1.07× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 45,414.0 | 48,384.0 | 1.07× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 113,237.2 | 120,578.8 | 1.06× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 124,808.8 | 132,871.8 | 1.06× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 156,479.4 | 166,407.2 | 1.06× slower |
| argmax: axis=0, width 2, float64, columns, periodic **NumPy wins** | 4,097 × 2 | 3,049.2 | 3,242.0 | 1.06× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,610.2 | 20,849.3 | 1.06× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,633.8 | 20,869.8 | 1.06× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,987.4 | 6,361.5 | 1.06× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 157,305.6 | 166,966.2 | 1.06× slower |
| logical or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,782.4 | 15,678.0 | 1.06× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 606.8 | 643.5 | 1.06× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,652.7 | 15,526.7 | 1.06× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,601.0 | 20,762.8 | 1.06× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 20,736.5 | 21,942.2 | 1.06× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 124,631.2 | 131,762.8 | 1.06× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,762.0 | 15,594.9 | 1.06× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 157,539.2 | 166,247.5 | 1.06× slower |
| stack: rank 3, float64, inner step, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 101,685.0 | 107,206.7 | 1.05× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 16,616.9 | 17,518.9 | 1.05× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,787.0 | 15,587.2 | 1.05× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 730.4 | 769.4 | 1.05× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 44,851.3 | 47,194.7 | 1.05× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 20,855.5 | 21,890.3 | 1.05× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 178,516.5 | 187,291.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.5 | 87.6 | 1.05× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 753,488.0 | 789,302.2 | 1.05× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 165,472.0 | 173,201.7 | 1.05× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 1,259.0 | 1,316.8 | 1.05× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, int64 | 2,213.4 | 2,314.4 | 1.05× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 165,832.7 | 173,362.6 | 1.05× slower |
| in-place power **NumPy wins** | 1,024 elements | 794.5 | 830.5 | 1.05× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,545.9 | 5,792.1 | 1.04× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 182,478.6 | 190,378.0 | 1.04× slower |
| Output reuse: floor divide **Below 2.0×** | 512 × 3, float64 | 13,617.8 | 14,192.9 | 1.04× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 164,546.1 | 171,469.5 | 1.04× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 172,989.4 | 180,250.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 87.1 | 1.04× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 664.1 | 691.3 | 1.04× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 765,463.8 | 795,291.6 | 1.04× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 675.6 | 701.9 | 1.04× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 180,315.6 | 187,197.7 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 99 × 331, float64, transposed | 10,050.6 | 10,432.3 | 1.04× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,200.2 | 129,943.4 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 73,996.3 | 76,676.3 | 1.04× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 73,852.0 | 76,514.4 | 1.04× slower |
| stack: rank 3, int64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 82,700.7 | 85,623.0 | 1.04× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,050.1 | 10,387.3 | 1.03× slower |
| argmin: axis=0, width 2, float64, columns, periodic **NumPy wins** | 4,097 × 2 | 3,137.6 | 3,241.4 | 1.03× slower |
| unique **NumPy wins** | 1,024 elements | 10,910.2 | 11,270.5 | 1.03× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 95,308.7 | 98,452.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,169.7 | 76,593.0 | 1.03× slower |
| logical or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,745.8 | 15,223.2 | 1.03× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,415.7 | 85,065.3 | 1.03× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 16,113.0 | 16,623.0 | 1.03× slower |
| stack: rank 3, float64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 82,613.4 | 85,200.6 | 1.03× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,321.9 | 84,877.3 | 1.03× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 13,221.3 | 13,630.0 | 1.03× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,176.6 | 3,272.1 | 1.03× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 13,224.5 | 13,615.7 | 1.03× slower |
| Column-major output: invert **NumPy wins** | 99 × 331, int64, transposed | 10,083.6 | 10,377.8 | 1.03× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 125,000.0 | 128,619.0 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 10,082.9 | 10,369.7 | 1.03× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 165,114.5 | 169,757.1 | 1.03× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,991.1 | 10,260.4 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,246.3 | 75,098.0 | 1.03× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 13,092.0 | 13,412.4 | 1.02× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 13,088.1 | 13,406.1 | 1.02× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 13,086.9 | 13,393.5 | 1.02× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 168,961.0 | 172,913.5 | 1.02× slower |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,468.4 | 1,500.9 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,411.7 | 74,917.3 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,496.7 | 74,989.0 | 1.02× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,973.7 | 10,175.6 | 1.02× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 13,126.5 | 13,391.1 | 1.02× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,531.2 | 5,631.5 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 741.3 | 754.7 | 1.02× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,075.6 | 10,256.2 | 1.02× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 126,908.2 | 128,926.2 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 742.0 | 753.6 | 1.02× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 10,226.6 | 10,373.2 | 1.01× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 5,263.7 | 5,339.0 | 1.01× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 74,043.6 | 75,051.3 | 1.01× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 637.1 | 645.1 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 745.8 | 754.5 | 1.01× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,072.0 | 40,517.0 | 1.01× slower |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,214.0 | 20,435.7 | 1.01× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 747.2 | 754.1 | 1.01× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,105.6 | 40,447.3 | 1.01× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 750.4 | 756.7 | 1.01× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 63,101.6 | 63,572.7 | 1.01× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 166,286.0 | 167,504.7 | 1.01× slower |
| floor divide **NumPy wins** | 1,024 elements | 9,490.9 | 9,559.4 | 1.01× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,801.8 | 12,888.8 | 1.01× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,423.4 | 7,466.5 | 1.01× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,251.6 | 40,484.3 | 1.01× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 3,585.5 | 3,605.5 | 1.01× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 186,867.2 | 187,828.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.6 | 51.9 | 1.00× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,635.3 | 39,810.0 | 1.00× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 3,396.8 | 3,409.8 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 57.1 | 57.3 | 1.00× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,074.3 | 40,210.9 | 1.00× slower |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 12,112.6 | 12,145.8 | 1.00× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 164,397.1 | 164,793.1 | 1.00× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 12,757.8 | 12,788.0 | 1.00× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 9,892.0 | 9,909.7 | 1.00× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 188,318.9 | 188,463.4 | 1.00× slower |
| Column-major output: add **NumPy wins** | 99 × 331, int64, transposed | 12,960.2 | 12,964.8 | 1.00× slower |
| Column-major output: bitwise xor **NumPy wins** | 99 × 331, int64, transposed | 12,976.5 | 12,978.2 | 1.00× slower |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 241,343.2 | 241,272.6 | 1.00× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,592.5 | 3,590.1 | 1.00× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 763.5 | 763.0 | 1.00× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,396.3 | 7,389.0 | 1.00× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 20,777.7 | 20,756.6 | 1.00× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,166.3 | 10,152.3 | 1.00× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,337.7 | 7,324.4 | 1.00× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 9,872.7 | 9,854.6 | 1.00× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,750.2 | 3,742.9 | 1.00× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 40,083.3 | 39,993.3 | 1.00× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,893.6 | 12,858.6 | 1.00× faster |
| remainder | 1,024 elements | 8,093.0 | 8,065.5 | 1.00× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,928.1 | 12,877.9 | 1.00× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 89,046.3 | 88,612.0 | 1.00× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,966.7 | 12,896.0 | 1.01× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 13,062.6 | 12,990.9 | 1.01× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 68,127.3 | 67,747.4 | 1.01× faster |
| mod | 1,024 elements | 8,115.3 | 8,067.6 | 1.01× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 241,243.4 | 239,707.2 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,485.1 | 26,296.3 | 1.01× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,083.0 | 39,796.7 | 1.01× faster |
| ravel multi index | 3 elements | 998.8 | 989.7 | 1.01× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 13,099.2 | 12,973.1 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,856.4 | 40,457.8 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 49,613.1 | 49,102.9 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,865.5 | 24,606.4 | 1.01× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 24,868.2 | 24,604.7 | 1.01× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,074.3 | 19,844.6 | 1.01× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,775.0 | 48,183.7 | 1.01× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,042.0 | 40,526.0 | 1.01× faster |
| squared length | 16,384 values, stepped bool | 5,893.2 | 5,818.6 | 1.01× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,028.0 | 24,700.9 | 1.01× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 167,666.4 | 165,439.5 | 1.01× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 97,505.4 | 96,182.0 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,082.7 | 24,723.8 | 1.01× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,650.6 | 7,539.2 | 1.01× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,286.0 | 21,947.4 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 292,493.3 | 287,910.5 | 1.02× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 169,455.8 | 166,765.3 | 1.02× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 22,287.5 | 21,928.0 | 1.02× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 10,013.4 | 9,850.9 | 1.02× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 70,987.0 | 69,813.0 | 1.02× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 661.4 | 649.9 | 1.02× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 501.9 | 492.9 | 1.02× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,805.8 | 12,571.8 | 1.02× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 649.9 | 637.8 | 1.02× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,976.8 | 9,788.1 | 1.02× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 17,030.5 | 16,703.1 | 1.02× faster |
| arcsinh | 1,024 elements | 17,065.3 | 16,735.8 | 1.02× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,685.6 | 39,886.7 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,443.9 | 11,219.1 | 1.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,064.6 | 16,727.3 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,659.4 | 21,228.5 | 1.02× faster |
| integer operator.equal | 1,024 elements, int64 | 647.2 | 633.9 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,120.4 | 20,679.1 | 1.02× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,081.9 | 9,870.7 | 1.02× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 92,185.3 | 90,239.6 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,505.4 | 23,976.6 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,209.0 | 16,835.4 | 1.02× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,896.5 | 8,700.6 | 1.02× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 103,771.7 | 101,448.0 | 1.02× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 70,892.0 | 69,250.0 | 1.02× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,583.5 | 22,060.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,382.0 | 40,391.9 | 1.02× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 512.6 | 500.3 | 1.02× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,008.7 | 47,789.3 | 1.03× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,143.0 | 10,858.3 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,302.9 | 49,009.9 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,797.6 | 12,467.3 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 826.6 | 805.2 | 1.03× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,675.7 | 22,084.0 | 1.03× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 65,381.9 | 63,671.0 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,898.8 | 12,552.3 | 1.03× faster |
| sinh | 1,024 elements | 13,942.9 | 13,559.7 | 1.03× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,925.8 | 12,562.3 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,779.4 | 19,211.6 | 1.03× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,946.1 | 12,569.8 | 1.03× faster |
| bincount | 1,024 elements | 1,308.5 | 1,269.7 | 1.03× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 70,185.0 | 68,019.4 | 1.03× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,376,560.8 | 1,333,858.6 | 1.03× faster |
| tan | 1,024 elements | 8,204.3 | 7,949.4 | 1.03× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 36,790.5 | 35,622.1 | 1.03× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 65,153.3 | 63,058.7 | 1.03× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 17,089.6 | 16,535.5 | 1.03× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 36,784.2 | 35,589.9 | 1.03× faster |
| isclose | 128 × 128, strided int64, broadcast column | 70,178.3 | 67,877.3 | 1.03× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 64,756.6 | 62,616.7 | 1.03× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,221.4 | 1,180.8 | 1.03× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,194.0 | 20,486.0 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,823.2 | 8,521.5 | 1.04× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 727.0 | 701.8 | 1.04× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,362,272.0 | 1,313,474.2 | 1.04× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 37,034.9 | 35,699.1 | 1.04× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,751.0 | 1,687.6 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,189.6 | 21,373.2 | 1.04× faster |
| arctan2 | 1,024 elements | 16,742.6 | 16,120.7 | 1.04× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 50,534.0 | 48,650.0 | 1.04× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 750.4 | 722.2 | 1.04× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 65,665.1 | 63,179.3 | 1.04× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,604.7 | 61,191.3 | 1.04× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,209.3 | 16,548.3 | 1.04× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 49,581.7 | 47,675.6 | 1.04× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,122.7 | 24,152.6 | 1.04× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 82,417.6 | 79,225.7 | 1.04× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,668.7 | 62,145.0 | 1.04× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 82,371.5 | 79,104.6 | 1.04× faster |
| pow | 1,024 elements | 16,749.6 | 16,084.1 | 1.04× faster |
| power | 1,024 elements | 16,742.2 | 16,066.0 | 1.04× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 65,586.0 | 62,911.3 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,659.0 | 21,726.4 | 1.04× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 82,930.9 | 79,476.0 | 1.04× faster |
| integer greater | 1,024 elements, int64 | 672.8 | 644.1 | 1.04× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 66,005.3 | 63,187.7 | 1.04× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,748.9 | 1,674.1 | 1.04× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 637.4 | 609.6 | 1.05× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 65,158.3 | 62,313.4 | 1.05× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 260,344.2 | 248,927.3 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,196.0 | 19,286.6 | 1.05× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,254.3 | 54,670.0 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,654.4 | 62,687.3 | 1.05× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 838.4 | 800.3 | 1.05× faster |
| minimum | 1,024 elements | 729.3 | 696.0 | 1.05× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,733.8 | 8,334.2 | 1.05× faster |
| Arguments: interp boundaries | 512 elements | 3,222.4 | 3,074.7 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 64,942.7 | 61,932.3 | 1.05× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,365,768.2 | 1,302,376.4 | 1.05× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 261,074.6 | 248,917.7 | 1.05× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,692.9 | 8,284.1 | 1.05× faster |
| expm1 | 1,024 elements | 7,497.6 | 7,142.4 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 758.5 | 722.5 | 1.05× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 72,849.2 | 69,296.0 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,344.0 | 24,107.5 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,874.0 | 20,788.1 | 1.05× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 737.4 | 700.8 | 1.05× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,921.8 | 10,376.1 | 1.05× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,288.4 | 13,571.5 | 1.05× faster |
| log1p | 1,024 elements | 8,370.8 | 7,941.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 215.3 | 204.2 | 1.05× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 260,710.5 | 247,007.8 | 1.06× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,495.6 | 1,415.4 | 1.06× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 261,162.7 | 247,091.5 | 1.06× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 67,887.4 | 64,195.7 | 1.06× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 1,429.6 | 1,350.9 | 1.06× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 744.5 | 702.9 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,058.9 | 19,875.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,900.0 | 16,886.4 | 1.06× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,210.3 | 2,083.7 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,117.5 | 17,072.0 | 1.06× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 740.6 | 697.3 | 1.06× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,225.3 | 53,876.3 | 1.06× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,544.9 | 8,984.7 | 1.06× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,342.7 | 60,539.0 | 1.06× faster |
| log | 1,024 elements | 6,121.2 | 5,757.4 | 1.06× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 84,954.7 | 79,884.7 | 1.06× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,484.5 | 3,272.3 | 1.06× faster |
| integer operator.not equal | 1,024 elements, int64 | 675.2 | 634.0 | 1.07× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 48,678.6 | 45,659.3 | 1.07× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,277.6 | 23,708.4 | 1.07× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,288.0 | 62,168.3 | 1.07× faster |
| integer less equal | 1,024 elements, int64 | 688.2 | 645.4 | 1.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,474.0 | 22,944.7 | 1.07× faster |
| arctan | 1,024 elements | 6,243.0 | 5,852.3 | 1.07× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,423.2 | 36,952.7 | 1.07× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 48,850.7 | 45,762.9 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,161.5 | 17,005.1 | 1.07× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 32,297.0 | 30,233.4 | 1.07× faster |
| Contour: read-only buffer | 100 × 2, float64 | 517.2 | 484.1 | 1.07× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,575.9 | 4,282.8 | 1.07× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,490.3 | 3,261.2 | 1.07× faster |
| signbit | 1,024 elements | 549.4 | 513.3 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,650.0 | 25,827.0 | 1.07× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 751.8 | 701.5 | 1.07× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,523.2 | 3,286.2 | 1.07× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,471.0 | 21,875.3 | 1.07× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 32,750.7 | 30,524.0 | 1.07× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,479.0 | 1,378.2 | 1.07× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 25,324.0 | 23,566.7 | 1.07× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,205.4 | 34,599.3 | 1.08× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,229.3 | 34,618.6 | 1.08× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,317.8 | 21,680.6 | 1.08× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 36,964.1 | 34,358.5 | 1.08× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,181.7 | 34,559.7 | 1.08× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 36,938.6 | 34,324.8 | 1.08× faster |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 36,954.9 | 34,328.5 | 1.08× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,670.7 | 44,223.6 | 1.08× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,120.7 | 8,460.9 | 1.08× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 36,975.2 | 34,299.9 | 1.08× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,147.6 | 34,455.0 | 1.08× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,551.6 | 44,067.0 | 1.08× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,185.7 | 34,439.6 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 26,024.3 | 24,091.4 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,420.1 | 17,970.5 | 1.08× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 876.4 | 810.6 | 1.08× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,079.0 | 23,194.7 | 1.08× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,300.8 | 21,548.6 | 1.08× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,513.7 | 21,741.0 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,916.6 | 17,489.1 | 1.08× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,250.5 | 2,080.0 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 3,973.1 | 3,671.5 | 1.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 25,602.0 | 23,655.3 | 1.08× faster |
| arccos | 1,024 elements | 6,306.0 | 5,822.4 | 1.08× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 671.6 | 620.1 | 1.08× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 746.2 | 688.7 | 1.08× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,414,734.6 | 1,305,553.2 | 1.08× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 25,358.1 | 23,375.3 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,293.0 | 26,077.0 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 688.7 | 634.7 | 1.09× faster |
| Array method: tolist | 1,024 elements | 14,354.6 | 13,220.4 | 1.09× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,716.9 | 4,342.3 | 1.09× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,397.5 | 4,047.3 | 1.09× faster |
| Contour: read-only buffer | 12 × 2, float64 | 499.9 | 460.1 | 1.09× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,066.8 | 1,902.0 | 1.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,034.0 | 17,514.0 | 1.09× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,802.2 | 8,098.3 | 1.09× faster |
| integer greater equal | 1,024 elements, int64 | 700.9 | 644.8 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,007.0 | 17,463.0 | 1.09× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 25,536.3 | 23,454.0 | 1.09× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,303.0 | 29,655.9 | 1.09× faster |
| isnan | 1,024 elements | 628.9 | 577.2 | 1.09× faster |
| integer less | 1,024 elements, int64 | 701.9 | 644.1 | 1.09× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 765.4 | 702.1 | 1.09× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,116,914.6 | 1,024,172.6 | 1.09× faster |
| Arguments: tobytes order | 512 × 3, float64 | 930.9 | 853.5 | 1.09× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 195,427.5 | 179,082.4 | 1.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,725.5 | 19,895.5 | 1.09× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 765.1 | 700.4 | 1.09× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 885.5 | 810.0 | 1.09× faster |
| searchsorted | 1,024 elements | 13,636.9 | 12,474.2 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,541.0 | 28,828.4 | 1.09× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,580.7 | 28,854.6 | 1.09× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 20,528.0 | 18,751.7 | 1.09× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 17,530.6 | 16,000.9 | 1.10× faster |
| log10 | 1,024 elements | 9,394.4 | 8,568.4 | 1.10× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 745.5 | 679.9 | 1.10× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 678.4 | 618.3 | 1.10× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,049.4 | 22,819.7 | 1.10× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 771.1 | 702.4 | 1.10× faster |
| log2 | 1,024 elements | 7,438.3 | 6,772.7 | 1.10× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 196,456.0 | 178,786.1 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,824.9 | 1,660.5 | 1.10× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,891.9 | 12,635.2 | 1.10× faster |
| Contour: isfinite all | 2,048 elements | 1,511.3 | 1,374.3 | 1.10× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,711.3 | 28,836.0 | 1.10× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 819.5 | 745.1 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,093.1 | 19,171.0 | 1.10× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,151.7 | 51,878.0 | 1.10× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,109.7 | 22,791.0 | 1.10× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,173.3 | 51,884.7 | 1.10× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 25,870.0 | 23,472.7 | 1.10× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,578.6 | 5,963.6 | 1.10× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,106,229.6 | 1,002,329.2 | 1.10× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 740.1 | 669.9 | 1.10× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 818.8 | 740.6 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,490.3 | 23,947.7 | 1.11× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,683.0 | 9,657.3 | 1.11× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 49,036.0 | 44,326.7 | 1.11× faster |
| integer operator.less | 1,024 elements, int64 | 701.6 | 634.0 | 1.11× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 25,074.6 | 22,656.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 25,674.3 | 23,188.3 | 1.11× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 642.4 | 580.1 | 1.11× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,768.1 | 1,596.3 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,752.3 | 68,365.1 | 1.11× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 832.5 | 751.3 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 141.0 | 127.1 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 740.9 | 668.3 | 1.11× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 18,415.4 | 16,600.9 | 1.11× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 825.5 | 743.5 | 1.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,295.6 | 2,968.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,780.3 | 2,500.9 | 1.11× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 68,823.0 | 61,863.6 | 1.11× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 829.1 | 744.8 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 832.9 | 747.8 | 1.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,374.4 | 20,983.3 | 1.11× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 49,067.0 | 44,031.3 | 1.11× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 271.7 | 243.8 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 130.7 | 117.2 | 1.11× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,211,648.4 | 1,086,512.4 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 74,696.6 | 66,963.1 | 1.12× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,211.3 | 1,084.0 | 1.12× faster |
| cos | 1,024 elements | 7,656.9 | 6,846.5 | 1.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,280.3 | 2,932.0 | 1.12× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 836.3 | 747.2 | 1.12× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 1,056.3 | 943.7 | 1.12× faster |
| Contour: read-only buffer | 36 × 2, float64 | 517.5 | 462.2 | 1.12× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 743.8 | 664.0 | 1.12× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 709.8 | 632.7 | 1.12× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 712.7 | 634.9 | 1.12× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,134,461.0 | 1,009,478.0 | 1.12× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 816.1 | 726.2 | 1.12× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 737.6 | 656.2 | 1.12× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,268.6 | 13,583.4 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,678.0 | 19,280.0 | 1.12× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 712.4 | 633.2 | 1.13× faster |
| Array method: tolist | 3 elements | 130.8 | 116.1 | 1.13× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 729.7 | 646.9 | 1.13× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,412.6 | 20,738.4 | 1.13× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,319.8 | 13,567.4 | 1.13× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 101,635.0 | 89,976.7 | 1.13× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 101,583.9 | 89,829.6 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 26,110.2 | 23,083.9 | 1.13× faster |
| arcsin | 1,024 elements | 6,341.8 | 5,603.7 | 1.13× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 716.7 | 632.7 | 1.13× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,533.1 | 4,000.9 | 1.13× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 861.7 | 760.5 | 1.13× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 717.7 | 633.2 | 1.13× faster |
| isfinite | 3 elements | 387.0 | 341.2 | 1.13× faster |
| Array method: transpose | 1,024 elements | 234.5 | 206.6 | 1.14× faster |
| Array method: transpose | 3 elements | 241.3 | 212.5 | 1.14× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,016.1 | 24,654.1 | 1.14× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,179,565.2 | 1,036,808.0 | 1.14× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 851.2 | 747.9 | 1.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,628.0 | 1,429.9 | 1.14× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 27,063.7 | 23,764.8 | 1.14× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 102,083.4 | 89,481.3 | 1.14× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 722.0 | 632.6 | 1.14× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 334,603.4 | 293,019.9 | 1.14× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 603,021.8 | 527,646.6 | 1.14× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,140,357.0 | 997,156.6 | 1.14× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 102,468.4 | 89,568.0 | 1.14× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 728.6 | 636.2 | 1.15× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,955.6 | 27,028.4 | 1.15× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,200,566.6 | 1,046,791.6 | 1.15× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 530.3 | 462.2 | 1.15× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 744.9 | 649.2 | 1.15× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 717.9 | 625.1 | 1.15× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,643.7 | 2,301.9 | 1.15× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,192.3 | 1,908.8 | 1.15× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,932.8 | 12,109.9 | 1.15× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 13,744.5 | 11,929.1 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,956.9 | 14,716.1 | 1.15× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,478.5 | 3,017.4 | 1.15× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 543,027.4 | 470,233.6 | 1.15× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 751.2 | 650.5 | 1.15× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,195,898.4 | 1,035,324.4 | 1.16× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,440.6 | 21,156.0 | 1.16× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,382.0 | 23,694.7 | 1.16× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,448.3 | 22,883.4 | 1.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,571.0 | 11,737.1 | 1.16× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 101,787.3 | 87,972.0 | 1.16× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 611,814.4 | 528,744.2 | 1.16× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,177.4 | 12,248.8 | 1.16× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 861.1 | 743.9 | 1.16× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,197.4 | 1,897.6 | 1.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 735.5 | 635.1 | 1.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 25,406.4 | 21,935.3 | 1.16× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 13,760.7 | 11,878.9 | 1.16× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 101,773.4 | 87,853.4 | 1.16× faster |
| Arguments: tobytes order | 8 × 3, float64 | 362.8 | 312.8 | 1.16× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,442.0 | 1,242.9 | 1.16× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 720.8 | 620.9 | 1.16× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 535.9 | 461.6 | 1.16× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,043.4 | 12,086.8 | 1.16× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,620.5 | 11,718.5 | 1.16× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,599.5 | 13,419.4 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 25,496.7 | 21,931.3 | 1.16× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 25,425.0 | 21,862.7 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,502.9 | 4,731.2 | 1.16× faster |
| take | 1,024 elements | 2,313.4 | 1,986.5 | 1.16× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 56,394.0 | 48,410.3 | 1.16× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,276.4 | 12,253.1 | 1.17× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 56,425.0 | 48,413.6 | 1.17× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,664.6 | 6,570.9 | 1.17× faster |
| integer operator.greater | 1,024 elements, int64 | 739.9 | 634.2 | 1.17× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 13,998.4 | 11,991.6 | 1.17× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 19,783.9 | 16,947.6 | 1.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,490.3 | 2,987.3 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,509.9 | 4,709.8 | 1.17× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 807.2 | 689.7 | 1.17× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,689.5 | 6,569.3 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 136.3 | 116.4 | 1.17× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 101,868.7 | 86,968.7 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,206.1 | 1,029.0 | 1.17× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 101,911.4 | 86,943.3 | 1.17× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 13,994.6 | 11,938.9 | 1.17× faster |
| mean: empty rows | 10,000 elements | 13,982.1 | 11,926.5 | 1.17× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 860.3 | 733.0 | 1.17× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,387.5 | 2,884.6 | 1.17× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 763.7 | 650.3 | 1.17× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,635.4 | 5,649.7 | 1.17× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,627.5 | 10,751.5 | 1.17× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 888.0 | 755.8 | 1.18× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,964.6 | 7,628.4 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,090.0 | 927.5 | 1.18× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,588.2 | 1,350.6 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,540.5 | 3,008.5 | 1.18× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 18,918.3 | 16,068.0 | 1.18× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 10,077.1 | 8,556.8 | 1.18× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 546,838.0 | 464,265.4 | 1.18× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,063.4 | 8,539.5 | 1.18× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,621.6 | 48,047.3 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 188.7 | 160.1 | 1.18× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,241.8 | 1,901.2 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 25,876.7 | 21,942.7 | 1.18× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 763.3 | 647.1 | 1.18× faster |
| integer power | 1,024 elements, int64 | 2,405.3 | 2,038.5 | 1.18× faster |
| Array method: reshape | 1,024 elements | 208.5 | 176.6 | 1.18× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 807.3 | 683.9 | 1.18× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 863.7 | 731.6 | 1.18× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,102.1 | 17,022.8 | 1.18× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 21,589.0 | 18,266.3 | 1.18× faster |
| integer pow | 1,024 elements, int64 | 2,406.0 | 2,034.1 | 1.18× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 879.4 | 743.4 | 1.18× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 26,235.2 | 22,170.3 | 1.18× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,042.3 | 880.0 | 1.18× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,875.0 | 48,008.4 | 1.18× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,568.3 | 17,354.2 | 1.19× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,288.1 | 2,774.2 | 1.19× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,786.1 | 7,411.8 | 1.19× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,441.6 | 2,901.9 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,550.1 | 14,796.0 | 1.19× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,434.3 | 2,894.9 | 1.19× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,228.5 | 1,878.2 | 1.19× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 34,913.6 | 29,418.8 | 1.19× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,882.6 | 13,380.9 | 1.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,763.6 | 2,327.1 | 1.19× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 741.9 | 624.5 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.2 | 123.0 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,019.4 | 857.5 | 1.19× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 746.6 | 627.9 | 1.19× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 16,848.5 | 14,164.9 | 1.19× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,772.3 | 6,533.7 | 1.19× faster |
| integer maximum | 1,024 elements, int64 | 785.7 | 660.3 | 1.19× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,056.5 | 8,450.7 | 1.19× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,509.7 | 17,224.3 | 1.19× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 1,341.0 | 1,126.0 | 1.19× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,056.0 | 886.6 | 1.19× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,336,724.0 | 1,121,807.8 | 1.19× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 26,214.3 | 21,982.0 | 1.19× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,894.9 | 14,165.4 | 1.19× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,202.4 | 1,846.3 | 1.19× faster |
| Arguments: array copy | 512 × 3, float64 | 148.0 | 124.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 283.8 | 237.7 | 1.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,025.8 | 8,395.2 | 1.19× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,920.6 | 14,165.9 | 1.19× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 910.7 | 762.2 | 1.19× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,063.6 | 3,399.0 | 1.20× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 16,933.1 | 14,153.9 | 1.20× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 812.8 | 679.3 | 1.20× faster |
| isclose | 128 × 128, strided float64, broadcast column | 67,897.7 | 56,739.4 | 1.20× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,020.0 | 61,018.7 | 1.20× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,149.4 | 8,479.6 | 1.20× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,435.4 | 4,539.3 | 1.20× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 1,620.8 | 1,353.2 | 1.20× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,409.0 | 12,026.8 | 1.20× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 741.7 | 619.0 | 1.20× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,156.4 | 11,814.4 | 1.20× faster |
| Array method: tobytes | 3 elements | 109.2 | 91.1 | 1.20× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,061.3 | 8,393.6 | 1.20× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,137.6 | 11,793.4 | 1.20× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,330,811.6 | 1,109,073.2 | 1.20× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 13,979.4 | 11,648.0 | 1.20× faster |
| exp | 1,024 elements | 6,026.2 | 5,013.5 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,802.9 | 13,978.5 | 1.20× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,850.0 | 9,019.3 | 1.20× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,479.8 | 12,036.2 | 1.20× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 970.9 | 806.1 | 1.20× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 331,441.6 | 275,155.1 | 1.20× faster |
| sin | 1,024 elements | 7,931.6 | 6,582.9 | 1.20× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 19,981.8 | 16,581.9 | 1.21× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 712.4 | 591.1 | 1.21× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 742.0 | 615.6 | 1.21× faster |
| integer operator.power | 1,024 elements, int64 | 2,449.7 | 2,031.7 | 1.21× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 18,369.9 | 15,217.0 | 1.21× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,910.3 | 3,234.0 | 1.21× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 701.4 | 580.0 | 1.21× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,916.7 | 13,987.8 | 1.21× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,797.7 | 28,750.1 | 1.21× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 73,489.0 | 60,699.3 | 1.21× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,315.8 | 11,810.4 | 1.21× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 533.7 | 439.7 | 1.21× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 435.7 | 358.9 | 1.21× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 761.9 | 627.1 | 1.21× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,190.8 | 11,678.0 | 1.22× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,214.4 | 10,046.1 | 1.22× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,486.1 | 4,509.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,852.1 | 3,165.9 | 1.22× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,225.8 | 1,829.2 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,757.2 | 2,265.6 | 1.22× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,371.5 | 8,510.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 959.6 | 786.5 | 1.22× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 221,387.0 | 181,434.6 | 1.22× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,013.9 | 9,842.7 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 992.0 | 812.1 | 1.22× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,221.9 | 8,366.4 | 1.22× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 536.9 | 439.5 | 1.22× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,603.7 | 5,400.8 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 906.1 | 740.5 | 1.22× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,253.8 | 10,013.2 | 1.22× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 711.6 | 581.3 | 1.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,460.0 | 20,796.7 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 812.6 | 662.5 | 1.23× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,602.0 | 20,046.0 | 1.23× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 820.9 | 668.8 | 1.23× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,284.0 | 1,860.9 | 1.23× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,157.2 | 942.8 | 1.23× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,184.5 | 3,408.1 | 1.23× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 711.3 | 579.0 | 1.23× faster |
| Arguments: bincount minlength | 512 elements | 918.7 | 747.5 | 1.23× faster |
| allclose | 128 × 128, strided float64, broadcast column | 70,447.6 | 57,300.2 | 1.23× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,674.0 | 3,796.7 | 1.23× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,362.7 | 1,106.8 | 1.23× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 990.0 | 803.0 | 1.23× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 222,921.0 | 180,815.2 | 1.23× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 729.7 | 591.5 | 1.23× faster |
| Arguments: identity dtype | 512 × 512, int64 | 46,264.3 | 37,439.2 | 1.24× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 448.3 | 362.7 | 1.24× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,297.3 | 1,858.4 | 1.24× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,311.7 | 1,870.0 | 1.24× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,627.4 | 5,360.9 | 1.24× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 714.7 | 578.1 | 1.24× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,261.5 | 11,517.3 | 1.24× faster |
| count nonzero | 1,024 elements | 796.9 | 642.7 | 1.24× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 859.6 | 692.5 | 1.24× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,382.4 | 1,113.1 | 1.24× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,232.3 | 2,601.7 | 1.24× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,051.1 | 845.8 | 1.24× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,556.3 | 6,075.2 | 1.24× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 802.7 | 644.9 | 1.24× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,331.6 | 2,673.7 | 1.25× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,947.7 | 10,387.2 | 1.25× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 35,160.7 | 28,207.4 | 1.25× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,091.5 | 9,692.6 | 1.25× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 26,137.0 | 20,951.3 | 1.25× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 26,206.5 | 20,984.7 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,512.2 | 8,415.9 | 1.25× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 720.9 | 576.8 | 1.25× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 66,030.7 | 52,804.6 | 1.25× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,752.2 | 6,191.2 | 1.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,102.6 | 2,476.7 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 940.6 | 750.9 | 1.25× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,579.6 | 6,049.6 | 1.25× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,678.0 | 3,732.8 | 1.25× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,688.1 | 11,694.3 | 1.26× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,941.8 | 3,137.4 | 1.26× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 1,411.1 | 1,123.0 | 1.26× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 26,468.5 | 21,054.2 | 1.26× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,714.5 | 6,133.3 | 1.26× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,908.5 | 3,900.6 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,434.3 | 20,178.7 | 1.26× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,062.6 | 842.9 | 1.26× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,603.6 | 8,409.5 | 1.26× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,319.0 | 5,008.7 | 1.26× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,868.1 | 11,779.6 | 1.26× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,814.9 | 3,813.6 | 1.26× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,780.6 | 3,785.0 | 1.26× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 938.5 | 743.0 | 1.26× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,586.0 | 29,749.2 | 1.26× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,390.7 | 4,266.3 | 1.26× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,871.5 | 3,852.2 | 1.26× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,803.4 | 3,006.9 | 1.26× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,632.5 | 3,660.9 | 1.27× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 576,956.4 | 455,901.0 | 1.27× faster |
| sqrt | 1,024 elements | 1,138.1 | 898.1 | 1.27× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 890.3 | 702.5 | 1.27× faster |
| squared length | 16,384 values, packed bool | 1,026.0 | 809.5 | 1.27× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,679.9 | 5,269.9 | 1.27× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,544.5 | 8,317.8 | 1.27× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 17,208.2 | 13,572.0 | 1.27× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,395.4 | 1,100.5 | 1.27× faster |
| count nonzero | 16,384 values, packed bool | 1,026.5 | 809.3 | 1.27× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,400.7 | 13,704.8 | 1.27× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 18,996.7 | 14,951.3 | 1.27× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,671.1 | 8,397.4 | 1.27× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,562.2 | 8,306.1 | 1.27× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,895.7 | 3,849.5 | 1.27× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 869.4 | 683.3 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,345.8 | 8,120.7 | 1.27× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 454.3 | 356.6 | 1.27× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,469.8 | 13,706.2 | 1.27× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 333,541.3 | 261,668.9 | 1.27× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,744.5 | 2,151.4 | 1.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,942.0 | 2,304.6 | 1.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,348.5 | 8,105.4 | 1.28× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,704.0 | 8,380.0 | 1.28× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,696.4 | 5,242.0 | 1.28× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,415.0 | 4,230.5 | 1.28× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 18,201.3 | 14,216.7 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,508.9 | 9,768.5 | 1.28× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 754.2 | 588.8 | 1.28× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 894.0 | 697.0 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,262.1 | 2,543.2 | 1.28× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 451.6 | 352.0 | 1.28× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 589,576.8 | 459,348.4 | 1.28× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,891.1 | 6,919.2 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,527.6 | 9,748.0 | 1.29× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 61,253.3 | 47,628.4 | 1.29× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 18,234.6 | 14,177.4 | 1.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,253.8 | 2,527.9 | 1.29× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 18,246.0 | 14,147.7 | 1.29× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 731.5 | 567.2 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 868.1 | 673.0 | 1.29× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 691.9 | 535.5 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,876.6 | 2,224.8 | 1.29× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 554.9 | 429.2 | 1.29× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,839.6 | 8,381.8 | 1.29× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,725.1 | 5,193.9 | 1.29× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,995.9 | 9,259.2 | 1.30× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,124.4 | 9,349.5 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,043.6 | 804.7 | 1.30× faster |
| sign | 1,024 elements | 1,174.9 | 905.6 | 1.30× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 39,696.5 | 30,561.1 | 1.30× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,244.2 | 10,960.9 | 1.30× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,094.8 | 9,304.5 | 1.30× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,031.7 | 793.6 | 1.30× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,047.8 | 805.7 | 1.30× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 19,596.4 | 15,058.2 | 1.30× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 505.5 | 388.1 | 1.30× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,611.4 | 8,910.8 | 1.30× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 1,504.3 | 1,153.7 | 1.30× faster |
| Output reuse: logical xor **Below 2.0×** | 512 × 3, float64 | 2,040.2 | 1,563.1 | 1.31× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 17,729.0 | 13,576.0 | 1.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,237.3 | 2,478.1 | 1.31× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 846.6 | 647.8 | 1.31× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,434.8 | 9,512.6 | 1.31× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 604.4 | 462.3 | 1.31× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 727.2 | 555.8 | 1.31× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,897.2 | 8,323.9 | 1.31× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,393.0 | 9,452.0 | 1.31× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,955.4 | 3,779.4 | 1.31× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 576.6 | 439.7 | 1.31× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,849.7 | 119,585.9 | 1.31× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 867.8 | 661.6 | 1.31× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,106,341.1 | 842,717.7 | 1.31× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,512.0 | 52,938.0 | 1.31× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,902.6 | 10,584.2 | 1.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,922.6 | 2,224.4 | 1.31× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,033.6 | 119,469.0 | 1.31× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 70,210.3 | 53,402.0 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,907.9 | 2,971.6 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,893.0 | 53,143.7 | 1.32× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 759.2 | 577.1 | 1.32× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,257.2 | 955.3 | 1.32× faster |
| integer absolute | 1,024 elements, int64 | 629.5 | 477.9 | 1.32× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 553,143.4 | 419,850.6 | 1.32× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 579.1 | 439.5 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,964.8 | 6,043.8 | 1.32× faster |
| integer abs | 1,024 elements, int64 | 632.5 | 480.0 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.7 | 121.8 | 1.32× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,967.7 | 53,013.7 | 1.32× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,313.0 | 7,052.0 | 1.32× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 8,184.1 | 6,196.8 | 1.32× faster |
| argmax | 1,024 elements | 1,149.3 | 870.2 | 1.32× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 776.3 | 587.2 | 1.32× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 16,913.4 | 12,766.2 | 1.32× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,338.2 | 1,010.0 | 1.32× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,371.2 | 1,788.6 | 1.33× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 68,768.5 | 51,800.4 | 1.33× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,100.8 | 6,851.2 | 1.33× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 16,979.0 | 12,767.4 | 1.33× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 587.3 | 440.7 | 1.33× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,712.7 | 5,032.9 | 1.33× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,036.1 | 776.8 | 1.33× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,744.3 | 5,806.2 | 1.33× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 565,273.8 | 423,560.6 | 1.33× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 728.1 | 545.4 | 1.33× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,221.4 | 15,145.2 | 1.34× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 112,325.3 | 84,104.2 | 1.34× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 999.5 | 748.3 | 1.34× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,157.5 | 6,850.4 | 1.34× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,255,698.3 | 939,107.7 | 1.34× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 112,287.5 | 83,944.9 | 1.34× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,259,186.3 | 940,853.0 | 1.34× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,994.8 | 2,983.9 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,295.5 | 1,714.4 | 1.34× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,612.0 | 7,922.7 | 1.34× faster |
| logical xor | 1,024 elements | 1,604.7 | 1,197.4 | 1.34× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,149.5 | 13,542.5 | 1.34× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 743.9 | 554.9 | 1.34× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 548,027.6 | 408,832.0 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 149.9 | 111.8 | 1.34× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 528.7 | 394.0 | 1.34× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,427.6 | 7,768.9 | 1.34× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 590.7 | 439.6 | 1.34× faster |
| logical and | 1,024 elements | 1,620.0 | 1,205.3 | 1.34× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 857.7 | 637.7 | 1.34× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 121,064.3 | 89,924.7 | 1.35× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,736.8 | 5,003.7 | 1.35× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,410.5 | 6,985.8 | 1.35× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 817.3 | 605.6 | 1.35× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,279.7 | 13,535.9 | 1.35× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 19,447.2 | 14,399.9 | 1.35× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 458.1 | 339.2 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 119,961.6 | 88,809.3 | 1.35× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 1,361.4 | 1,007.6 | 1.35× faster |
| Column-major output: add | 99 × 331, float64, transposed | 17,273.9 | 12,782.6 | 1.35× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,758.1 | 5,000.4 | 1.35× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,806.4 | 5,035.5 | 1.35× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,812.6 | 2,818.8 | 1.35× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,836.8 | 10,229.7 | 1.35× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 119,676.7 | 88,458.6 | 1.35× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,070.5 | 791.2 | 1.35× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,536.3 | 9,263.5 | 1.35× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 273.0 | 201.4 | 1.36× faster |
| logical or | 1,024 elements | 1,642.2 | 1,211.0 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,935.1 | 52,302.6 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,766.0 | 7,934.1 | 1.36× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,204.6 | 9,729.7 | 1.36× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 18,146.6 | 13,369.0 | 1.36× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,335.7 | 89,334.4 | 1.36× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 18,284.4 | 13,456.4 | 1.36× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 553,224.8 | 406,997.4 | 1.36× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,659.2 | 7,841.6 | 1.36× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 121,158.4 | 89,127.3 | 1.36× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 121,169.3 | 89,128.3 | 1.36× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,429.8 | 7,670.9 | 1.36× faster |
| integer multiply | 1,024 elements, int64 | 761.2 | 559.7 | 1.36× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,616.3 | 4,861.2 | 1.36× faster |
| Arguments: empty dtype | 8 × 3, int64 | 268.9 | 197.5 | 1.36× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 62,755.0 | 46,087.7 | 1.36× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 120,844.3 | 88,741.4 | 1.36× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,614.1 | 7,788.1 | 1.36× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,453.0 | 89,099.3 | 1.36× faster |
| Array method: reshape | 3 elements | 208.6 | 153.0 | 1.36× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,850.7 | 2,820.4 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,537.0 | 7,716.6 | 1.37× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,455.3 | 9,120.2 | 1.37× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,812.6 | 9,380.0 | 1.37× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,102.9 | 5,931.4 | 1.37× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,630.4 | 55,358.7 | 1.37× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,656.3 | 10,725.9 | 1.37× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,624.0 | 4,847.4 | 1.37× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,624.0 | 15,088.0 | 1.37× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,760.0 | 7,869.5 | 1.37× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 63,051.0 | 46,066.7 | 1.37× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,864.2 | 2,822.5 | 1.37× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,329.0 | 403,288.5 | 1.37× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,255.4 | 54,948.3 | 1.37× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,366.9 | 402,935.1 | 1.37× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,365.0 | 402,891.6 | 1.37× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,955.7 | 403,117.1 | 1.37× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,595.9 | 402,828.0 | 1.37× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 331,828.7 | 241,873.9 | 1.37× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,997.0 | 402,951.9 | 1.37× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,101.2 | 802.2 | 1.37× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,479.2 | 1,805.3 | 1.37× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,711.8 | 5,613.5 | 1.37× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,083.5 | 786.9 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,213.1 | 2,331.2 | 1.38× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 243,560.6 | 176,701.6 | 1.38× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,279.1 | 9,626.0 | 1.38× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,068.1 | 12,369.6 | 1.38× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,493.5 | 1,082.2 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,422.9 | 1,030.5 | 1.38× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,130.0 | 12,404.1 | 1.38× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 3,449.2 | 2,497.1 | 1.38× faster |
| integer operator.absolute | 1,024 elements, int64 | 624.2 | 451.9 | 1.38× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,485.0 | 54,607.0 | 1.38× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,213.3 | 55,084.7 | 1.38× faster |
| Array method: ravel | 1,024 elements | 142.3 | 102.8 | 1.38× faster |
| hypot | 1,024 elements | 9,173.5 | 6,616.7 | 1.39× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,526.8 | 9,033.9 | 1.39× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 52,388.6 | 37,769.2 | 1.39× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 61,347.3 | 44,222.0 | 1.39× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,034.8 | 745.6 | 1.39× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 17,761.0 | 12,779.1 | 1.39× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 61,333.6 | 44,124.0 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,991.2 | 3,586.6 | 1.39× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 122,605.0 | 88,082.3 | 1.39× faster |
| Array method: ravel | 3 elements | 143.0 | 102.7 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,258.2 | 2,339.6 | 1.39× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 17,840.8 | 12,808.5 | 1.39× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,913.2 | 7,831.5 | 1.39× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,257.0 | 12,376.6 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,005.6 | 2,154.6 | 1.40× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 122,848.0 | 88,059.7 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,040.1 | 3,608.2 | 1.40× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,962.3 | 7,845.7 | 1.40× faster |
| Arguments: ravel multi index modes | 8 elements | 1,030.2 | 737.2 | 1.40× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,129.8 | 2,953.7 | 1.40× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,541.8 | 8,968.0 | 1.40× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,013.8 | 5,729.9 | 1.40× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,143.7 | 9,395.3 | 1.40× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 119,307.0 | 85,267.6 | 1.40× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,238.5 | 13,018.1 | 1.40× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 119,324.0 | 85,080.0 | 1.40× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,009.3 | 718.9 | 1.40× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,739.7 | 9,785.4 | 1.40× faster |
| zeros | 1,024 elements | 272.2 | 193.4 | 1.41× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 119,562.6 | 84,960.0 | 1.41× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 119,633.7 | 84,971.7 | 1.41× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,529.0 | 1,085.5 | 1.41× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,908.1 | 18,369.5 | 1.41× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,203.2 | 1,561.0 | 1.41× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 436.0 | 308.7 | 1.41× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,934.6 | 1,369.3 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,642.7 | 3,285.2 | 1.41× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 371,657.0 | 262,860.0 | 1.41× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,156.2 | 10,714.6 | 1.41× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 880.4 | 621.0 | 1.42× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,158.2 | 6,460.4 | 1.42× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,421.2 | 5,938.5 | 1.42× faster |
| sqrt out **Below 2.0×** | 512 elements | 784.6 | 553.3 | 1.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,117.0 | 1,491.5 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,147.6 | 2,217.1 | 1.42× faster |
| integer mod | 1,024 elements, int64 | 8,471.4 | 5,965.2 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,186.9 | 2,243.8 | 1.42× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,084.6 | 763.5 | 1.42× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,420.4 | 5,927.6 | 1.42× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,811.0 | 17,463.5 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,117.7 | 2,193.1 | 1.42× faster |
| integer remainder | 1,024 elements, int64 | 8,479.5 | 5,964.0 | 1.42× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,246.0 | 2,983.5 | 1.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,471.6 | 1,735.3 | 1.42× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,373.0 | 10,788.9 | 1.42× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,443.0 | 85,223.3 | 1.42× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,550.7 | 85,279.3 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,622.2 | 3,241.4 | 1.43× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,263.2 | 2,986.5 | 1.43× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,069.4 | 6,352.8 | 1.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,078.0 | 6,358.4 | 1.43× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,862.1 | 3,404.0 | 1.43× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,387.2 | 3,770.4 | 1.43× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 579.5 | 405.5 | 1.43× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 841.9 | 588.8 | 1.43× faster |
| Array method: astype | 1,024 elements | 826.6 | 577.5 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,749.2 | 1,221.9 | 1.43× faster |
| Contour: bound column add | 1,000 × 2, float64 | 802.4 | 560.2 | 1.43× faster |
| nonzero | 1,024 elements | 2,932.2 | 2,046.3 | 1.43× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,885.5 | 3,398.2 | 1.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,152.4 | 6,359.6 | 1.44× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,227.6 | 9,190.4 | 1.44× faster |
| round.decimals | 1,024 elements | 3,617.2 | 2,513.1 | 1.44× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 343.1 | 238.3 | 1.44× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 688.0 | 477.4 | 1.44× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,200.4 | 5,690.0 | 1.44× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,603.9 | 5,966.4 | 1.44× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 907.8 | 629.3 | 1.44× faster |
| logical not | 1,024 elements | 1,097.6 | 759.9 | 1.44× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,044.1 | 9,027.1 | 1.45× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,510.5 | 5,194.3 | 1.45× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,444.1 | 4,453.6 | 1.45× faster |
| interp.periodic | 1,024 elements | 39,407.2 | 27,208.7 | 1.45× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 491.6 | 339.2 | 1.45× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,366.9 | 3,702.7 | 1.45× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,368.2 | 10,597.9 | 1.45× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 4,963.4 | 3,422.2 | 1.45× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 7,336.0 | 5,050.3 | 1.45× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,275.9 | 11,893.0 | 1.45× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,487.6 | 1,711.9 | 1.45× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 858,761.2 | 590,808.2 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,561.2 | 3,136.5 | 1.45× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 8,984.1 | 6,176.9 | 1.45× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 15,278.1 | 10,499.9 | 1.46× faster |
| around.decimals | 1,024 elements | 3,631.3 | 2,492.6 | 1.46× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 7,510.0 | 5,151.4 | 1.46× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 15,309.9 | 10,487.7 | 1.46× faster |
| minimum | 512 × 1, float64 | 657.3 | 450.0 | 1.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,119.5 | 2,813.5 | 1.46× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,227.3 | 11,758.9 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,070.5 | 6,180.9 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,079.1 | 6,184.4 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 150,884.7 | 102,724.6 | 1.47× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 150,520.4 | 102,388.1 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,210.5 | 6,257.6 | 1.47× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,572.7 | 3,784.1 | 1.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,114.4 | 6,178.4 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 150,538.7 | 101,996.0 | 1.48× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,305.0 | 13,756.2 | 1.48× faster |
| float64 | scalar 3 | 136.3 | 92.3 | 1.48× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,122.5 | 6,174.7 | 1.48× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,116.5 | 6,170.6 | 1.48× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,270.6 | 5,597.6 | 1.48× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 150,817.0 | 101,907.0 | 1.48× faster |
| linalg.det | 32 × 32 | 9,667.4 | 6,528.6 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,261.7 | 2,877.0 | 1.48× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,606.4 | 4,458.9 | 1.48× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,190.6 | 5,527.7 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,299.1 | 876.5 | 1.48× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 150,739.3 | 101,661.7 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 150,640.3 | 101,582.7 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,991.7 | 101,140.9 | 1.48× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 1,420.7 | 957.9 | 1.48× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,020.5 | 688.0 | 1.48× faster |
| float64 | scalar 1,024 | 137.3 | 92.5 | 1.48× faster |
| determinant | 32 × 32 | 9,701.0 | 6,527.4 | 1.49× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 648.4 | 436.1 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,054.3 | 3,393.7 | 1.49× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,010.9 | 1,350.1 | 1.49× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,785,330.0 | 1,197,723.7 | 1.49× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 610,088.3 | 409,206.0 | 1.49× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,209.2 | 8,182.9 | 1.49× faster |
| divide | 1,024 elements | 984.7 | 660.0 | 1.49× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,421.4 | 2,292.3 | 1.49× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 607,682.0 | 406,906.0 | 1.49× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 328.5 | 219.8 | 1.49× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,131.9 | 6,110.4 | 1.49× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,787,516.0 | 1,195,240.6 | 1.50× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,335.2 | 13,593.7 | 1.50× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,142.8 | 6,110.0 | 1.50× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,023.7 | 1,352.4 | 1.50× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 612,818.0 | 409,287.7 | 1.50× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 549,074.3 | 366,620.0 | 1.50× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 614,713.7 | 410,017.3 | 1.50× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 641.4 | 427.6 | 1.50× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 551,080.6 | 367,403.3 | 1.50× faster |
| where(condition): 1d | 8 elements | 377.8 | 251.8 | 1.50× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 14,995.0 | 9,995.1 | 1.50× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,096.5 | 8,062.5 | 1.50× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,606.7 | 3,069.7 | 1.50× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 642.8 | 428.1 | 1.50× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,153.6 | 6,094.9 | 1.50× faster |
| Column-major output: add | 128 × 256, float64, transposed | 19,017.2 | 12,660.2 | 1.50× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,604.2 | 3,062.5 | 1.50× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 151,368.3 | 100,448.0 | 1.51× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,272.2 | 8,143.5 | 1.51× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 852.8 | 565.6 | 1.51× faster |
| true divide | 1,024 elements | 995.5 | 660.0 | 1.51× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 547,195.3 | 362,589.6 | 1.51× faster |
| iterable | 3 elements | 130.3 | 86.3 | 1.51× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 644.7 | 426.8 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,070.2 | 3,354.8 | 1.51× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 633.8 | 419.0 | 1.51× faster |
| around | 1,024 elements | 1,386.0 | 916.1 | 1.51× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 546,076.6 | 360,659.7 | 1.51× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,414.9 | 934.4 | 1.51× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,352.4 | 893.0 | 1.51× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,193.4 | 8,045.4 | 1.52× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 313,009.4 | 206,418.0 | 1.52× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 559,728.7 | 369,089.0 | 1.52× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 553.6 | 364.9 | 1.52× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,257.6 | 2,806.0 | 1.52× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,658.6 | 3,070.1 | 1.52× faster |
| iterable | 1,024 elements | 131.4 | 86.5 | 1.52× faster |
| arange: bool | 1 elements | 321.5 | 211.5 | 1.52× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 552,325.0 | 363,008.0 | 1.52× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 318,646.8 | 209,207.4 | 1.52× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,919.3 | 104,988.1 | 1.52× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,033.4 | 1,333.9 | 1.52× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,329,846.4 | 6,775,573.2 | 1.52× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 548,150.3 | 359,082.7 | 1.53× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,770.1 | 3,776.0 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,052.1 | 32,752.4 | 1.53× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,753.6 | 3,110.5 | 1.53× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 538.5 | 352.2 | 1.53× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,536.9 | 5,577.4 | 1.53× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 339,032.2 | 221,476.6 | 1.53× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 553,085.4 | 361,058.7 | 1.53× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,722.6 | 3,080.7 | 1.53× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 667.1 | 435.0 | 1.53× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 403.9 | 263.4 | 1.53× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,699.4 | 3,063.8 | 1.53× faster |
| clip | 1,024 elements | 2,513.3 | 1,637.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,379.0 | 32,799.3 | 1.54× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 5,083.5 | 3,305.6 | 1.54× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 335,639.0 | 218,247.2 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,569.0 | 94,644.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,188.4 | 32,622.7 | 1.54× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,117.0 | 726.0 | 1.54× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,062.9 | 18,867.4 | 1.54× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 580.6 | 376.7 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 49,860.3 | 32,341.0 | 1.54× faster |
| where | 1,024 elements | 1,721.8 | 1,116.7 | 1.54× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,769.9 | 3,091.2 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 49,865.0 | 32,296.0 | 1.54× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,988.1 | 3,229.8 | 1.54× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,334.0 | 4,100.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 49,979.3 | 32,319.3 | 1.55× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,679.1 | 1,085.6 | 1.55× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,383.4 | 894.0 | 1.55× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,092.2 | 705.5 | 1.55× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,738.6 | 8,225.6 | 1.55× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,901.8 | 1,227.8 | 1.55× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 874.0 | 564.1 | 1.55× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,261.6 | 2,103.4 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 145,496.6 | 93,823.0 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,052.0 | 32,273.4 | 1.55× faster |
| arange: bool | 2 elements | 329.3 | 212.2 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,742.0 | 93,918.7 | 1.55× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 506.1 | 326.0 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,469.0 | 32,503.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,272.4 | 93,554.7 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 145,996.0 | 94,002.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,875.4 | 93,822.6 | 1.55× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,887.9 | 1,214.0 | 1.56× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,880.3 | 1,208.8 | 1.56× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,097.9 | 3,920.0 | 1.56× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,381.3 | 52,896.8 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 49,979.0 | 32,079.6 | 1.56× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,220.1 | 16,187.6 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,943.1 | 93,663.3 | 1.56× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,488.7 | 3,521.4 | 1.56× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 49,870.3 | 31,986.4 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,063.0 | 93,642.0 | 1.56× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,241.5 | 795.7 | 1.56× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,975.3 | 3,828.1 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,719.3 | 8,783.9 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,292.4 | 32,196.4 | 1.56× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,081.7 | 32,022.7 | 1.56× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,969.2 | 3,815.0 | 1.56× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 369,291.2 | 235,957.9 | 1.57× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 49,805.0 | 31,813.0 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 49,941.9 | 31,894.0 | 1.57× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,186.9 | 3,948.7 | 1.57× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 5,045.4 | 3,217.0 | 1.57× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 658.1 | 419.4 | 1.57× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 541.1 | 344.8 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,719.7 | 12,559.2 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 19,937.4 | 12,693.4 | 1.57× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 526.9 | 335.5 | 1.57× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,838.2 | 3,079.2 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 13,863.0 | 8,819.2 | 1.57× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 399,709.2 | 254,227.0 | 1.57× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,125.0 | 1,350.8 | 1.57× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,181.4 | 2,021.7 | 1.57× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,068.0 | 31,803.0 | 1.57× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 896.9 | 569.3 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,401.7 | 31,985.7 | 1.58× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,183.9 | 2,020.5 | 1.58× faster |
| integer negative | 1,024 elements, int64 | 530.1 | 336.1 | 1.58× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,768.2 | 3,022.7 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,004.1 | 12,672.1 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,785.7 | 12,533.1 | 1.58× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,391.7 | 3,415.1 | 1.58× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 370,721.4 | 234,800.4 | 1.58× faster |
| Column-major output: less | 15 × 9, float64, transposed | 513.1 | 324.9 | 1.58× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,095.4 | 2,593.6 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 13,932.3 | 8,822.6 | 1.58× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 509.2 | 322.3 | 1.58× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 513.5 | 324.8 | 1.58× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,199,384.6 | 3,287,586.8 | 1.58× faster |
| Column-major output: less | 16 × 8, float64, transposed | 506.3 | 320.1 | 1.58× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 507.6 | 320.8 | 1.58× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 567.8 | 358.9 | 1.58× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 508.5 | 321.4 | 1.58× faster |
| round | 1,024 elements | 1,369.9 | 865.6 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,263.3 | 12,802.4 | 1.58× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 523.6 | 330.8 | 1.58× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,400.5 | 2,148.2 | 1.58× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 507.7 | 320.7 | 1.58× faster |
| in-place floor divide | 1,024 elements | 2,037.5 | 1,284.5 | 1.59× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,419.6 | 3,416.7 | 1.59× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 753.7 | 475.1 | 1.59× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 645.3 | 406.7 | 1.59× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 527.2 | 332.1 | 1.59× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 262,488.7 | 164,994.0 | 1.59× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,594.5 | 4,144.8 | 1.59× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 262,375.0 | 164,783.3 | 1.59× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,252.0 | 15,220.0 | 1.59× faster |
| integer floor divide | 1,024 elements, int64 | 8,328.8 | 5,223.9 | 1.59× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,271.2 | 4,558.2 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 19,960.0 | 12,504.2 | 1.60× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 526.5 | 329.8 | 1.60× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,056.4 | 3,792.1 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,249.9 | 8,919.0 | 1.60× faster |
| arange: integer step float dtype | 576 elements | 766.8 | 479.8 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 685.1 | 428.5 | 1.60× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,703.0 | 1,065.0 | 1.60× faster |
| Arguments: empty dtype | 512 × 3, int64 | 331.5 | 207.1 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,717.4 | 12,313.4 | 1.60× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,175.9 | 164,962.0 | 1.60× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 261,837.7 | 163,392.3 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,806.0 | 8,614.4 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,025.6 | 12,487.9 | 1.60× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,293.5 | 4,548.1 | 1.60× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,442.4 | 1,522.9 | 1.60× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 263,794.3 | 164,454.7 | 1.60× faster |
| bitwise or | 1,024 elements | 670.4 | 417.8 | 1.60× faster |
| Arguments: sort axis | 512 × 3, float64 | 28,698.6 | 17,882.8 | 1.60× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,945,007.2 | 6,819,212.8 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,267.0 | 12,621.0 | 1.61× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 549.3 | 342.1 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,672.9 | 12,246.9 | 1.61× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,812.7 | 3,618.0 | 1.61× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 261,820.6 | 162,905.9 | 1.61× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 404.3 | 251.4 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 19,871.3 | 12,341.2 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,820.4 | 12,295.2 | 1.61× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,801.8 | 3,598.4 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,808.2 | 12,276.6 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 13,899.1 | 8,611.1 | 1.61× faster |
| operator.floordiv | 1,024 elements | 8,402.5 | 5,202.6 | 1.62× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 263,652.3 | 163,152.7 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,914.3 | 1,184.0 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,806.6 | 12,246.6 | 1.62× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,227.0 | 4,468.2 | 1.62× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 270,790.7 | 167,236.7 | 1.62× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,793.7 | 3,575.9 | 1.62× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,885.9 | 1,163.8 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 13,948.0 | 8,603.0 | 1.62× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,478.9 | 3,377.8 | 1.62× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,588.8 | 979.5 | 1.62× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 263,958.6 | 162,703.1 | 1.62× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,427.9 | 3,962.1 | 1.62× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,819.0 | 3,586.8 | 1.62× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,109.7 | 105,460.0 | 1.62× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 271,783.1 | 167,478.7 | 1.62× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 360,104.1 | 221,670.3 | 1.62× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,503.2 | 4,002.5 | 1.62× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 492.1 | 302.7 | 1.63× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 524.9 | 322.7 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,934.8 | 1,188.9 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,139.7 | 12,368.6 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 852.3 | 523.4 | 1.63× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,245.8 | 4,449.0 | 1.63× faster |
| Array method: astype | 3 elements | 317.7 | 194.9 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,202.6 | 8,707.0 | 1.63× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 526.2 | 322.3 | 1.63× faster |
| in-place true divide | 1,024 elements | 1,556.5 | 953.0 | 1.63× faster |
| Arguments: argsort axis | 512 × 3, float64 | 27,175.5 | 16,633.7 | 1.63× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,562.3 | 3,403.6 | 1.63× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,759.3 | 3,524.0 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,127.1 | 12,310.4 | 1.63× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 501.8 | 306.9 | 1.64× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,249.7 | 2,598.7 | 1.64× faster |
| Arguments: unique equal nan | 512 elements | 12,382.7 | 7,568.3 | 1.64× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 514.1 | 314.2 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,348.9 | 4,489.3 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,423.1 | 4,534.3 | 1.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 401.6 | 245.0 | 1.64× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,841.0 | 3,563.0 | 1.64× faster |
| empty | 3 elements | 169.6 | 103.4 | 1.64× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 361,497.3 | 220,336.7 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,446.4 | 4,536.3 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,438.2 | 4,530.2 | 1.64× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 504.8 | 307.4 | 1.64× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,947.5 | 3,618.8 | 1.64× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 270,369.7 | 164,474.0 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,468.7 | 4,541.7 | 1.64× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,988.2 | 3,031.5 | 1.65× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 271,280.7 | 164,814.0 | 1.65× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,043.5 | 17,644.5 | 1.65× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,256.0 | 23,237.0 | 1.65× faster |
| operator.divmod | 1,024 elements | 10,227.0 | 6,209.9 | 1.65× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 656.9 | 398.6 | 1.65× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 533.1 | 323.5 | 1.65× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,617.3 | 4,013.3 | 1.65× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,235.6 | 23,167.0 | 1.65× faster |
| bitwise xor | 1,024 elements | 691.7 | 419.1 | 1.65× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 914.6 | 554.1 | 1.65× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 511.2 | 309.7 | 1.65× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 15,183.5 | 9,196.4 | 1.65× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,475.5 | 3,921.8 | 1.65× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 4,041.6 | 2,446.3 | 1.65× faster |
| integer divmod | 1,024 elements, int64 | 10,168.9 | 6,153.8 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,359.6 | 4,452.3 | 1.65× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,982.7 | 3,616.2 | 1.65× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,509.1 | 1,516.5 | 1.65× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 500.3 | 302.3 | 1.65× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,629.8 | 3,401.9 | 1.65× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,376.8 | 3,849.5 | 1.66× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 384.5 | 232.1 | 1.66× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 15,550.0 | 9,385.3 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,379.1 | 4,451.7 | 1.66× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,035.0 | 53,108.1 | 1.66× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,405.6 | 3,260.6 | 1.66× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 511.0 | 308.2 | 1.66× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 4,054.6 | 2,444.4 | 1.66× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 15,271.5 | 9,192.0 | 1.66× faster |
| flatnonzero | 1,024 elements | 3,463.8 | 2,081.9 | 1.66× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 524.0 | 315.0 | 1.66× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 370,680.2 | 222,788.8 | 1.66× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,015.4 | 44,463.4 | 1.66× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,354.1 | 3,812.5 | 1.67× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 355,567.5 | 213,312.8 | 1.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,488,891.8 | 3,292,165.4 | 1.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,309.2 | 221,448.1 | 1.67× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,446.3 | 4,464.3 | 1.67× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,267.3 | 1,958.6 | 1.67× faster |
| Column-major output: square | 16 × 8, float64, transposed | 485.2 | 290.8 | 1.67× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,026.8 | 3,609.9 | 1.67× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 399.2 | 239.0 | 1.67× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,701.1 | 4,609.1 | 1.67× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 4,085.4 | 2,444.4 | 1.67× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 640.1 | 382.1 | 1.68× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,077.4 | 2,433.6 | 1.68× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,093.7 | 2,443.2 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 696.4 | 415.3 | 1.68× faster |
| squared length | 128 values, stepped bool | 287.5 | 171.4 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,742.1 | 4,614.4 | 1.68× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,321.3 | 3,171.3 | 1.68× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,555.1 | 926.6 | 1.68× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 520.6 | 310.1 | 1.68× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,035.1 | 3,593.1 | 1.68× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,965.5 | 3,550.8 | 1.68× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 475.5 | 283.0 | 1.68× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,480.5 | 3,258.4 | 1.68× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 6,458.9 | 3,839.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,606.9 | 4,521.0 | 1.68× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,532.8 | 3,876.4 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,532.5 | 909.0 | 1.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 700.2 | 415.1 | 1.69× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 672.5 | 398.7 | 1.69× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 981.3 | 581.7 | 1.69× faster |
| Arguments: bincount minlength | 8 elements | 431.1 | 255.3 | 1.69× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 476.9 | 281.9 | 1.69× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 151,806.4 | 89,623.0 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,662.6 | 4,521.2 | 1.69× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 712.2 | 420.1 | 1.70× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,011.4 | 2,954.8 | 1.70× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 633.1 | 373.3 | 1.70× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 636.8 | 374.3 | 1.70× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 520.5 | 305.8 | 1.70× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 650.4 | 381.9 | 1.70× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 172,103.9 | 101,059.5 | 1.70× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 538.2 | 315.9 | 1.70× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 627.6 | 368.3 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,475.6 | 865.4 | 1.71× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,102.4 | 3,577.6 | 1.71× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 518.7 | 303.5 | 1.71× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,405,440.8 | 3,163,205.6 | 1.71× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 152,005.0 | 88,949.4 | 1.71× faster |
| arcsinh | 3 elements | 407.8 | 238.5 | 1.71× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 638.3 | 372.5 | 1.71× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 502.7 | 293.2 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,155.6 | 673.5 | 1.72× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,933.3 | 1,708.3 | 1.72× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,361.2 | 1,955.8 | 1.72× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 526.3 | 306.1 | 1.72× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,236.5 | 719.2 | 1.72× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,244.6 | 723.8 | 1.72× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,070.3 | 58,177.1 | 1.72× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,527.0 | 2,631.4 | 1.72× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,259,543.7 | 731,853.4 | 1.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,174.7 | 682.4 | 1.72× faster |
| square | 1,024 elements | 670.6 | 389.4 | 1.72× faster |
| Column-major output: add | 16 × 8, float64, transposed | 534.6 | 310.3 | 1.72× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,254,725.7 | 728,024.0 | 1.72× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 39,885.3 | 23,136.0 | 1.72× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,188.0 | 688.9 | 1.72× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,320.4 | 3,085.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,438.2 | 1,992.8 | 1.73× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,696.2 | 7,347.4 | 1.73× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,259.3 | 1,886.1 | 1.73× faster |
| add | 1,024 elements | 754.1 | 436.3 | 1.73× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,327.8 | 1,924.9 | 1.73× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 513.1 | 296.7 | 1.73× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,483.0 | 857.5 | 1.73× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,011.7 | 23,135.0 | 1.73× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 503.2 | 290.8 | 1.73× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 493.5 | 285.0 | 1.73× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,049,243.4 | 6,380,285.6 | 1.73× faster |
| subtract | 1,024 elements | 700.3 | 404.1 | 1.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,750.5 | 7,356.3 | 1.73× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 930.6 | 536.7 | 1.73× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,373.4 | 50,941.7 | 1.73× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,430.5 | 824.6 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 446.2 | 257.1 | 1.74× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 447.4 | 257.7 | 1.74× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 468,438.2 | 269,501.5 | 1.74× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 326,790.5 | 187,999.3 | 1.74× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,161.7 | 668.2 | 1.74× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,583.4 | 2,633.9 | 1.74× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,063.0 | 1,185.5 | 1.74× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 13,035.3 | 7,490.5 | 1.74× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,354.3 | 3,076.1 | 1.74× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,938.3 | 7,433.1 | 1.74× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 469,486.6 | 269,400.7 | 1.74× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 3,257.2 | 1,868.5 | 1.74× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 525.5 | 301.4 | 1.74× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,618.4 | 928.1 | 1.74× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,545.4 | 885.8 | 1.74× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,179.8 | 676.0 | 1.75× faster |
| Array method: max | 1,024 elements | 743.9 | 425.9 | 1.75× faster |
| array equal | 1,024 elements | 1,652.2 | 944.4 | 1.75× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,286,629.4 | 735,105.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,034.6 | 1,161.9 | 1.75× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 426,849.0 | 243,737.8 | 1.75× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,354.6 | 3,055.0 | 1.75× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 549,598.0 | 313,523.6 | 1.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,996.2 | 1,708.8 | 1.75× faster |
| squeeze | 1 × 16 × 64 | 315.8 | 180.0 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 427,739.7 | 243,735.5 | 1.75× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 463.8 | 264.1 | 1.76× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 550,937.6 | 313,629.8 | 1.76× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,085.9 | 1,184.9 | 1.76× faster |
| empty | 1,024 elements | 221.1 | 125.5 | 1.76× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 545.7 | 309.6 | 1.76× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,586.4 | 899.8 | 1.76× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 550,615.8 | 311,929.4 | 1.77× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 427,786.4 | 242,216.5 | 1.77× faster |
| Column-major output: add | 16 × 8, int64, transposed | 534.5 | 302.6 | 1.77× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 428,296.9 | 242,305.9 | 1.77× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,286,596.0 | 1,856,910.4 | 1.77× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 558,813.0 | 315,493.8 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,910.5 | 2,205.4 | 1.77× faster |
| expm1 | 3 elements | 380.8 | 214.7 | 1.77× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 595.4 | 335.4 | 1.77× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,297,647.7 | 1,857,192.6 | 1.78× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 417,472.4 | 235,087.9 | 1.78× faster |
| bitwise not | 1,024 elements | 554.9 | 312.4 | 1.78× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,290.7 | 3,541.7 | 1.78× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,313.0 | 3,549.0 | 1.78× faster |
| in-place left shift | 1,024 elements | 1,230.5 | 691.5 | 1.78× faster |
| abs | 1,024 elements | 628.0 | 352.9 | 1.78× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 419,086.2 | 235,176.7 | 1.78× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 503.3 | 282.1 | 1.78× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,315,293.3 | 736,873.4 | 1.78× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 509.0 | 285.1 | 1.79× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 501.4 | 280.8 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,140.1 | 2,878.8 | 1.79× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 508.8 | 284.9 | 1.79× faster |
| arange: integer step | 10,000 elements | 3,439.1 | 1,925.6 | 1.79× faster |
| absolute | 1,024 elements | 629.9 | 352.5 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,368.3 | 765.5 | 1.79× faster |
| bitwise invert | 1,024 elements | 558.2 | 312.1 | 1.79× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,172.1 | 654.6 | 1.79× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,884.2 | 15,013.9 | 1.79× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 154,190.9 | 86,045.7 | 1.79× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 146,726.6 | 81,822.4 | 1.79× faster |
| Array method: min | 1,024 elements | 758.7 | 422.8 | 1.79× faster |
| sinh | 3 elements | 410.7 | 228.8 | 1.79× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,496.1 | 832.5 | 1.80× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 976,942.1 | 543,284.7 | 1.80× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,912.6 | 4,399.9 | 1.80× faster |
| nvarray | 3 elements | 188.6 | 104.9 | 1.80× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,848.3 | 4,362.8 | 1.80× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 477.7 | 265.5 | 1.80× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 380,554.4 | 211,501.7 | 1.80× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,272.4 | 3,485.7 | 1.80× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,226.9 | 2,347.8 | 1.80× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,635.4 | 18,678.2 | 1.80× faster |
| Column-major output: square | 15 × 9, float64, transposed | 525.4 | 291.6 | 1.80× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 382,143.3 | 211,454.9 | 1.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,249.6 | 2,902.7 | 1.81× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,262.3 | 3,462.6 | 1.81× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 7,197.7 | 3,979.0 | 1.81× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,636.0 | 903.5 | 1.81× faster |
| Array protocol: iter | 1,024 int64 elements | 27,132.3 | 14,980.5 | 1.81× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,273,397.6 | 1,806,838.3 | 1.81× faster |
| invert | 1,024 elements | 567.3 | 312.7 | 1.81× faster |
| Array method: all | 1,024 elements | 1,425.8 | 785.0 | 1.82× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 1,682.2 | 924.4 | 1.82× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 124,354.6 | 68,298.2 | 1.82× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 759.2 | 416.8 | 1.82× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,165.7 | 49,489.7 | 1.82× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 566.8 | 310.8 | 1.82× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,236.0 | 677.0 | 1.83× faster |
| Arguments: astype dtype | 8 × 3, float64 | 344.2 | 188.4 | 1.83× faster |
| zeros | 3 elements | 191.0 | 104.5 | 1.83× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,148.8 | 2,814.8 | 1.83× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,779.5 | 2,063.9 | 1.83× faster |
| multiply | 1,024 elements | 801.4 | 437.5 | 1.83× faster |
| count nonzero | 3 elements | 280.4 | 153.0 | 1.83× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,503.5 | 3,001.4 | 1.83× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 591.4 | 322.5 | 1.83× faster |
| integer power | 3 elements, int64 | 370.9 | 202.3 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 502.2 | 273.9 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,164.5 | 634.9 | 1.83× faster |
| size | 1,024 elements | 234.3 | 127.7 | 1.84× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 485.3 | 264.4 | 1.84× faster |
| integer pow | 3 elements, int64 | 371.3 | 202.3 | 1.84× faster |
| Column-major output: add | 15 × 9, int64, transposed | 558.2 | 304.1 | 1.84× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 313,946.4 | 170,600.6 | 1.84× faster |
| pow | 3 elements | 417.2 | 226.7 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 530.6 | 288.3 | 1.84× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,516.0 | 2,996.2 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 527.6 | 286.6 | 1.84× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,068.9 | 3,837.0 | 1.84× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,323.2 | 2,887.0 | 1.84× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 529.9 | 287.3 | 1.84× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 532.7 | 288.8 | 1.84× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 341,507.1 | 185,026.9 | 1.85× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 535.6 | 290.2 | 1.85× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 380,545.4 | 206,126.1 | 1.85× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 574.4 | 311.0 | 1.85× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 314,436.6 | 170,212.6 | 1.85× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 380,160.0 | 205,731.2 | 1.85× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 491.1 | 265.7 | 1.85× faster |
| power | 3 elements | 413.4 | 223.7 | 1.85× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,024.8 | 3,800.0 | 1.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,467.4 | 793.5 | 1.85× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 38,777.0 | 20,956.9 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,418.5 | 766.2 | 1.85× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,096.2 | 3,826.2 | 1.85× faster |
| log1p | 3 elements | 391.3 | 210.9 | 1.86× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,473.0 | 793.8 | 1.86× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 4,035.1 | 2,174.5 | 1.86× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,195.7 | 2,259.4 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,228.4 | 2,815.2 | 1.86× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 342,611.4 | 184,444.8 | 1.86× faster |
| sin out **Below 2.0×** | 8 elements | 435.2 | 234.2 | 1.86× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,470.1 | 790.9 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 645.9 | 347.5 | 1.86× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,456.5 | 783.0 | 1.86× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 560.9 | 301.1 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 268.7 | 144.2 | 1.86× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,816.1 | 20,828.3 | 1.86× faster |
| nvarray | 1,024 elements | 331.8 | 177.9 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,521.9 | 2,959.7 | 1.87× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,392.9 | 1,282.0 | 1.87× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 604.8 | 324.0 | 1.87× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 528.4 | 282.7 | 1.87× faster |
| where(condition): 2d | 512 × 2 | 5,605.6 | 2,996.4 | 1.87× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 796.4 | 425.6 | 1.87× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,259.9 | 8,148.1 | 1.87× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,587.0 | 2,447.5 | 1.87× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 638.8 | 340.7 | 1.88× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 15,179.0 | 8,086.3 | 1.88× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 790.3 | 420.7 | 1.88× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 473.2 | 251.8 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,306.2 | 2,822.5 | 1.88× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,688.0 | 897.0 | 1.88× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,556.4 | 4,543.6 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 490.8 | 260.5 | 1.88× faster |
| arctan | 3 elements | 380.9 | 202.1 | 1.88× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,672.0 | 887.0 | 1.89× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 434.6 | 230.5 | 1.89× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,493.6 | 2,912.5 | 1.89× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,520.5 | 804.9 | 1.89× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,729.2 | 1,973.7 | 1.89× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,736.6 | 1,977.2 | 1.89× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 573.8 | 303.2 | 1.89× faster |
| log10 | 3 elements | 398.5 | 210.5 | 1.89× faster |
| Output reuse: nansum along axis 1 **Below 2.0×** | 512 × 64, float64, finite/NaN | 42,330.8 | 22,358.3 | 1.89× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 365,574.6 | 193,083.1 | 1.89× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 367,504.5 | 194,092.3 | 1.89× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,307.3 | 2,802.0 | 1.89× faster |
| Arguments: empty like shape | 8 × 3, float64 | 396.5 | 209.2 | 1.90× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 434.2 | 229.0 | 1.90× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 476.6 | 251.3 | 1.90× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 618.8 | 326.3 | 1.90× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,923.9 | 2,068.4 | 1.90× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,701.9 | 897.1 | 1.90× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,551.1 | 9,775.2 | 1.90× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,051.6 | 1,080.2 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,506.5 | 793.1 | 1.90× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,265.0 | 665.9 | 1.90× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,550.0 | 3,974.2 | 1.90× faster |
| size | 3 elements | 228.0 | 119.9 | 1.90× faster |
| integer add | 1,024 elements, int64 | 656.1 | 345.0 | 1.90× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 365,615.7 | 192,160.6 | 1.90× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 2,566.8 | 1,348.8 | 1.90× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,706.4 | 896.0 | 1.90× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 2,572.6 | 1,350.4 | 1.91× faster |
| arange: float stop | 576 elements | 733.3 | 384.1 | 1.91× faster |
| Column-major output: add | 15 × 9, float64, transposed | 597.8 | 312.9 | 1.91× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,095.8 | 191,453.4 | 1.91× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,275.9 | 667.1 | 1.91× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,598.1 | 3,972.1 | 1.91× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,076.0 | 1,083.9 | 1.92× faster |
| in-place power | 3 elements | 477.5 | 249.0 | 1.92× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 264,701.9 | 138,015.7 | 1.92× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,305,166.0 | 1,723,174.6 | 1.92× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,322.0 | 67,389.7 | 1.92× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 493.0 | 256.8 | 1.92× faster |
| in-place right shift | 1,024 elements | 1,341.1 | 698.5 | 1.92× faster |
| log | 3 elements | 382.3 | 199.1 | 1.92× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,424.8 | 1,262.6 | 1.92× faster |
| arctan2 | 3 elements | 404.1 | 210.4 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,048.4 | 1,586.6 | 1.92× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 351.0 | 182.7 | 1.92× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,368.3 | 712.0 | 1.92× faster |
| exp | 3 elements | 379.3 | 197.4 | 1.92× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 496.8 | 258.4 | 1.92× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 473.1 | 246.1 | 1.92× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 583.1 | 302.9 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 496.9 | 258.1 | 1.93× faster |
| arange: integer step | 576 elements | 666.0 | 345.9 | 1.93× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 909.1 | 472.1 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,962.0 | 3,613.5 | 1.93× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,210.8 | 628.4 | 1.93× faster |
| Arguments: bincount weights | 8 elements | 522.1 | 271.0 | 1.93× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 495.3 | 257.0 | 1.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 842.9 | 437.3 | 1.93× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 519.2 | 269.3 | 1.93× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 519.1 | 269.2 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,411.8 | 2,803.4 | 1.93× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 583.6 | 302.1 | 1.93× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,443.1 | 1,264.7 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,465.8 | 2,311.0 | 1.93× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 260,229.1 | 134,616.8 | 1.93× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 499.0 | 258.1 | 1.93× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 730.9 | 377.5 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,465.8 | 756.7 | 1.94× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 796.7 | 411.1 | 1.94× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 259,925.2 | 134,125.3 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 834.2 | 430.0 | 1.94× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,630.6 | 3,932.3 | 1.94× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 305,188.0 | 157,239.8 | 1.94× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,283,633.8 | 1,176,526.8 | 1.94× faster |
| array equiv | 1,024 elements | 1,930.6 | 993.3 | 1.94× faster |
| arcsin | 3 elements | 389.9 | 200.5 | 1.94× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 587.1 | 301.9 | 1.94× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,284.9 | 2,716.7 | 1.95× faster |
| integer remainder | 3 elements, int64 | 382.6 | 196.7 | 1.95× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 951.2 | 488.8 | 1.95× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 580.3 | 298.2 | 1.95× faster |
| integer mod | 3 elements, int64 | 382.9 | 196.6 | 1.95× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,244.7 | 139,298.5 | 1.95× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 590.6 | 303.3 | 1.95× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,234.5 | 139,263.8 | 1.95× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,719.4 | 6,011.4 | 1.95× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,553.9 | 139,276.8 | 1.95× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 163,984.7 | 84,099.7 | 1.95× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,260.9 | 646.6 | 1.95× faster |
| bitwise and | 1,024 elements | 677.0 | 347.1 | 1.95× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,532.2 | 139,195.3 | 1.95× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,616.7 | 3,903.1 | 1.95× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,871.7 | 139,312.8 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 484.6 | 248.3 | 1.95× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,208.9 | 1,644.2 | 1.95× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,347.5 | 139,025.5 | 1.95× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,837.6 | 3,502.7 | 1.95× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,367.8 | 95,945.2 | 1.95× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,734.0 | 1,399.7 | 1.95× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 488.2 | 249.9 | 1.95× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 487.5 | 249.5 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,076.5 | 3,619.5 | 1.96× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,804.0 | 1,434.0 | 1.96× faster |
| frombuffer.writable | 3 elements | 265.1 | 135.6 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,204.5 | 615.8 | 1.96× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,790.5 | 3,981.1 | 1.96× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 483.9 | 247.1 | 1.96× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 486.6 | 248.4 | 1.96× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 485.8 | 248.0 | 1.96× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,221.2 | 156,024.8 | 1.96× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,196.4 | 95,326.2 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 904.4 | 460.5 | 1.96× faster |
| negative | 1,024 elements | 608.5 | 309.8 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,428.7 | 2,254.6 | 1.96× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,403.9 | 3,765.8 | 1.97× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,249.6 | 155,745.8 | 1.97× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,916.1 | 3,516.6 | 1.97× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 305,218.2 | 155,150.8 | 1.97× faster |
| concatenate | 1,024 elements | 1,121.2 | 569.7 | 1.97× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,344.8 | 3,732.0 | 1.97× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 306,077.8 | 155,460.2 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,026.9 | 3,564.5 | 1.97× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 613.8 | 311.2 | 1.97× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 586.6 | 297.4 | 1.97× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 467,634.5 | 237,025.5 | 1.97× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,432.5 | 1,739.2 | 1.97× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,492.4 | 2,782.3 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 903.9 | 457.7 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,661.2 | 2,866.7 | 1.97× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 579.8 | 293.5 | 1.98× faster |
| Output reuse: 2D minimum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 468,756.3 | 237,053.1 | 1.98× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,251.3 | 1,644.1 | 1.98× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 457.1 | 230.8 | 1.98× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 489.7 | 247.2 | 1.98× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,520.8 | 2,281.8 | 1.98× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,113,962.2 | 1,066,697.4 | 1.98× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 763.4 | 385.1 | 1.98× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,177.3 | 65,077.3 | 1.98× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,420.0 | 2,729.6 | 1.99× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 455.5 | 229.4 | 1.99× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,126,454.8 | 1,070,697.0 | 1.99× faster |
| Contour: fill rows | 40 × 2, float64 | 685.3 | 344.8 | 1.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,363.0 | 685.5 | 1.99× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 128,458.0 | 64,538.6 | 1.99× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,099,423.6 | 552,255.8 | 1.99× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 513.1 | 257.6 | 1.99× faster |
| Output reuse: floor **Below 2.0×** | 8 × 3, float64 | 376.4 | 188.9 | 1.99× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 490.3 | 245.8 | 2.00× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 172,986.5 | 86,703.6 | 2.00× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,033.7 | 1,520.4 | 2.00× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 31,913.0 | 15,990.9 | 2.00× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 867,553.2 | 434,216.8 | 2.00× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 128,998.7 | 64,563.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,442.9 | 2,223.3 | 2.00× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 580.2 | 290.2 | 2.00× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,999.7 | 3,500.2 | 2.00× faster |
| integer operator.power | 3 elements, int64 | 395.2 | 197.6 | 2.00× faster |
| integer operator.negative | 1,024 elements, int64 | 642.7 | 321.3 | 2.00× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 168,064.0 | 83,979.4 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,468.8 | 2,731.6 | 2.00× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 173,332.2 | 86,574.8 | 2.00× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,962.1 | 3,476.8 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/float64, contiguous | 1,448.1 | 722.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,157.4 | 3,565.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,421.7 | 2,201.6 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 295,808.9 | 147,277.4 | 2.01× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,909.4 | 1,945.9 | 2.01× faster |
| square | 3 elements | 381.7 | 190.0 | 2.01× faster |
| Output reuse: multiply | 512 × 3, float64 | 941.1 | 468.2 | 2.01× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,055.7 | 3,012.7 | 2.01× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,174.7 | 7,051.2 | 2.01× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 532.3 | 264.8 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,159.1 | 576.5 | 2.01× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,796.1 | 3,877.1 | 2.01× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,906.1 | 3,432.8 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 923.6 | 459.0 | 2.01× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 296,664.4 | 147,421.8 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,520.4 | 2,245.6 | 2.01× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,145.4 | 1,562.3 | 2.01× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 891.8 | 442.9 | 2.01× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,767.6 | 1,871.2 | 2.01× faster |
| argmin | 1,024 elements | 1,151.6 | 571.8 | 2.01× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,987.6 | 1,979.6 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,513.3 | 2,239.5 | 2.02× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,902.8 | 1,936.5 | 2.02× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,992.0 | 1,980.2 | 2.02× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 173,290.4 | 85,939.1 | 2.02× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,068.5 | 3,008.0 | 2.02× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,969.1 | 1,967.1 | 2.02× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 538.4 | 266.6 | 2.02× faster |
| unravel index | 3 elements | 812.1 | 402.0 | 2.02× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,877.6 | 3,404.5 | 2.02× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 173,808.3 | 86,024.6 | 2.02× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 149,405.3 | 73,926.1 | 2.02× faster |
| fabs | 3 elements | 367.7 | 181.9 | 2.02× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 537.6 | 266.0 | 2.02× faster |
| Output reuse: subtract | 512 × 3, float64 | 930.6 | 460.0 | 2.02× faster |
| radians | 3 elements | 332.3 | 164.2 | 2.02× faster |
| floor divide | 3 elements | 395.0 | 195.1 | 2.02× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,238.8 | 611.9 | 2.02× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,153.4 | 569.6 | 2.03× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,906.4 | 3,902.8 | 2.03× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 726.7 | 358.4 | 2.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,687.5 | 2,804.6 | 2.03× faster |
| vecdot | 1,024 elements | 900.2 | 443.8 | 2.03× faster |
| bincount | 3 elements | 384.3 | 189.4 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 933.6 | 459.9 | 2.03× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,233.0 | 2,576.5 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 392.0 | 193.0 | 2.03× faster |
| tan | 3 elements | 343.0 | 168.7 | 2.03× faster |
| mod | 3 elements | 388.6 | 191.1 | 2.03× faster |
| remainder | 3 elements | 389.1 | 191.1 | 2.04× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,785.7 | 876.8 | 2.04× faster |
| Array method: copy | 3 elements | 243.1 | 119.3 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,578.8 | 2,247.9 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,696.5 | 2,304.3 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,747.6 | 2,329.0 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,556.1 | 2,233.0 | 2.04× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,750.0 | 1,837.7 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,569.0 | 2,236.9 | 2.04× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,415.6 | 692.9 | 2.04× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 148,304.7 | 72,567.6 | 2.04× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,544.2 | 1,733.2 | 2.04× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,006.9 | 1,959.5 | 2.04× faster |
| log2 | 3 elements | 411.4 | 201.1 | 2.05× faster |
| integer divide | 1,024 elements, int64 | 2,382.2 | 1,161.6 | 2.05× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,960.3 | 1,931.0 | 2.05× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,219.5 | 3,030.5 | 2.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 133,729.6 | 65,107.7 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 892.4 | 434.4 | 2.05× faster |
| Arguments: fromiter count | 8 Python integers | 757.0 | 368.0 | 2.06× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,036.0 | 1,961.9 | 2.06× faster |
| Array method: flatten | 3 elements | 247.4 | 120.2 | 2.06× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 472.9 | 229.8 | 2.06× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 475.2 | 230.8 | 2.06× faster |
| rint | 3 elements | 369.7 | 179.4 | 2.06× faster |
| Output reuse: ceil | 8 × 3, float64 | 376.5 | 182.7 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 472.9 | 229.5 | 2.06× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,978.3 | 1,930.4 | 2.06× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,937.9 | 3,366.2 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,624.4 | 2,243.3 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,470.1 | 712.9 | 2.06× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 134,350.0 | 65,136.0 | 2.06× faster |
| integer operator.invert | 1,024 elements, int64 | 616.9 | 299.0 | 2.06× faster |
| cos | 3 elements | 342.4 | 165.7 | 2.07× faster |
| integer true divide | 1,024 elements, int64 | 2,402.1 | 1,161.3 | 2.07× faster |
| cumprod | 1,024 elements | 5,178.3 | 2,500.9 | 2.07× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,004.6 | 2,415.9 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,710.0 | 2,273.3 | 2.07× faster |
| Output reuse: square | 8 × 3, float64 | 375.2 | 181.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,483.0 | 2,162.7 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,648.2 | 2,241.2 | 2.07× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,960.9 | 2,390.0 | 2.08× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 135,369.4 | 65,199.3 | 2.08× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 135,834.3 | 65,364.6 | 2.08× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,692.1 | 1,775.7 | 2.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,201.9 | 2,501.1 | 2.08× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,001.5 | 2,401.4 | 2.08× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,139.0 | 1,986.0 | 2.08× faster |
| nonzero | 3 elements | 511.5 | 245.3 | 2.09× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 418,876.2 | 200,609.8 | 2.09× faster |
| Output reuse: trunc | 8 × 3, float64 | 375.1 | 179.6 | 2.09× faster |
| empty like | 3 elements | 293.8 | 140.5 | 2.09× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 419,672.8 | 200,759.1 | 2.09× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,241.8 | 2,507.4 | 2.09× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,619.2 | 1,727.4 | 2.10× faster |
| signbit | 3 elements | 370.4 | 176.6 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,246.5 | 2,024.1 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,259.8 | 2,028.9 | 2.10× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,520.3 | 2,151.6 | 2.10× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,255.0 | 9,635.4 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,129.9 | 537.5 | 2.10× faster |
| degrees | 3 elements | 348.4 | 165.7 | 2.10× faster |
| frombuffer | 1,024 elements | 284.6 | 135.3 | 2.10× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,264.1 | 2,501.9 | 2.10× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,134.5 | 3,390.6 | 2.10× faster |
| column stack | 1,024 elements | 2,676.0 | 1,271.6 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,534.0 | 2,154.3 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,525.8 | 2,150.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,768.6 | 2,263.9 | 2.11× faster |
| Output reuse: add | 512 × 3, float64 | 968.4 | 459.7 | 2.11× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 991.0 | 470.3 | 2.11× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,972.7 | 2,358.4 | 2.11× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,499.2 | 1,658.8 | 2.11× faster |
| copysign | 3 elements | 417.3 | 197.8 | 2.11× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,470.7 | 1,644.3 | 2.11× faster |
| trunc | 3 elements | 376.6 | 178.3 | 2.11× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.8 | 227.3 | 2.11× faster |
| arange: integer step float dtype | 10,000 elements | 5,544.1 | 2,621.1 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,539.7 | 2,145.8 | 2.12× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,104.3 | 3,356.8 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,513.4 | 2,131.7 | 2.12× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,976.6 | 1,877.3 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 447.3 | 211.1 | 2.12× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,811.9 | 1,799.5 | 2.12× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,800.0 | 2,265.9 | 2.12× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,000.7 | 944.2 | 2.12× faster |
| Array method: copy | 1,024 elements | 409.3 | 193.1 | 2.12× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,298.0 | 2,499.1 | 2.12× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 363,816.2 | 171,612.1 | 2.12× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,189.8 | 1,974.9 | 2.12× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,331.4 | 1,569.4 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,774.6 | 2,246.5 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 921.6 | 433.5 | 2.13× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,182.2 | 1,966.7 | 2.13× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,339.0 | 1,570.2 | 2.13× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,354.6 | 1,576.2 | 2.13× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,676.4 | 1,727.0 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,314.3 | 617.1 | 2.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 465.5 | 218.5 | 2.13× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,154.6 | 166,690.2 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,563.2 | 2,606.8 | 2.13× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 464,085.1 | 217,323.4 | 2.14× faster |
| arccos | 3 elements | 338.0 | 158.2 | 2.14× faster |
| Output reuse: sqrt | 8 × 3, float64 | 365.3 | 171.0 | 2.14× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,991.0 | 1,867.2 | 2.14× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,961.4 | 1,853.1 | 2.14× faster |
| operator.xor | 1,024 elements | 713.0 | 333.4 | 2.14× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,420.6 | 5,340.8 | 2.14× faster |
| Contour: same column | 10,000 × 2, float64 | 247.5 | 115.7 | 2.14× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 44,501.2 | 20,803.8 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,076.4 | 503.1 | 2.14× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 26,827.6 | 12,522.3 | 2.14× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,876.4 | 1,808.4 | 2.14× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,963.9 | 1,848.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,590.6 | 2,605.7 | 2.15× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,000.3 | 1,863.7 | 2.15× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,503.8 | 1,629.8 | 2.15× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,829.3 | 1,780.8 | 2.15× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,835.9 | 1,782.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,847.0 | 2,716.1 | 2.15× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,025.0 | 2,330.2 | 2.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,372.7 | 636.3 | 2.16× faster |
| arange: fractional step | 576 elements | 815.0 | 377.6 | 2.16× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,651.7 | 1,691.8 | 2.16× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,476.7 | 1,147.2 | 2.16× faster |
| fmax | 3 elements | 434.6 | 201.2 | 2.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,013.6 | 1,857.9 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,894.6 | 2,728.4 | 2.16× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,092.6 | 505.5 | 2.16× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 364,289.2 | 168,373.6 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 474.1 | 219.1 | 2.16× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 418.5 | 193.2 | 2.17× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 364,574.6 | 168,313.0 | 2.17× faster |
| hypot | 3 elements | 375.3 | 173.2 | 2.17× faster |
| ravel multi index | 1,024 elements | 6,359.3 | 2,935.2 | 2.17× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,037.6 | 2,322.7 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 384.7 | 177.3 | 2.17× faster |
| sqrt out | 8 elements | 382.5 | 176.2 | 2.17× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,418.4 | 1,574.3 | 2.17× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 823.0 | 378.9 | 2.17× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,373.3 | 1,552.9 | 2.17× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,477.5 | 1,600.2 | 2.17× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,104.4 | 1,887.7 | 2.17× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,025.9 | 2,311.3 | 2.17× faster |
| array | 3 elements | 336.9 | 154.8 | 2.18× faster |
| isinf | 3 elements | 390.4 | 179.3 | 2.18× faster |
| Arguments: interp boundaries | 8 elements | 1,461.9 | 671.0 | 2.18× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 58,905.0 | 26,967.4 | 2.18× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,535.1 | 3,449.2 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,331.0 | 2,439.3 | 2.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,544.7 | 3,451.5 | 2.19× faster |
| isnan | 3 elements | 389.5 | 178.0 | 2.19× faster |
| arange: descending float | 576 elements | 821.9 | 375.6 | 2.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,507.1 | 3,430.6 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 617.8 | 282.2 | 2.19× faster |
| Output reuse: isinf | 8 × 3, float64 | 384.2 | 175.4 | 2.19× faster |
| Output reuse: signbit | 8 × 3, float64 | 370.1 | 169.0 | 2.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,560.4 | 85,556.5 | 2.19× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,559.6 | 1,622.7 | 2.19× faster |
| arange: float stop | 10,000 elements | 5,515.4 | 2,514.3 | 2.19× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,486.1 | 9,336.1 | 2.19× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,339.6 | 70,260.3 | 2.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,543.0 | 23,910.3 | 2.20× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,010.2 | 914.6 | 2.20× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,481.8 | 9,315.2 | 2.20× faster |
| squared length | 128 values, packed bool | 248.0 | 112.8 | 2.20× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,318.1 | 2,416.2 | 2.20× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 154,378.0 | 70,116.6 | 2.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,554.4 | 23,864.3 | 2.20× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 959.7 | 435.5 | 2.20× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,520.7 | 70,098.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,277.5 | 579.0 | 2.21× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,176.7 | 84,812.9 | 2.21× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,477.6 | 1,575.7 | 2.21× faster |
| Contour: readonly view | 1,000 × 2, float64 | 262.8 | 119.1 | 2.21× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,568.7 | 1,163.5 | 2.21× faster |
| ndim | 3 elements | 193.4 | 87.6 | 2.21× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,567.1 | 1,614.8 | 2.21× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,592.1 | 1,173.4 | 2.21× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,016.5 | 912.7 | 2.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,582.9 | 3,432.0 | 2.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,577.7 | 23,788.7 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 383.8 | 173.5 | 2.21× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,327.1 | 2,408.3 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,668.7 | 1,657.5 | 2.21× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 154,722.3 | 69,844.0 | 2.22× faster |
| prod | 1,024 elements | 2,518.3 | 1,136.8 | 2.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,554.7 | 23,721.3 | 2.22× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,998.5 | 1,803.8 | 2.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,477.1 | 9,237.4 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,197.0 | 1,442.2 | 2.22× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,930.7 | 2,222.9 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 582.7 | 262.5 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,394.0 | 2,429.9 | 2.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,521.9 | 9,243.4 | 2.22× faster |
| arange: fractional step | 10,000 elements | 5,580.9 | 2,512.4 | 2.22× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,048.8 | 921.8 | 2.22× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,030.1 | 913.0 | 2.22× faster |
| rad2deg | 3 elements | 332.4 | 149.4 | 2.22× faster |
| arange: descending float | 10,000 elements | 5,589.9 | 2,511.5 | 2.23× faster |
| Output reuse: radians | 8 × 3, float64 | 390.4 | 175.4 | 2.23× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,084,386.8 | 936,358.2 | 2.23× faster |
| Output reuse: degrees | 8 × 3, float64 | 391.6 | 175.8 | 2.23× faster |
| Output reuse: sign | 8 × 3, float64 | 393.5 | 176.4 | 2.23× faster |
| frombuffer | 3 elements | 283.5 | 126.9 | 2.23× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,155.5 | 1,860.1 | 2.23× faster |
| ceil | 3 elements | 356.3 | 159.4 | 2.24× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,940.0 | 2,209.6 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,452.1 | 2,436.3 | 2.24× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 684.1 | 305.6 | 2.24× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,405.6 | 2,414.0 | 2.24× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,137.6 | 1,400.9 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 582.4 | 260.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 589.4 | 262.8 | 2.24× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,070.2 | 923.0 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,153.8 | 1,405.4 | 2.24× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,177.8 | 3,643.6 | 2.24× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,912,833.8 | 4,415,365.8 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,157.3 | 1,406.3 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,445.7 | 1,979.6 | 2.25× faster |
| copysign | 1,024 elements | 1,326.6 | 590.7 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,104.5 | 2,716.6 | 2.25× faster |
| Output reuse: logical not | 8 × 3, float64 | 392.6 | 174.7 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,105.6 | 2,716.1 | 2.25× faster |
| Output reuse: isnan | 8 × 3, float64 | 383.0 | 170.2 | 2.25× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,316.6 | 1,028.9 | 2.25× faster |
| ndim | 1,024 elements | 198.0 | 87.9 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,303.4 | 578.7 | 2.25× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,161.6 | 3,623.7 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,066.0 | 2,249.0 | 2.25× faster |
| arange | 1,024 elements | 673.4 | 298.9 | 2.25× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,845.6 | 819.0 | 2.25× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 731.9 | 324.8 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,462.5 | 1,979.6 | 2.25× faster |
| count nonzero | 128 values, packed bool | 246.9 | 109.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 849.0 | 375.9 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 419.6 | 185.6 | 2.26× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,980.3 | 1,318.0 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,323.1 | 584.2 | 2.26× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,576.3 | 1,575.5 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.1 | 621.6 | 2.27× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,573.3 | 9,932.4 | 2.27× faster |
| Contour: same column | 1,000 × 2, float64 | 238.9 | 105.1 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 848.8 | 373.4 | 2.27× faster |
| fromiter | 3 elements | 571.9 | 251.6 | 2.27× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,609.0 | 9,942.4 | 2.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,010.0 | 1,762.2 | 2.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,740.3 | 764.7 | 2.28× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,845.6 | 2,122.6 | 2.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,423.0 | 9,817.0 | 2.28× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,176.5 | 1,828.0 | 2.28× faster |
| arange: float dtype | 10,000 elements | 5,536.3 | 2,422.8 | 2.29× faster |
| concatenate | 3 elements | 612.4 | 268.0 | 2.29× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,156.9 | 6,631.5 | 2.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,492.0 | 9,840.3 | 2.29× faster |
| integer operator.subtract | 1,024 elements, int64 | 763.5 | 333.9 | 2.29× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 185,695.8 | 81,188.0 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 376.3 | 164.5 | 2.29× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,515.9 | 1,536.3 | 2.29× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,080.5 | 1,781.3 | 2.29× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,018.2 | 3,063.7 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 847.1 | 369.0 | 2.30× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,712.7 | 3,359.3 | 2.30× faster |
| Output reuse: invert | 8 × 3, int64 | 364.5 | 158.7 | 2.30× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,107.2 | 917.2 | 2.30× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 727.8 | 316.7 | 2.30× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,484.8 | 1,516.2 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 846.0 | 368.0 | 2.30× faster |
| Array method: flatten | 1,024 elements | 429.7 | 186.7 | 2.30× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 187,584.6 | 81,445.3 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,251.0 | 2,273.0 | 2.31× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,167.1 | 504.5 | 2.31× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 685.7 | 296.4 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,282.1 | 2,283.1 | 2.31× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,985.1 | 6,475.1 | 2.31× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,047.7 | 452.6 | 2.31× faster |
| fmin | 3 elements | 462.2 | 199.6 | 2.32× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,047.2 | 452.0 | 2.32× faster |
| Contour: same column | 40 × 2, float64 | 235.7 | 101.7 | 2.32× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,704.8 | 1,597.7 | 2.32× faster |
| deg2rad | 3 elements | 346.9 | 149.6 | 2.32× faster |
| Contour: readonly view | 12 × 2, float64 | 273.5 | 117.8 | 2.32× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 681.4 | 293.3 | 2.32× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,796.9 | 3,354.0 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,243.2 | 1,394.9 | 2.32× faster |
| operator.floordiv | 3 elements | 420.2 | 180.7 | 2.33× faster |
| Output reuse: positive | 512 × 3, float64 | 1,003.2 | 431.1 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,683.0 | 722.8 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,334.0 | 572.6 | 2.33× faster |
| Contour: readonly view | 36 × 2, float64 | 276.9 | 118.8 | 2.33× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,762.2 | 2,897.6 | 2.33× faster |
| transpose | 16 × 64 | 383.1 | 164.0 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,270.7 | 543.9 | 2.34× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 672,956.6 | 287,967.8 | 2.34× faster |
| Array method: readonly_view | 1,024 elements | 272.8 | 116.7 | 2.34× faster |
| integer operator.add | 1,024 elements, int64 | 778.9 | 333.1 | 2.34× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,870.5 | 3,365.1 | 2.34× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,807.6 | 66,173.0 | 2.34× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 972.5 | 415.5 | 2.34× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,328.8 | 33,877.9 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,986.7 | 2,129.0 | 2.34× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,039.4 | 3,430.6 | 2.34× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,619.3 | 1,543.7 | 2.34× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,791.4 | 2,895.5 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,276.5 | 543.7 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 5,017.8 | 2,136.9 | 2.35× faster |
| reshape | 1,024 elements | 663.1 | 282.2 | 2.35× faster |
| Array method: readonly_view | 3 elements | 273.2 | 116.3 | 2.35× faster |
| dot | 1,024 elements | 680.7 | 289.4 | 2.35× faster |
| Arguments: full array fill | 8 × 3, float64 | 691.0 | 293.6 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,371.1 | 582.3 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.9 | 480.5 | 2.36× faster |
| arange: float dtype | 576 elements | 767.5 | 325.8 | 2.36× faster |
| sqrt | 3 elements | 328.2 | 139.2 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 392.0 | 166.2 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,551.7 | 2,352.1 | 2.36× faster |
| Contour: readonly view | 100 × 2, float64 | 279.3 | 118.3 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,406.1 | 593.3 | 2.37× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,058.1 | 446.2 | 2.37× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 19,350.0 | 8,157.5 | 2.37× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,608.9 | 1,518.6 | 2.38× faster |
| true divide | 3 elements | 356.0 | 149.7 | 2.38× faster |
| random.rand | 1,024 elements | 6,271.7 | 2,634.7 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,378.4 | 579.0 | 2.38× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,698.5 | 6,591.4 | 2.38× faster |
| logical not | 3 elements | 336.9 | 141.4 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,274.6 | 534.0 | 2.39× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 23,107.7 | 9,678.6 | 2.39× faster |
| Output reuse: abs | 8 × 3, float64 | 383.8 | 160.7 | 2.39× faster |
| positive | 3 elements | 334.9 | 140.2 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,426.0 | 2,271.0 | 2.39× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,027,356.0 | 2,102,410.6 | 2.39× faster |
| integer absolute | 3 elements, int64 | 334.7 | 139.9 | 2.39× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,721.1 | 1,554.2 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,505.5 | 2,297.5 | 2.40× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,361.9 | 3,488.6 | 2.40× faster |
| where(condition): 1d | 512 elements | 1,461.7 | 609.6 | 2.40× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 534,847.9 | 222,891.2 | 2.40× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 534,529.7 | 222,561.7 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,388.7 | 577.8 | 2.40× faster |
| transpose | 1 × 3 | 385.3 | 160.2 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,284.2 | 533.2 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 763.9 | 317.1 | 2.41× faster |
| atleast 2d | 1,024 elements | 484.3 | 200.6 | 2.41× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,162.4 | 894.5 | 2.42× faster |
| Output reuse: argmin | 8 × 3, float64 | 904.1 | 373.9 | 2.42× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,164.7 | 9,579.3 | 2.42× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,482.6 | 6,397.0 | 2.42× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,868.4 | 3,659.5 | 2.42× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,418.1 | 3,473.5 | 2.42× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,549.5 | 1,464.5 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 5,127.9 | 2,114.7 | 2.42× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 534,844.6 | 220,519.4 | 2.43× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,911.1 | 3,673.8 | 2.43× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 626,463.1 | 258,085.8 | 2.43× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,758.0 | 6,485.6 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,459.8 | 2,246.5 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 651.3 | 267.9 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.9 | 624.0 | 2.43× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 535,763.1 | 220,269.2 | 2.43× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,916.7 | 3,665.6 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,132.9 | 876.4 | 2.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 909.1 | 373.5 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 652.4 | 268.0 | 2.43× faster |
| sign | 3 elements | 342.3 | 140.4 | 2.44× faster |
| Array protocol: pickle | 3 int64 elements | 4,266.3 | 1,745.5 | 2.44× faster |
| integer minimum | 3 elements, int64 | 369.6 | 151.2 | 2.44× faster |
| atleast 1d | 3 elements | 250.6 | 102.5 | 2.45× faster |
| shape | 3 elements | 206.9 | 84.4 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,582.0 | 1,460.7 | 2.45× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 627,994.5 | 256,037.5 | 2.45× faster |
| logical and | 3 elements | 373.3 | 151.8 | 2.46× faster |
| Arguments: interp period | 512 elements | 17,955.8 | 7,295.4 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,875.2 | 1,980.7 | 2.46× faster |
| arange | 3 elements | 358.4 | 145.5 | 2.46× faster |
| bitwise not | 3 elements | 330.5 | 134.1 | 2.46× faster |
| atleast 1d | 1,024 elements | 252.9 | 102.6 | 2.47× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 939.9 | 381.2 | 2.47× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,508.8 | 8,315.2 | 2.47× faster |
| bitwise invert | 3 elements | 330.3 | 133.9 | 2.47× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 630,467.9 | 255,460.5 | 2.47× faster |
| invert | 3 elements | 330.6 | 133.9 | 2.47× faster |
| divide | 3 elements | 370.5 | 149.9 | 2.47× faster |
| subtract | 3 elements | 371.0 | 150.1 | 2.47× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 631,324.7 | 255,255.9 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,887.4 | 1,975.4 | 2.47× faster |
| add | 3 elements | 372.8 | 150.7 | 2.47× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 242,658.0 | 97,964.1 | 2.48× faster |
| logical or | 3 elements | 373.5 | 150.7 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,448.8 | 584.4 | 2.48× faster |
| empty like | 1,024 elements | 353.2 | 142.5 | 2.48× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,699.0 | 8,344.8 | 2.48× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,589.4 | 640.6 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,451.8 | 584.9 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,285.6 | 517.9 | 2.48× faster |
| integer positive | 3 elements, int64 | 347.3 | 139.9 | 2.48× faster |
| integer abs | 3 elements, int64 | 334.0 | 134.3 | 2.49× faster |
| isneginf | 1,024 elements | 1,777.8 | 714.1 | 2.49× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 233,281,898.7 | 93,681,056.7 | 2.49× faster |
| minimum | 3 elements | 379.5 | 152.3 | 2.49× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,859.4 | 8,370.3 | 2.49× faster |
| multiply | 3 elements | 372.4 | 149.4 | 2.49× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 241,713.0 | 96,830.1 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 571.5 | 228.8 | 2.50× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 242,355.3 | 96,852.2 | 2.50× faster |
| atleast 2d | 3 elements | 482.5 | 192.8 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,791.3 | 715.4 | 2.50× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,651.0 | 8,243.3 | 2.51× faster |
| sin | 3 elements | 405.4 | 161.8 | 2.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,477.1 | 589.1 | 2.51× faster |
| integer add | 3 elements, int64 | 362.9 | 144.6 | 2.51× faster |
| squared length | 1,024 elements | 681.4 | 271.4 | 2.51× faster |
| right shift | 3 elements | 361.8 | 144.1 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,702.9 | 677.0 | 2.52× faster |
| bitwise and | 3 elements | 362.2 | 143.8 | 2.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,232.2 | 489.0 | 2.52× faster |
| result type | 1,024 elements | 191.5 | 76.0 | 2.52× faster |
| isscalar | 1,024 elements | 700.9 | 278.1 | 2.52× faster |
| maximum | 3 elements | 385.2 | 152.7 | 2.52× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,227.2 | 486.5 | 2.52× faster |
| integer multiply | 3 elements, int64 | 361.9 | 143.4 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,515.9 | 1,393.3 | 2.52× faster |
| integer subtract | 3 elements, int64 | 362.1 | 143.5 | 2.52× faster |
| result type | 3 elements | 191.6 | 75.9 | 2.52× faster |
| bitwise or | 3 elements | 362.6 | 143.3 | 2.53× faster |
| integer operator.positive | 1,024 elements, int64 | 658.2 | 259.8 | 2.53× faster |
| integer not equal | 3 elements, int64 | 364.5 | 143.8 | 2.53× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,436.2 | 961.3 | 2.53× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,203.6 | 42,279.7 | 2.54× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 478,072.7 | 188,463.8 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,378.0 | 543.2 | 2.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,444.8 | 963.7 | 2.54× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,115.3 | 3,196.8 | 2.54× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,487.0 | 42,336.3 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 342.4 | 134.8 | 2.54× faster |
| abs | 3 elements | 342.7 | 134.9 | 2.54× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 761,948.4 | 299,885.6 | 2.54× faster |
| integer negative | 3 elements, int64 | 339.2 | 133.5 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,546.7 | 1,395.0 | 2.54× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 477,925.2 | 187,907.3 | 2.54× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,241.2 | 3,632.3 | 2.54× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,160.5 | 3,599.4 | 2.55× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.2 | 446.0 | 2.55× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,423,411.8 | 558,953.4 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,383.3 | 543.1 | 2.55× faster |
| Output reuse: negative | 8 × 3, float64 | 404.3 | 158.7 | 2.55× faster |
| reshape | 3 elements | 657.3 | 258.0 | 2.55× faster |
| isscalar | 3 elements | 706.7 | 277.4 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,267.6 | 497.3 | 2.55× faster |
| integer maximum | 3 elements, int64 | 384.6 | 150.6 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,674.1 | 654.4 | 2.56× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,034.9 | 404.0 | 2.56× faster |
| ptp | 1,024 elements | 2,486.2 | 970.1 | 2.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,306.2 | 899.8 | 2.56× faster |
| squared distance | 1,024 elements | 1,704.0 | 664.6 | 2.56× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,368.7 | 533.8 | 2.56× faster |
| logical xor | 3 elements | 372.3 | 145.2 | 2.56× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,156.0 | 192,746.8 | 2.57× faster |
| floor | 3 elements | 371.1 | 144.3 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 687.2 | 267.2 | 2.57× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,151.8 | 836.5 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 687.7 | 267.3 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 649.1 | 252.1 | 2.58× faster |
| shape | 1,024 elements | 215.7 | 83.6 | 2.58× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,383.3 | 536.4 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,283.7 | 497.4 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,369.8 | 530.3 | 2.58× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 578,715.7 | 224,034.0 | 2.58× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,042.3 | 3,109.3 | 2.59× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,876.9 | 1,112.1 | 2.59× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,020.6 | 394.5 | 2.59× faster |
| fmin.different | 3 elements | 439.9 | 169.6 | 2.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,233.4 | 2,016.7 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,207.2 | 1,235.7 | 2.60× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 575,954.4 | 221,829.7 | 2.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,526.0 | 972.5 | 2.60× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,398,751.2 | 538,131.4 | 2.60× faster |
| left shift | 3 elements | 368.8 | 141.9 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,215.0 | 3,543.9 | 2.60× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,793.3 | 8,373.0 | 2.60× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,192.2 | 457.9 | 2.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,520.5 | 966.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,318.2 | 505.2 | 2.61× faster |
| around.decimals | 3 elements | 2,270.7 | 870.0 | 2.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,815.1 | 694.9 | 2.61× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,774.1 | 4,123.7 | 2.61× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,445.5 | 552.7 | 2.62× faster |
| in-place multiply | 1,024 elements | 1,325.0 | 506.5 | 2.62× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,703.7 | 8,295.3 | 2.62× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,907.6 | 8,371.7 | 2.62× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,935.8 | 1,886.0 | 2.62× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 575,977.3 | 220,033.9 | 2.62× faster |
| bitwise xor | 3 elements | 374.3 | 142.8 | 2.62× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 166,133.2 | 63,362.1 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,310.1 | 1,642.5 | 2.62× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 3,072.9 | 1,171.0 | 2.62× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 474,850.6 | 180,761.7 | 2.63× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 575,594.1 | 218,990.3 | 2.63× faster |
| round.decimals | 3 elements | 2,299.4 | 874.8 | 2.63× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,119.8 | 425.8 | 2.63× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,083,456.6 | 1,171,246.4 | 2.63× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 790,908.4 | 300,383.2 | 2.63× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 342.8 | 130.2 | 2.63× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,580.4 | 8,185.1 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,405.6 | 533.1 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,381.4 | 3,557.1 | 2.64× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,861.5 | 4,875.2 | 2.64× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 13,977.1 | 5,297.8 | 2.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,276.4 | 483.6 | 2.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,209.0 | 10,676.1 | 2.64× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 477,267.1 | 180,608.4 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 523.5 | 198.0 | 2.64× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 346.1 | 130.9 | 2.64× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,969.2 | 3,005.9 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,464.6 | 552.4 | 2.65× faster |
| interp.unordered | 3 elements | 888.3 | 335.0 | 2.65× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,243.3 | 63,057.6 | 2.65× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 14,034.8 | 5,290.2 | 2.65× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 634,771.9 | 239,075.0 | 2.66× faster |
| 3D vector absolute value | pre-existing rows | 358.1 | 134.9 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,204.3 | 1,583.4 | 2.66× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 206,186.2 | 77,647.9 | 2.66× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,215.0 | 457.5 | 2.66× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,089.3 | 1,163.1 | 2.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 46,727.5 | 17,581.8 | 2.66× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 346.5 | 130.3 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,391.4 | 523.4 | 2.66× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 14,069.1 | 5,290.9 | 2.66× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,882.7 | 5,220.6 | 2.66× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 14,093.6 | 5,299.8 | 2.66× faster |
| absolute | 3 elements | 358.7 | 134.9 | 2.66× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 43,156.6 | 16,199.8 | 2.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,019.6 | 10,138.2 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,324.5 | 496.8 | 2.67× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,347.8 | 3,130.1 | 2.67× faster |
| Arguments: diag offset | 512 × 3, float64 | 913.8 | 342.5 | 2.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,575.9 | 965.6 | 2.67× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,136.4 | 425.9 | 2.67× faster |
| argwhere | 1,024 elements | 5,314.3 | 1,991.5 | 2.67× faster |
| interp | 3 elements | 889.1 | 333.2 | 2.67× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,434.7 | 77,348.1 | 2.67× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,477.4 | 77,364.1 | 2.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,790.6 | 670.3 | 2.67× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 206,216.5 | 77,182.0 | 2.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,543.4 | 77,264.5 | 2.67× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,594.6 | 970.4 | 2.67× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,542.7 | 6,555.2 | 2.68× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,077.1 | 1,149.6 | 2.68× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,080.0 | 10,116.7 | 2.68× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 206,675.7 | 77,196.4 | 2.68× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,644.3 | 77,102.1 | 2.68× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 922.1 | 343.7 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,147.4 | 1,545.5 | 2.68× faster |
| logical and: int64 / float scalar | 10,000 elements | 14,017.0 | 5,221.4 | 2.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,764.0 | 1,029.5 | 2.68× faster |
| Arguments: diag offset | 8 × 3, float64 | 886.3 | 330.1 | 2.69× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 347.6 | 129.4 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,412.7 | 1,643.0 | 2.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,469.5 | 547.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,369.2 | 509.7 | 2.69× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 337.6 | 125.6 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 585.7 | 217.9 | 2.69× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,575.1 | 1,329.4 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,289.5 | 479.3 | 2.69× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,002.3 | 5,201.5 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,348.3 | 500.5 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,364.4 | 506.5 | 2.69× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 760.0 | 282.0 | 2.70× faster |
| fliplr | 1,024 elements | 381.8 | 141.6 | 2.70× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,752.4 | 54,031.0 | 2.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,797.8 | 1,036.9 | 2.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,935.0 | 2,197.9 | 2.70× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 12,927.4 | 4,782.9 | 2.70× faster |
| logical and: int64 / int scalar first | 10,000 elements | 14,063.1 | 5,202.7 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,382.1 | 510.7 | 2.71× faster |
| Array method: sum | 1,024 elements | 799.2 | 295.2 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,357.1 | 501.3 | 2.71× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 145,774.3 | 53,840.3 | 2.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,283.0 | 842.8 | 2.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,550.1 | 941.0 | 2.71× faster |
| trace | 1 × 3 | 1,008.5 | 371.8 | 2.71× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 13,045.2 | 4,808.9 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,367.0 | 503.6 | 2.71× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,258.8 | 462.9 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,088.9 | 1,503.4 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,283.7 | 471.9 | 2.72× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,306.7 | 3,049.8 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 403.5 | 2.72× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 18,062.2 | 6,623.6 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,302.3 | 477.5 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,309.7 | 480.2 | 2.73× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 736.7 | 270.1 | 2.73× faster |
| Arguments: searchsorted right | 512 elements | 1,064.4 | 389.7 | 2.73× faster |
| diagonal | 32 × 32 | 631.4 | 231.1 | 2.73× faster |
| diagonal | 1 × 3 | 630.5 | 230.7 | 2.73× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,110.5 | 1,503.8 | 2.73× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 343.0 | 125.4 | 2.73× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,639.6 | 155,221.6 | 2.74× faster |
| operator.divmod | 3 elements | 1,033.4 | 377.4 | 2.74× faster |
| squeeze | 1 × 3 | 309.6 | 113.1 | 2.74× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 964.9 | 352.2 | 2.74× faster |
| frombuffer.offset | 3 elements | 514.2 | 187.6 | 2.74× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,568.5 | 936.7 | 2.74× faster |
| trace | 32 × 32 | 1,018.9 | 371.3 | 2.74× faster |
| isposinf | 1,024 elements | 2,270.7 | 827.4 | 2.74× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,505.2 | 154,901.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,343.2 | 488.9 | 2.75× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 149,788.0 | 54,432.0 | 2.75× faster |
| integer equal | 3 elements, int64 | 363.3 | 131.9 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,144.5 | 415.4 | 2.75× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,827.3 | 663.2 | 2.76× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,623.3 | 16,533.6 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,116.0 | 2,215.2 | 2.76× faster |
| inner | 1,024 elements | 912.9 | 330.2 | 2.76× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,069.6 | 1,109.2 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,299.7 | 469.2 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,338.5 | 483.0 | 2.77× faster |
| fromiter | 1,024 elements | 25,703.3 | 9,266.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,320.6 | 475.0 | 2.78× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,266.7 | 3,330.2 | 2.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,151.7 | 413.9 | 2.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,110.9 | 2,195.9 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,328.9 | 477.4 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,324.4 | 475.5 | 2.79× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,477.1 | 530.3 | 2.79× faster |
| 2D vector component-wise division | pre-existing rows | 384.3 | 137.9 | 2.79× faster |
| Arguments: repeat counts | 8 × 3, float64 | 856.1 | 306.8 | 2.79× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,373.0 | 849.9 | 2.79× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,304.9 | 3,332.4 | 2.79× faster |
| integer greater equal | 3 elements, int64 | 372.7 | 133.4 | 2.79× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,084.2 | 4,683.4 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,544.4 | 1,268.5 | 2.79× faster |
| Arguments: full like array fill | 8 × 3, float64 | 814.5 | 290.9 | 2.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,355.5 | 483.6 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,257.5 | 448.6 | 2.80× faster |
| divmod | 3 elements | 1,001.2 | 357.1 | 2.80× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,628.3 | 936.0 | 2.81× faster |
| Array method: prod | 3 elements | 649.7 | 231.2 | 2.81× faster |
| integer less equal | 3 elements, int64 | 372.5 | 132.2 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,355.0 | 480.9 | 2.82× faster |
| not equal | 3 elements | 378.9 | 134.4 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 699.0 | 247.8 | 2.82× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,755.7 | 1,330.7 | 2.82× faster |
| integer divmod | 3 elements, int64 | 1,000.7 | 354.4 | 2.82× faster |
| negative | 3 elements | 379.1 | 134.3 | 2.82× faster |
| integer less | 3 elements, int64 | 371.9 | 131.6 | 2.83× faster |
| searchsorted | 3 elements | 861.4 | 304.7 | 2.83× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,179.5 | 770.8 | 2.83× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,255.1 | 14,234.2 | 2.83× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,131.9 | 399.5 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.1 | 390.9 | 2.83× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 594,417.8 | 209,656.4 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,571.5 | 1,259.7 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,493.7 | 1,231.0 | 2.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 806.7 | 284.2 | 2.84× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,053.3 | 1,074.3 | 2.84× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,146.3 | 402.6 | 2.85× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 681.6 | 239.4 | 2.85× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,096.8 | 1,438.1 | 2.85× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,315.1 | 14,149.6 | 2.85× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,544.2 | 892.5 | 2.85× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,142.1 | 400.6 | 2.85× faster |
| normalize | 1,024 elements | 2,741.5 | 961.4 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.7 | 379.7 | 2.85× faster |
| greater | 3 elements | 382.3 | 134.1 | 2.85× faster |
| Arguments: array dtype | 512 × 3, int64 | 121,929.3 | 42,726.3 | 2.85× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,022.2 | 14,016.6 | 2.86× faster |
| flip | 1,024 elements | 444.5 | 155.5 | 2.86× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,034.0 | 14,006.1 | 2.86× faster |
| Arguments: take clip | 8 × 3, float64 | 995.5 | 348.1 | 2.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,938.0 | 1,726.6 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,509.9 | 1,226.8 | 2.86× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,471.7 | 1,213.2 | 2.86× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,538.3 | 886.6 | 2.86× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,100.9 | 384.2 | 2.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.7 | 407.4 | 2.87× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,068.9 | 1,419.0 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,098.6 | 383.1 | 2.87× faster |
| 2D vector addition | pre-existing rows | 397.8 | 138.7 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,080.2 | 376.6 | 2.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,098.7 | 383.0 | 2.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,057.4 | 1,763.1 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,309.6 | 455.6 | 2.87× faster |
| flip | 3 elements | 446.4 | 155.3 | 2.87× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,966.1 | 1,031.6 | 2.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.0 | 138.7 | 2.88× faster |
| fliplr | 3 elements | 381.8 | 132.7 | 2.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,115.8 | 387.6 | 2.88× faster |
| 3D vector component-wise division | pre-existing rows | 398.3 | 138.3 | 2.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.1 | 138.1 | 2.88× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,086.7 | 1,417.2 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,321.0 | 458.1 | 2.88× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,109.7 | 384.5 | 2.89× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 64,724,494.8 | 22,418,953.2 | 2.89× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,923.9 | 1,012.4 | 2.89× faster |
| Arguments: searchsorted right | 8 elements | 1,024.6 | 354.6 | 2.89× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,130.0 | 1,428.9 | 2.89× faster |
| operator.matmul | 1,024 elements | 864.0 | 298.8 | 2.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,086.8 | 375.8 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,022.4 | 353.4 | 2.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,009.3 | 348.8 | 2.89× faster |
| integer operator.invert | 3 elements, int64 | 351.1 | 120.9 | 2.90× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 344,990.5 | 118,773.4 | 2.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,064.5 | 1,742.4 | 2.91× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 207,004.5 | 71,215.7 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,344.1 | 462.1 | 2.91× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,147.1 | 394.3 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,947.4 | 1,355.9 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,265.3 | 434.6 | 2.91× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,404.4 | 1,168.9 | 2.91× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 206,924.4 | 71,022.3 | 2.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,151.0 | 1,767.5 | 2.91× faster |
| less equal | 3 elements | 388.2 | 133.1 | 2.92× faster |
| integer greater | 3 elements, int64 | 389.6 | 133.1 | 2.93× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,245.6 | 2,133.7 | 2.93× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,582.4 | 1,223.2 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,338.0 | 456.5 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,163.6 | 397.0 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,306.1 | 445.4 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,618.5 | 1,233.9 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,078.6 | 1,731.0 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,610.0 | 1,229.8 | 2.94× faster |
| positive | 1,024 elements | 847.0 | 288.4 | 2.94× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,399.9 | 476.6 | 2.94× faster |
| sort | 3 elements, non-monotonic | 814.0 | 276.8 | 2.94× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 625,627.4 | 212,727.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,171.5 | 1,758.0 | 2.94× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 181,805.8 | 61,780.1 | 2.94× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.2 | 367.9 | 2.95× faster |
| equal | 3 elements | 395.0 | 134.0 | 2.95× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,958,215.8 | 664,062.0 | 2.95× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,195,289.0 | 1,081,939.6 | 2.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 350,355.8 | 118,615.5 | 2.95× faster |
| integer operator.positive | 3 elements, int64 | 354.2 | 119.8 | 2.96× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 181,434.2 | 61,355.2 | 2.96× faster |
| 3D vector unary plus | pre-existing rows | 356.2 | 120.4 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,669.7 | 1,240.2 | 2.96× faster |
| random.uniform | 1,024 elements | 7,995.0 | 2,700.9 | 2.96× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,132.3 | 382.5 | 2.96× faster |
| 2D vector subtraction | pre-existing rows | 409.5 | 138.3 | 2.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 427.3 | 144.2 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,321.9 | 2,129.9 | 2.97× faster |
| integer operator.negative | 3 elements, int64 | 360.3 | 121.4 | 2.97× faster |
| 3D vector subtraction | pre-existing rows | 412.4 | 138.8 | 2.97× faster |
| 3D vector addition | pre-existing rows | 412.2 | 138.7 | 2.97× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,967,627.0 | 661,786.2 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,405.9 | 472.5 | 2.98× faster |
| integer operator.add | 3 elements, int64 | 392.0 | 131.7 | 2.98× faster |
| less | 3 elements | 397.1 | 133.3 | 2.98× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,785.3 | 8,986.7 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,375.9 | 461.5 | 2.98× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,667.9 | 1,229.8 | 2.98× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,670.5 | 1,230.4 | 2.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,255.2 | 420.3 | 2.99× faster |
| integer operator.bitwise or | 3 elements, int64 | 392.0 | 131.1 | 2.99× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,839.5 | 1,951.7 | 2.99× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 4,864.0 | 1,621.7 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,192.9 | 397.3 | 3.00× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,426.3 | 807.6 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.8 | 396.0 | 3.01× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,182.8 | 393.3 | 3.01× faster |
| operator.right shift | 3 elements | 404.4 | 134.3 | 3.01× faster |
| diag | 3 elements | 1,074.2 | 356.6 | 3.01× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,215.0 | 402.9 | 3.02× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,711.3 | 2,885.1 | 3.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,855.1 | 614.2 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,720.0 | 1,228.9 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,359.9 | 448.3 | 3.03× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,889.1 | 1,611.1 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,119.3 | 368.5 | 3.04× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,934.9 | 8,205.3 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,486.0 | 2,133.1 | 3.04× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 408,179.3 | 134,014.3 | 3.05× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,851.1 | 1,919.9 | 3.05× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,659.2 | 544.4 | 3.05× faster |
| diag | 32 elements | 1,412.6 | 463.3 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,260.0 | 1,395.3 | 3.05× faster |
| ix | 1,024 elements | 1,921.4 | 629.2 | 3.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,215.8 | 2,359.1 | 3.06× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,002.9 | 1,635.2 | 3.06× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,124.4 | 367.4 | 3.06× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,509.9 | 19,761.8 | 3.06× faster |
| integer operator.subtract | 3 elements, int64 | 403.2 | 131.7 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,774.4 | 1,558.2 | 3.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,132.2 | 369.4 | 3.06× faster |
| integer operator.not equal | 3 elements, int64 | 408.9 | 133.4 | 3.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.1 | 357.1 | 3.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,787.9 | 1,561.0 | 3.07× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,870.8 | 1,586.3 | 3.07× faster |
| integer operator.bitwise and | 3 elements, int64 | 407.7 | 132.7 | 3.07× faster |
| operator.left shift | 3 elements | 408.6 | 132.8 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.3 | 351.8 | 3.08× faster |
| integer operator.multiply | 3 elements, int64 | 406.4 | 132.1 | 3.08× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 427,261.9 | 138,763.3 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 356.1 | 3.08× faster |
| in-place subtract | 1,024 elements | 1,166.4 | 378.1 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.6 | 356.3 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,112.8 | 360.6 | 3.09× faster |
| 2D vector unary plus | pre-existing rows | 372.6 | 120.7 | 3.09× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,633.7 | 2,470.9 | 3.09× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,702.6 | 874.5 | 3.09× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,779.0 | 899.0 | 3.09× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,327.3 | 429.2 | 3.09× faster |
| integer operator.absolute | 3 elements, int64 | 372.7 | 120.5 | 3.09× faster |
| random.rand | 3 elements | 582.2 | 188.1 | 3.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,595.9 | 2,454.2 | 3.10× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,686.2 | 19,910.1 | 3.10× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,406.0 | 2,390.1 | 3.10× faster |
| operator.xor | 3 elements | 411.9 | 132.9 | 3.10× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,991.5 | 1,933.3 | 3.10× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,799.8 | 902.8 | 3.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.6 | 345.9 | 3.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,214.5 | 1,679.9 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,087.2 | 349.7 | 3.11× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,106.1 | 1,964.3 | 3.11× faster |
| bool | scalar 1,024 | 262.0 | 84.2 | 3.11× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 716.4 | 230.0 | 3.11× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,193.1 | 1,666.3 | 3.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.8 | 389.5 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,092.1 | 350.1 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.5 | 355.9 | 3.12× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,913.4 | 1,895.1 | 3.12× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,921.8 | 2,857.7 | 3.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,608.9 | 2,434.8 | 3.13× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,566.3 | 20,980.0 | 3.13× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 328,111.6 | 104,833.2 | 3.13× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.1 | 355.0 | 3.13× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 327,900.0 | 104,740.7 | 3.13× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,075.9 | 343.6 | 3.13× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,136.2 | 362.8 | 3.13× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 329,258.7 | 105,094.0 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,321.3 | 421.6 | 3.13× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,825.9 | 900.6 | 3.14× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,327.5 | 422.9 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,125.6 | 358.6 | 3.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,237.9 | 394.4 | 3.14× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 329,671.0 | 104,998.6 | 3.14× faster |
| in-place add | 1,024 elements | 1,187.0 | 378.0 | 3.14× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,014.7 | 1,596.9 | 3.14× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,018.4 | 1,596.1 | 3.14× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,045.8 | 1,604.6 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 628.2 | 199.7 | 3.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,806.3 | 574.2 | 3.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,825.9 | 1,849.1 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,504.5 | 1,746.0 | 3.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,093.4 | 346.7 | 3.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 968.2 | 307.0 | 3.15× faster |
| in-place bitwise xor | 1,024 elements | 1,134.0 | 359.5 | 3.15× faster |
| matmul | 1,024 elements | 922.2 | 291.9 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,132.9 | 358.4 | 3.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,360.6 | 2,011.9 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.7 | 355.3 | 3.17× faster |
| Arguments: fromiter count | 512 Python integers | 12,623.1 | 3,981.8 | 3.17× faster |
| bool | scalar 3 | 261.4 | 82.4 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,241.5 | 391.5 | 3.17× faster |
| Output reuse: maximum | 8 × 3, float64 | 612.9 | 193.2 | 3.17× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 741,833.0 | 233,687.8 | 3.17× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 145,240.3 | 45,710.0 | 3.18× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,427.3 | 449.1 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,110.1 | 349.2 | 3.18× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,988.4 | 10,059.3 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.6 | 370.7 | 3.18× faster |
| copy | 3 elements | 444.0 | 139.5 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,107.9 | 348.0 | 3.18× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 588,817.2 | 184,767.2 | 3.19× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,580.0 | 42,857.1 | 3.19× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 574,486.4 | 180,221.6 | 3.19× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,960.8 | 1,553.3 | 3.19× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,780.1 | 2,432.0 | 3.20× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,341.0 | 42,575.3 | 3.20× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,758.5 | 2,420.7 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,879.2 | 1,522.2 | 3.21× faster |
| Output reuse: divide | 8 × 3, float64 | 578.7 | 180.5 | 3.21× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,824.4 | 2,439.1 | 3.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,446.5 | 2,009.4 | 3.21× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,259.4 | 2,261.2 | 3.21× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,524.7 | 42,487.9 | 3.21× faster |
| Output reuse: minimum | 8 × 3, float64 | 611.5 | 190.2 | 3.22× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 462,237.8 | 143,681.3 | 3.22× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 580,833.2 | 180,539.8 | 3.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,186.6 | 368.5 | 3.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 619.1 | 192.1 | 3.22× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,203.0 | 993.9 | 3.22× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,302.0 | 42,274.4 | 3.22× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,535.2 | 23,401.4 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,670.6 | 1,756.5 | 3.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,149.3 | 355.9 | 3.23× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,179.0 | 984.3 | 3.23× faster |
| all | 1,024 elements | 2,442.1 | 756.0 | 3.23× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,909.0 | 1,519.1 | 3.23× faster |
| Output reuse: fmin | 8 × 3, float64 | 632.6 | 195.7 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,685.8 | 1,140.4 | 3.23× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,451.8 | 12,812.8 | 3.24× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 971.0 | 300.0 | 3.24× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 633.9 | 195.7 | 3.24× faster |
| ix | 3 elements | 1,912.4 | 590.5 | 3.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 970.5 | 299.6 | 3.24× faster |
| diff | 1,024 elements | 2,349.4 | 724.8 | 3.24× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,390.8 | 2,280.0 | 3.24× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,254.6 | 386.8 | 3.24× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,818,278.2 | 560,044.6 | 3.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.2 | 359.9 | 3.25× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 188,468.8 | 58,000.3 | 3.25× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,046.2 | 23,399.4 | 3.25× faster |
| Output reuse: copysign | 8 × 3, float64 | 588.9 | 181.1 | 3.25× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,188.2 | 1,595.2 | 3.25× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,407.9 | 1,662.2 | 3.25× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,377.2 | 2,265.1 | 3.26× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,376.0 | 422.1 | 3.26× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 188,396.0 | 57,789.4 | 3.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 590.5 | 181.0 | 3.26× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,296.1 | 397.2 | 3.26× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,217.0 | 1,598.9 | 3.26× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,234.3 | 990.6 | 3.26× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,993.1 | 1,528.5 | 3.27× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 188,465.8 | 57,674.9 | 3.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.8 | 361.3 | 3.27× faster |
| eye | 2 × 2 | 1,070.3 | 327.3 | 3.27× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,538.7 | 776.3 | 3.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.9 | 362.0 | 3.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.0 | 385.2 | 3.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,755.7 | 9,090.4 | 3.27× faster |
| flatnonzero | 3 elements | 966.5 | 295.3 | 3.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,291.2 | 394.4 | 3.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,275.2 | 389.4 | 3.27× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,457.8 | 3,804.4 | 3.27× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,411.8 | 2,263.2 | 3.27× faster |
| integer operator.less equal | 3 elements, int64 | 401.6 | 122.6 | 3.28× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,410.3 | 61,484.8 | 3.28× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,593.0 | 1,096.1 | 3.28× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,187.2 | 362.0 | 3.28× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,873.2 | 4,228.4 | 3.28× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,557.4 | 1,083.9 | 3.28× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,667.4 | 812.4 | 3.28× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.9 | 356.6 | 3.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,649.9 | 2,329.6 | 3.28× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,569.4 | 1,087.0 | 3.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,724.0 | 1,133.5 | 3.29× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,424.6 | 23,249.6 | 3.29× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,917.8 | 61,411.5 | 3.29× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,834.9 | 11,809.2 | 3.29× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,499.4 | 23,257.1 | 3.29× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,885.4 | 11,819.3 | 3.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,838.2 | 558.6 | 3.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 600.5 | 182.5 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,582.7 | 1,088.4 | 3.29× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,014.3 | 1,523.2 | 3.29× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,848.3 | 6,631.3 | 3.29× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,565.7 | 777.9 | 3.30× faster |
| hstack | 1,024 elements | 1,966.7 | 596.2 | 3.30× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,873.1 | 11,783.2 | 3.30× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 744,837.8 | 225,696.8 | 3.30× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,271.7 | 1,900.3 | 3.30× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,558.6 | 775.0 | 3.30× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,181.0 | 11,865.0 | 3.30× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,856,208.8 | 561,973.0 | 3.30× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 33,178.8 | 10,044.4 | 3.30× faster |
| greater equal | 3 elements | 442.3 | 133.9 | 3.30× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,747.1 | 831.4 | 3.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,189.9 | 359.9 | 3.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,712.3 | 61,002.3 | 3.31× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,045.2 | 19,066.0 | 3.31× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,823.8 | 60,730.3 | 3.31× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,050.6 | 1,527.0 | 3.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,553.5 | 1,073.9 | 3.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.9 | 416.4 | 3.31× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 22,044.7 | 6,661.3 | 3.31× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.3 | 362.1 | 3.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,548.9 | 3,788.2 | 3.31× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,821.1 | 12,019.3 | 3.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,644.2 | 6,834.0 | 3.31× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,747.9 | 6,560.5 | 3.31× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,563.8 | 773.3 | 3.32× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 370,286.6 | 111,534.4 | 3.32× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,426.8 | 60,666.4 | 3.32× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,683.0 | 6,521.5 | 3.32× faster |
| vstack | 1,024 elements | 2,457.0 | 739.0 | 3.32× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,658.0 | 3,804.8 | 3.33× faster |
| Output reuse: add | 8 × 3, float64 | 599.3 | 180.1 | 3.33× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,413.3 | 9,738.6 | 3.33× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,814.1 | 11,947.0 | 3.33× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,835.8 | 2,951.2 | 3.33× faster |
| in-place bitwise or | 1,024 elements | 1,150.5 | 345.1 | 3.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,439.6 | 3,730.0 | 3.33× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,922.1 | 3,871.7 | 3.34× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,568.5 | 1,068.1 | 3.34× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 552,324.4 | 165,302.2 | 3.34× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,232.0 | 368.6 | 3.34× faster |
| 2D vector negation | pre-existing rows | 402.6 | 120.4 | 3.34× faster |
| where | 3 elements | 817.7 | 244.5 | 3.34× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,107.0 | 2,125.0 | 3.34× faster |
| rollaxis | 16 × 64 | 634.2 | 189.5 | 3.35× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,436.3 | 60,103.5 | 3.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,555.2 | 3,744.0 | 3.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,066.7 | 914.4 | 3.35× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,991,368.0 | 1,189,812.6 | 3.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.9 | 326.9 | 3.36× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,039,119.8 | 1,202,326.0 | 3.36× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,878.0 | 60,067.5 | 3.36× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,789.0 | 829.6 | 3.36× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,117.6 | 332.4 | 3.36× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,422.1 | 422.9 | 3.36× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,796.0 | 13,321.2 | 3.36× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.1 | 108.2 | 3.36× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,587.0 | 1,065.9 | 3.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.7 | 416.2 | 3.37× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,657.9 | 789.7 | 3.37× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,680.9 | 795.9 | 3.37× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,447.4 | 2,507.5 | 3.37× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,458.8 | 1,026.0 | 3.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.1 | 355.3 | 3.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,865.9 | 3,812.7 | 3.37× faster |
| cumsum | 1,024 elements | 3,955.9 | 1,171.4 | 3.38× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,684.4 | 794.5 | 3.38× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,013.1 | 1,779.6 | 3.38× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,702.9 | 799.8 | 3.38× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,440.4 | 2,496.7 | 3.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,736.7 | 1,696.5 | 3.38× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,371.0 | 9,562.9 | 3.39× faster |
| integer operator.greater | 3 elements, int64 | 414.6 | 122.4 | 3.39× faster |
| integer operator.greater equal | 3 elements, int64 | 416.6 | 122.9 | 3.39× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,234.8 | 11,871.2 | 3.39× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,103.9 | 325.7 | 3.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,476.6 | 2,499.5 | 3.39× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,213.3 | 59,917.6 | 3.39× faster |
| integer operator.less | 3 elements, int64 | 414.9 | 122.3 | 3.39× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 366,299.0 | 107,846.2 | 3.40× faster |
| full | 1,024 elements | 1,022.2 | 300.9 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,697.0 | 1,676.6 | 3.40× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 794.2 | 233.7 | 3.40× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,785.9 | 819.6 | 3.40× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,345.7 | 43,051.3 | 3.40× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 344,286.7 | 101,235.7 | 3.40× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,669.8 | 1,667.1 | 3.40× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,833,197.2 | 1,420,119.0 | 3.40× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,656.9 | 3,716.7 | 3.41× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,205.7 | 11,804.1 | 3.41× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,285.7 | 14,752.6 | 3.41× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,307.0 | 42,916.4 | 3.41× faster |
| rollaxis | 1 × 3 | 634.0 | 186.0 | 3.41× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 145,762.7 | 42,749.7 | 3.41× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,337.2 | 1,565.2 | 3.41× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,452.3 | 3,650.7 | 3.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,059.3 | 14,670.3 | 3.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.4 | 318.4 | 3.41× faster |
| integer operator.equal | 3 elements, int64 | 420.0 | 122.9 | 3.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.2 | 319.2 | 3.42× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,016.4 | 14,614.6 | 3.42× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.5 | 319.2 | 3.42× faster |
| in-place bitwise and | 1,024 elements | 1,212.8 | 354.0 | 3.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.1 | 319.6 | 3.43× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,229.5 | 358.8 | 3.43× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,678.5 | 489.4 | 3.43× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,588.2 | 462.8 | 3.43× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,527.5 | 3,650.1 | 3.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.6 | 417.4 | 3.43× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,545.6 | 741.7 | 3.43× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,866.3 | 42,488.3 | 3.43× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,877.0 | 546.7 | 3.43× faster |
| unique: return index | 512 elements | 14,475.8 | 4,214.4 | 3.43× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,581.8 | 460.5 | 3.44× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,235.4 | 359.6 | 3.44× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,891.0 | 550.0 | 3.44× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,852,188.4 | 1,411,211.0 | 3.44× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,734.3 | 1,667.0 | 3.44× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,413.8 | 3,606.4 | 3.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 49,973.4 | 14,512.6 | 3.44× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,724.1 | 790.7 | 3.45× faster |
| full like | 1,024 elements | 1,235.2 | 358.4 | 3.45× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,817.9 | 3,718.1 | 3.45× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 31,229.6 | 9,051.2 | 3.45× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,117.1 | 323.8 | 3.45× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,247.3 | 14,561.7 | 3.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 350,406.4 | 101,535.9 | 3.45× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,037.8 | 11,597.5 | 3.45× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,350,291.2 | 680,789.2 | 3.45× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,609.3 | 466.0 | 3.45× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,560.9 | 3,637.2 | 3.45× faster |
| broadcast arrays | 3 elements | 1,224.0 | 354.4 | 3.45× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 39,909.1 | 11,546.5 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.5 | 1,244.0 | 3.46× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,351,883.6 | 680,290.6 | 3.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 49,931.0 | 14,428.0 | 3.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,361.7 | 14,549.4 | 3.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,234.8 | 356.5 | 3.46× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 55,469.3 | 16,014.5 | 3.46× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,922.3 | 1,131.8 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,520.1 | 3,612.1 | 3.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,116.6 | 322.1 | 3.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,097.3 | 1,181.7 | 3.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,089.3 | 14,446.1 | 3.47× faster |
| Contour: column slice add | 40 × 2, float64 | 976.0 | 281.2 | 3.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.2 | 374.1 | 3.47× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,571.0 | 3,619.2 | 3.47× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,829.9 | 1,677.9 | 3.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.1 | 318.9 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,728.4 | 3,662.8 | 3.48× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,888.6 | 94,317.3 | 3.48× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,609.6 | 5,639.7 | 3.48× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.3 | 388.4 | 3.48× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,473.3 | 710.8 | 3.48× faster |
| copy | 1,024 elements | 720.0 | 206.9 | 3.48× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.7 | 363.0 | 3.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,067.6 | 5,765.3 | 3.48× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,238.6 | 355.8 | 3.48× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,124.4 | 1,184.3 | 3.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,753.4 | 5,671.9 | 3.48× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,841.1 | 1,102.7 | 3.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,640.2 | 2,192.0 | 3.49× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,259.5 | 361.3 | 3.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,741.1 | 5,661.4 | 3.49× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,666.0 | 5,634.1 | 3.49× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,844.3 | 1,101.1 | 3.49× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,554.6 | 445.3 | 3.49× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,125.7 | 322.3 | 3.49× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,130.5 | 323.5 | 3.49× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,265.3 | 362.0 | 3.50× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,867.7 | 533.9 | 3.50× faster |
| broadcast arrays | 1,024 elements | 1,245.5 | 355.8 | 3.50× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,293.8 | 941.0 | 3.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,299.5 | 7,793.9 | 3.50× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,900.5 | 542.5 | 3.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,069.4 | 5,728.4 | 3.50× faster |
| interp.unordered | 1,024 elements | 61,462.4 | 17,542.2 | 3.50× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,293.5 | 939.8 | 3.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,676.0 | 25,869.0 | 3.51× faster |
| 3D vector negation | pre-existing rows | 423.0 | 120.6 | 3.51× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,237.3 | 352.6 | 3.51× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,239.7 | 25,710.9 | 3.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,796,967.6 | 1,366,679.6 | 3.51× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,721.2 | 775.1 | 3.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,880.3 | 1,105.0 | 3.51× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 581,111.6 | 165,467.8 | 3.51× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,270.7 | 361.8 | 3.51× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,597.8 | 454.8 | 3.51× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,357.0 | 25,710.3 | 3.51× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,786.1 | 2,214.8 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,383.7 | 25,699.3 | 3.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,699.4 | 9,012.6 | 3.52× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 513,284.8 | 145,917.6 | 3.52× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,994.2 | 566.9 | 3.52× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,894.8 | 538.6 | 3.52× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,371.1 | 389.5 | 3.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,238.2 | 351.7 | 3.52× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 19,873.2 | 5,644.6 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,623.9 | 2,164.5 | 3.52× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,046.8 | 1,148.6 | 3.52× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 146,322.0 | 41,523.0 | 3.52× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 514,995.8 | 146,113.3 | 3.52× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 19,859.3 | 5,634.3 | 3.52× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 90,622.0 | 25,695.7 | 3.53× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 514,827.1 | 145,973.0 | 3.53× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 332,130.8 | 94,161.1 | 3.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,319.4 | 8,876.6 | 3.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,491.7 | 2,406.7 | 3.53× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 145,980.7 | 41,348.7 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,817.7 | 2,214.2 | 3.53× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 146,476.7 | 41,459.0 | 3.53× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,868.0 | 811.8 | 3.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,340.3 | 25,565.7 | 3.53× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,172.3 | 331.7 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,138.3 | 1,454.0 | 3.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 145,834.7 | 41,261.3 | 3.53× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,871.5 | 529.5 | 3.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.3 | 368.3 | 3.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,170.0 | 8,808.0 | 3.54× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 960,602.4 | 271,237.8 | 3.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,356.2 | 382.8 | 3.54× faster |
| intp | scalar 1,024 | 293.8 | 82.9 | 3.54× faster |
| diff | 3 elements | 1,771.2 | 499.7 | 3.54× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,741.5 | 773.0 | 3.55× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,079.8 | 1,150.3 | 3.55× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,808.7 | 6,430.6 | 3.55× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,680.5 | 1,601.2 | 3.55× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,059.0 | 1,144.1 | 3.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,286.0 | 25,446.7 | 3.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 515,518.4 | 145,239.0 | 3.55× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,749.8 | 774.3 | 3.55× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,382.7 | 951.9 | 3.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 515,683.8 | 145,027.1 | 3.56× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 515,830.4 | 144,988.3 | 3.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,424.5 | 8,830.6 | 3.56× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,878,493.6 | 1,370,688.2 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,169.9 | 328.6 | 3.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,466.0 | 411.7 | 3.56× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 375,514.6 | 105,451.0 | 3.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,171.0 | 25,313.3 | 3.56× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 734.5 | 206.1 | 3.56× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,895.3 | 6,416.7 | 3.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,515.5 | 8,827.2 | 3.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,601.4 | 1,288.5 | 3.57× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,194.9 | 1,174.2 | 3.57× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,752.5 | 1,610.1 | 3.57× faster |
| Output reuse: all | 512 × 3, float64 | 8,604.8 | 2,407.1 | 3.57× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,597.0 | 446.3 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,299.6 | 8,727.5 | 3.59× faster |
| int64 | scalar 3 | 292.7 | 81.6 | 3.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,068.5 | 1,412.6 | 3.59× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,763.4 | 770.0 | 3.59× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 29,115.3 | 8,108.2 | 3.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.5 | 333.3 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,304.6 | 362.6 | 3.60× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 71,678.5 | 19,918.4 | 3.60× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,040.4 | 2,511.8 | 3.60× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,933.0 | 814.4 | 3.60× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,655.8 | 1,848.1 | 3.60× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,783.0 | 772.6 | 3.60× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,589.8 | 441.3 | 3.60× faster |
| intp | scalar 3 | 292.9 | 81.3 | 3.60× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,783.1 | 772.4 | 3.60× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 57,556.8 | 15,967.1 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,655.2 | 1,568.7 | 3.60× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,652.1 | 1,845.1 | 3.61× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,454.9 | 958.2 | 3.61× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,171.9 | 325.0 | 3.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,888.6 | 523.7 | 3.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,690.0 | 2,129.9 | 3.61× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 296,845.0 | 82,120.8 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,218.7 | 1,166.1 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,291.4 | 1,185.3 | 3.62× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,663.2 | 2,116.4 | 3.62× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,832.8 | 782.1 | 3.62× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,576.1 | 711.1 | 3.62× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,129.4 | 2,519.6 | 3.62× faster |
| eye | 32 × 32 | 1,534.6 | 423.4 | 3.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,387.9 | 1,210.5 | 3.62× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,094.3 | 2,508.8 | 3.62× faster |
| Output reuse: equal | 8 × 3, float64 | 613.3 | 169.1 | 3.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,499.8 | 2,067.8 | 3.63× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,470.4 | 6,464.5 | 3.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,384.6 | 381.2 | 3.63× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.4 | 326.3 | 3.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,399.5 | 6,979.6 | 3.64× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,041.4 | 1,659.8 | 3.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,703.0 | 8,707.0 | 3.64× faster |
| array equal | 3 elements | 1,226.4 | 336.7 | 3.64× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 300,899.4 | 82,556.4 | 3.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,707.6 | 1,290.9 | 3.65× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,337.1 | 8,591.0 | 3.65× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 512,720.3 | 140,525.9 | 3.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,434.0 | 1,215.0 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,182.0 | 323.8 | 3.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,232.5 | 1,433.4 | 3.65× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,866.1 | 785.1 | 3.65× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,451.7 | 397.3 | 3.65× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,813.0 | 19,918.2 | 3.66× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 746.0 | 204.0 | 3.66× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,855.5 | 780.6 | 3.66× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,810.4 | 85,823.3 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 614.1 | 167.4 | 3.67× faster |
| Output reuse: less | 8 × 3, float64 | 612.8 | 167.0 | 3.67× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,901.1 | 1,062.8 | 3.67× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,465.5 | 671.7 | 3.67× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,427.1 | 388.8 | 3.67× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 298,056.8 | 81,139.0 | 3.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.6 | 325.4 | 3.67× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 720.5 | 196.0 | 3.68× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 59,085.7 | 16,072.6 | 3.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 514,233.6 | 139,876.1 | 3.68× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,516.8 | 412.3 | 3.68× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,434.5 | 389.8 | 3.68× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,896.2 | 786.8 | 3.68× faster |
| int64 | scalar 1,024 | 305.6 | 83.0 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,685.7 | 1,542.6 | 3.69× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,192.8 | 323.5 | 3.69× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 386,285.8 | 104,733.0 | 3.69× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 316,479.1 | 85,795.6 | 3.69× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,992.7 | 811.0 | 3.69× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 591,740.6 | 160,336.8 | 3.69× faster |
| argmax | 3 elements | 929.2 | 251.7 | 3.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,329.2 | 359.9 | 3.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,328.4 | 1,441.1 | 3.70× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,812,413.6 | 490,152.8 | 3.70× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,888.9 | 780.8 | 3.70× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,257.0 | 24,391.3 | 3.70× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,561.1 | 53,901.6 | 3.70× faster |
| Output reuse: greater | 8 × 3, float64 | 616.2 | 166.4 | 3.70× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,168.9 | 1,125.9 | 3.70× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 735.5 | 198.6 | 3.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,719.4 | 24,494.3 | 3.70× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,912.9 | 785.9 | 3.71× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,101.3 | 24,308.4 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,966.3 | 1,069.9 | 3.71× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,209.7 | 24,297.7 | 3.71× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,460.0 | 24,361.0 | 3.71× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,464.9 | 394.5 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,748.7 | 1,816.8 | 3.71× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,293.0 | 24,300.0 | 3.72× faster |
| argmin | 3 elements | 937.5 | 252.3 | 3.72× faster |
| Output reuse: right shift | 8 × 3, int64 | 677.8 | 182.4 | 3.72× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 758.1 | 204.0 | 3.72× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,533.4 | 412.4 | 3.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.1 | 380.1 | 3.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,242.2 | 333.8 | 3.72× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,741.4 | 24,386.4 | 3.72× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,500.0 | 403.1 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,392.6 | 1,448.9 | 3.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,658.6 | 1,251.0 | 3.72× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,505.5 | 672.8 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 723.5 | 194.2 | 3.72× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,577.3 | 3,107.4 | 3.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,873.5 | 6,942.5 | 3.73× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 59,080.8 | 15,850.7 | 3.73× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,232.7 | 24,207.7 | 3.73× faster |
| Output reuse: left shift | 8 × 3, int64 | 682.3 | 183.0 | 3.73× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 314,915.2 | 84,441.4 | 3.73× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,986.5 | 1,068.8 | 3.73× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,178.7 | 8,090.1 | 3.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,679.1 | 2,325.4 | 3.73× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,312.2 | 53,667.6 | 3.73× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,496.9 | 3,079.6 | 3.73× faster |
| Output reuse: round | 8 × 3, float64 | 947.3 | 253.7 | 3.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,401.0 | 375.2 | 3.73× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,117.8 | 2,441.9 | 3.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 613.6 | 164.3 | 3.74× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 726.2 | 194.3 | 3.74× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,075.1 | 12,856.9 | 3.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 612.5 | 163.7 | 3.74× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,402.9 | 375.0 | 3.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,733.0 | 6,876.5 | 3.74× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,633.3 | 1,504.5 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,382.6 | 1,170.0 | 3.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,779.9 | 1,809.5 | 3.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,555.9 | 8,422.0 | 3.75× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 598,526.6 | 159,715.6 | 3.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,691.7 | 1,518.6 | 3.75× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,754.8 | 42,356.1 | 3.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,259.1 | 1,135.9 | 3.75× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,734.3 | 84,384.1 | 3.75× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,682.4 | 16,697.1 | 3.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,493.1 | 1,463.0 | 3.75× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,613.0 | 16,662.3 | 3.76× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,969.0 | 1,055.8 | 3.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,251.0 | 332.5 | 3.76× faster |
| distance | 1,024 elements | 2,364.3 | 628.2 | 3.76× faster |
| 2D vector cross product | pre-existing rows | 446.1 | 118.4 | 3.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,624.9 | 1,227.5 | 3.77× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,610.7 | 42,359.1 | 3.77× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,844,769.4 | 489,446.0 | 3.77× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 301,432.6 | 79,937.0 | 3.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,064.5 | 6,911.9 | 3.77× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,693.1 | 1,774.3 | 3.77× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 22,551.5 | 5,976.6 | 3.77× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,595.2 | 422.8 | 3.77× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 741.7 | 196.6 | 3.77× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,246.6 | 8,277.4 | 3.77× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,419.6 | 375.5 | 3.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,499.8 | 660.8 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,276.3 | 1,130.1 | 3.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,101.3 | 8,218.3 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,674.2 | 1,498.1 | 3.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,842.6 | 2,329.0 | 3.80× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,037.5 | 1,063.2 | 3.80× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,151.5 | 303.1 | 3.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 738.7 | 194.3 | 3.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,132.5 | 8,186.8 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,232.5 | 1,112.9 | 3.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,324.0 | 8,236.4 | 3.80× faster |
| Array method: sum | 3 elements | 565.0 | 148.5 | 3.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 677.4 | 178.0 | 3.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,520.9 | 8,275.3 | 3.81× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 748.2 | 196.3 | 3.81× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,388.0 | 10,072.3 | 3.81× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,727.5 | 3,600.7 | 3.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,265.1 | 8,196.2 | 3.81× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,962.4 | 774.7 | 3.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,819.7 | 1,783.4 | 3.82× faster |
| Contour: multiply row | 31 × 3, float64 | 1,118.0 | 291.7 | 3.83× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 676.4 | 176.4 | 3.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,285.0 | 8,157.3 | 3.84× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 742.1 | 193.4 | 3.84× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,708.6 | 7,736.6 | 3.84× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,258.0 | 1,627.4 | 3.85× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,246.9 | 324.1 | 3.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.8 | 325.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,599.5 | 1,193.5 | 3.85× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,626.9 | 3,014.6 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,114.7 | 288.9 | 3.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,441.0 | 1,150.0 | 3.86× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,948.8 | 10,080.1 | 3.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,546.5 | 1,434.5 | 3.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.9 | 325.2 | 3.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,588.9 | 1,186.5 | 3.87× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,989.0 | 3,610.8 | 3.87× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 196,483.3 | 50,711.7 | 3.87× faster |
| ones | 1,024 elements | 1,111.5 | 286.6 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,542.4 | 1,428.4 | 3.88× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,484.8 | 2,439.9 | 3.89× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,591.4 | 1,181.0 | 3.89× faster |
| Contour: multiply row | 32 × 3, float64 | 1,138.7 | 292.9 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,399.6 | 1,130.4 | 3.89× faster |
| Arguments: full dtype | 8 × 3, int64 | 918.8 | 236.1 | 3.89× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,016.3 | 773.8 | 3.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.5 | 319.8 | 3.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 689.4 | 176.2 | 3.91× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,480.1 | 633.1 | 3.92× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,630.9 | 1,181.4 | 3.92× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,165.9 | 297.0 | 3.93× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,180.2 | 2,080.7 | 3.93× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 374,569.0 | 95,144.9 | 3.94× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,615.3 | 7,521.0 | 3.94× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,668.2 | 1,185.5 | 3.94× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 374,970.4 | 95,153.6 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,043.3 | 264.7 | 3.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,284.6 | 325.7 | 3.94× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,565.1 | 650.1 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 875.0 | 221.6 | 3.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,532.5 | 1,147.5 | 3.95× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 379,922.1 | 96,097.0 | 3.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 566,552.8 | 143,185.4 | 3.96× faster |
| column stack | 3 elements | 1,641.1 | 414.5 | 3.96× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,776.7 | 5,751.2 | 3.96× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 379,817.3 | 95,861.7 | 3.96× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,163.1 | 2,060.0 | 3.96× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,883.8 | 475.2 | 3.96× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,098.9 | 2,294.3 | 3.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,172.9 | 799.6 | 3.97× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,193.1 | 1,056.0 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,050.6 | 264.4 | 3.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,147.6 | 792.0 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,106.4 | 278.4 | 3.97× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,877.5 | 472.2 | 3.98× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,307.7 | 1,584.0 | 3.98× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,263.5 | 1,572.6 | 3.98× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,697.6 | 82,173.4 | 3.99× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,031.7 | 1,511.6 | 3.99× faster |
| Output reuse: any | 512 × 3, float64 | 7,612.1 | 1,907.5 | 3.99× faster |
| Contour: assign row | 40 × 2, float64 | 280.8 | 70.2 | 4.00× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 24,891.9 | 6,218.5 | 4.00× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,558.1 | 1,388.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,391.0 | 2,095.5 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,145.4 | 1,035.2 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,048.3 | 261.8 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,065.3 | 266.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,062.9 | 265.1 | 4.01× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,319.5 | 328.5 | 4.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,271.4 | 2,059.0 | 4.02× faster |
| Contour: multiply row | 36 × 2, float64 | 1,144.1 | 284.8 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 900.1 | 224.0 | 4.02× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,281.9 | 2,060.3 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 887.5 | 220.3 | 4.03× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,065.2 | 264.4 | 4.03× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 314,193.2 | 77,978.6 | 4.03× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,752.1 | 1,426.1 | 4.03× faster |
| Contour: multiply row | 40 × 2, float64 | 1,164.1 | 288.6 | 4.03× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,057.6 | 262.0 | 4.04× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 311,427.6 | 77,111.4 | 4.04× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,906.5 | 4,680.3 | 4.04× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,051.4 | 260.2 | 4.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,241.7 | 307.1 | 4.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,691.4 | 1,407.4 | 4.04× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,977.4 | 76,841.6 | 4.05× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,986.5 | 2,467.6 | 4.05× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,930.8 | 3,440.4 | 4.05× faster |
| vecdot | 3 elements | 772.6 | 190.8 | 4.05× faster |
| Contour: multiply row | 47 × 2, float64 | 1,192.2 | 294.4 | 4.05× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,838.6 | 947.8 | 4.05× faster |
| linalg.norm | 1,024 elements | 1,260.9 | 311.3 | 4.05× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,833.2 | 4,896.2 | 4.05× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 331,577.5 | 81,841.4 | 4.05× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,257.0 | 802.1 | 4.06× faster |
| amax | 1,024 elements | 1,624.4 | 399.7 | 4.06× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,628.3 | 8,027.7 | 4.06× faster |
| Arguments: index range | 512 × 3, float64 | 29,950.4 | 7,367.0 | 4.07× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,636.7 | 8,019.1 | 4.07× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,057.3 | 259.5 | 4.07× faster |
| 2D vector addition | indexed row, tuple as left operand | 899.2 | 220.7 | 4.08× faster |
| Arguments: ones dtype | 8 × 3, int64 | 884.2 | 216.9 | 4.08× faster |
| repeat | 3 elements | 870.8 | 213.6 | 4.08× faster |
| Contour: multiply row | 48 × 2, float64 | 1,209.2 | 296.5 | 4.08× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,741.7 | 917.5 | 4.08× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,994.8 | 4,900.4 | 4.08× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 456,014.1 | 111,730.3 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 919.3 | 225.1 | 4.08× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 633,322.0 | 155,086.8 | 4.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,889,284.6 | 952,385.2 | 4.08× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 14,076.2 | 3,440.0 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,992.1 | 975.1 | 4.09× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 584,273.4 | 142,682.2 | 4.09× faster |
| Array method: max | 3 elements | 581.0 | 141.6 | 4.10× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 455,940.5 | 111,115.5 | 4.10× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,233.7 | 300.0 | 4.11× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 312,197.2 | 75,918.4 | 4.11× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,453.0 | 1,082.6 | 4.11× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,054.8 | 1,958.1 | 4.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,851.5 | 5,308.5 | 4.12× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,145.4 | 3,190.1 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,060.6 | 257.3 | 4.12× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,838.4 | 1,900.9 | 4.12× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,929.2 | 467.8 | 4.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,839.2 | 1,173.2 | 4.12× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,081.1 | 1,958.4 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 912.7 | 221.0 | 4.13× faster |
| 3D vector addition | indexed row, tuple as right operand | 920.9 | 222.9 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,531.9 | 5,212.0 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 905.8 | 219.1 | 4.13× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,692.7 | 892.9 | 4.14× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,599.3 | 40,761.9 | 4.14× faster |
| Array method: min | 3 elements | 581.1 | 140.4 | 4.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,236.8 | 3,440.3 | 4.14× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,548.5 | 40,968.7 | 4.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 907.3 | 219.2 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 909.4 | 219.5 | 4.14× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,183.0 | 284.8 | 4.15× faster |
| identity | 2 × 2 | 1,471.0 | 353.9 | 4.16× faster |
| 3D vector addition | indexed row, tuple as left operand | 935.0 | 224.4 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,249.2 | 299.7 | 4.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,182.5 | 283.4 | 4.17× faster |
| amin | 1,024 elements | 1,655.4 | 396.6 | 4.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,155.5 | 276.6 | 4.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,482.7 | 832.9 | 4.18× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,694.5 | 404.8 | 4.19× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,559.1 | 1,325.5 | 4.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,536.0 | 5,372.7 | 4.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,282.9 | 544.3 | 4.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,629.2 | 1,103.1 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 915.6 | 218.1 | 4.20× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,553.7 | 1,322.8 | 4.20× faster |
| logical and: int64 / float scalar first | 576 elements | 1,778.7 | 423.4 | 4.20× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,460.3 | 3,440.2 | 4.20× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,962.2 | 466.6 | 4.21× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 931.4 | 221.4 | 4.21× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,333.0 | 316.7 | 4.21× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 159,131.2 | 37,793.0 | 4.21× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,505.5 | 831.6 | 4.22× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,196.3 | 520.6 | 4.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,807.7 | 902.4 | 4.22× faster |
| logical and: int64 / float scalar | 576 elements | 1,792.3 | 424.8 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 948.9 | 224.8 | 4.22× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,524.6 | 1,308.6 | 4.22× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 4,026.9 | 953.4 | 4.22× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,922.3 | 1,875.1 | 4.22× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,806.7 | 1,846.6 | 4.23× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,951.8 | 934.3 | 4.23× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,349.5 | 2,916.7 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,169.9 | 276.1 | 4.24× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,801.0 | 1,840.5 | 4.24× faster |
| Array protocol: iter | 3 int64 elements | 574.8 | 135.6 | 4.24× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,989.4 | 1,176.7 | 4.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,226.6 | 524.9 | 4.24× faster |
| array equiv | 3 elements | 1,500.9 | 353.7 | 4.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,454.0 | 1,755.0 | 4.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,630.8 | 3,442.0 | 4.25× faster |
| around | 3 elements | 974.9 | 229.3 | 4.25× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,871.0 | 1,851.4 | 4.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,929.6 | 923.9 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 947.5 | 222.8 | 4.25× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,883.5 | 1,852.6 | 4.26× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,783.3 | 1,828.9 | 4.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,909,422.8 | 448,438.0 | 4.26× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,739.7 | 877.8 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 952.0 | 223.0 | 4.27× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,811.4 | 3,702.3 | 4.27× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,927.1 | 1,855.4 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,160.9 | 973.5 | 4.27× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,651.0 | 1,788.5 | 4.28× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 476,316.4 | 111,146.1 | 4.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,452.5 | 1,972.1 | 4.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,252.7 | 291.9 | 4.29× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 479,236.0 | 111,538.0 | 4.30× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 479,835.0 | 111,563.0 | 4.30× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 478,966.1 | 111,295.2 | 4.30× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,871.7 | 5,079.5 | 4.31× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,601.3 | 1,764.3 | 4.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,105.2 | 488.6 | 4.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 479,915.7 | 111,373.9 | 4.31× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,461.0 | 1,499.3 | 4.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 484,182.4 | 112,329.7 | 4.31× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,447.1 | 1,495.5 | 4.31× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,152.4 | 267.2 | 4.31× faster |
| Contour: add row in-place | 31 × 3, float64 | 999.8 | 231.6 | 4.32× faster |
| linspace: dtype=int64 | 512 samples | 7,347.3 | 1,702.3 | 4.32× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,035.0 | 1,628.2 | 4.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,593.5 | 1,293.4 | 4.32× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,320.7 | 536.4 | 4.33× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,037.3 | 1,625.9 | 4.33× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,695.5 | 1,315.7 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,816.6 | 5,268.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,776.5 | 1,795.5 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,265.3 | 292.1 | 4.33× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 21,892.6 | 5,053.8 | 4.33× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,032.5 | 1,391.6 | 4.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 957.8 | 220.6 | 4.34× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,694.5 | 1,310.6 | 4.34× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,377.0 | 1,235.1 | 4.35× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,372.6 | 543.0 | 4.37× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,565.1 | 2,646.4 | 4.37× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,234.7 | 739.6 | 4.37× faster |
| argsort | 3 elements, non-monotonic | 1,175.3 | 268.5 | 4.38× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,233.6 | 737.9 | 4.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,179.1 | 269.0 | 4.38× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,185.6 | 270.1 | 4.39× faster |
| identity | 32 × 32 | 1,970.8 | 448.9 | 4.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,553.4 | 2,630.5 | 4.39× faster |
| ptp | 3 elements | 2,076.2 | 472.3 | 4.40× faster |
| Output reuse: stack | 512 × 3, float64 | 7,273.1 | 1,654.2 | 4.40× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 201,958.7 | 45,927.6 | 4.40× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 201,389.5 | 45,792.3 | 4.40× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,655.8 | 2,648.2 | 4.40× faster |
| moveaxis | 16 × 64 | 2,126.8 | 483.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,699.6 | 1,294.0 | 4.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,855.9 | 1,323.7 | 4.42× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,154.1 | 936.3 | 4.44× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,480.8 | 2,812.8 | 4.44× faster |
| full like | 3 elements | 884.1 | 199.2 | 4.44× faster |
| logical and: int64 / int scalar first | 576 elements | 1,861.4 | 418.9 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,934.2 | 434.9 | 4.45× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 350,220.5 | 78,741.6 | 4.45× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 350,448.8 | 78,712.8 | 4.45× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,873.4 | 1,768.3 | 4.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,574.5 | 1,250.9 | 4.46× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,839.7 | 1,757.9 | 4.46× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,705.8 | 71,396.6 | 4.46× faster |
| logical and: int64 / int scalar | 576 elements | 1,874.7 | 419.8 | 4.47× faster |
| Contour: add row in-place | 32 × 3, float64 | 997.4 | 223.1 | 4.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,376.4 | 2,095.0 | 4.48× faster |
| take | 3 elements | 909.7 | 203.3 | 4.48× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,752.6 | 2,625.9 | 4.48× faster |
| moveaxis | 1 × 3 | 2,158.3 | 482.1 | 4.48× faster |
| stack | 1,024 elements | 2,871.6 | 639.1 | 4.49× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,737.2 | 71,152.0 | 4.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,957.3 | 1,992.0 | 4.50× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,612.6 | 6,136.3 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,544.9 | 343.0 | 4.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,920.4 | 869.9 | 4.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,013.5 | 890.5 | 4.51× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,453,224.0 | 544,245.6 | 4.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,536.0 | 2,112.5 | 4.51× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 315,707.7 | 69,724.4 | 4.53× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,371.9 | 2,947.5 | 4.54× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,866.0 | 1,513.0 | 4.54× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 727,641.2 | 160,334.4 | 4.54× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 4,100.7 | 903.5 | 4.54× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,304.3 | 77,111.4 | 4.54× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 43,060.5 | 9,468.0 | 4.55× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,920.8 | 76,916.2 | 4.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,290.9 | 940.5 | 4.56× faster |
| coplanar: integer points | 10,000 elements | 124,073.9 | 27,160.4 | 4.57× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,538.0 | 2,962.3 | 4.57× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,850.3 | 69,725.2 | 4.57× faster |
| fabs | 1,024 elements | 1,820.3 | 397.5 | 4.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,787.6 | 826.9 | 4.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,385.5 | 957.4 | 4.58× faster |
| isposinf | 3 elements | 1,589.0 | 346.2 | 4.59× faster |
| ones like | 1,024 elements | 1,453.1 | 315.8 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,317.7 | 503.3 | 4.60× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,038.3 | 225.0 | 4.62× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,852.5 | 401.3 | 4.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,959.2 | 1,072.7 | 4.62× faster |
| vstack | 3 elements | 1,817.6 | 392.3 | 4.63× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,036.6 | 223.7 | 4.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,464.9 | 962.5 | 4.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,201.3 | 903.1 | 4.65× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 214,304.9 | 45,974.6 | 4.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,197.8 | 1,113.8 | 4.67× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,587,923.0 | 982,082.2 | 4.67× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,968.8 | 1,277.6 | 4.67× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,277,061.0 | 487,153.2 | 4.67× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,980.2 | 1,278.8 | 4.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,188.5 | 1,109.4 | 4.68× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,021.4 | 218.4 | 4.68× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,579.6 | 1,406.0 | 4.68× faster |
| full | 3 elements | 725.0 | 154.9 | 4.68× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,369.3 | 506.0 | 4.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,713.5 | 793.0 | 4.68× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,598,261.0 | 981,459.8 | 4.69× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,145.9 | 1,097.4 | 4.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,586.1 | 1,404.2 | 4.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 917,738.8 | 195,305.0 | 4.70× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,084.2 | 6,614.5 | 4.70× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,292.8 | 487.8 | 4.70× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 215,264.2 | 45,792.4 | 4.70× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,017.5 | 216.1 | 4.71× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 907,072.8 | 192,641.4 | 4.71× faster |
| unravel index | 1,024 elements | 15,633.0 | 3,317.1 | 4.71× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,219.6 | 258.6 | 4.72× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,016.5 | 427.4 | 4.72× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,810,370.2 | 595,070.2 | 4.72× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,901.6 | 1,037.3 | 4.73× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,147.2 | 454.1 | 4.73× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 739.5 | 156.4 | 4.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,479.4 | 735.7 | 4.73× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 924,479.0 | 195,398.6 | 4.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,885.3 | 1,032.0 | 4.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,990.8 | 842.8 | 4.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 74,661.0 | 15,766.1 | 4.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 74,782.1 | 15,760.8 | 4.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,956.5 | 1,043.4 | 4.75× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,158.6 | 1,716.7 | 4.75× faster |
| Output reuse: sum | 512 × 3, float64 | 9,142.6 | 1,923.7 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 726.8 | 152.8 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 714.7 | 150.1 | 4.76× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,252.5 | 1,312.2 | 4.76× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,328.0 | 7,405.1 | 4.77× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,933.2 | 1,242.9 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 731.0 | 152.9 | 4.78× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,896.1 | 2,905.9 | 4.78× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 4,063.0 | 848.6 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 735.7 | 153.6 | 4.79× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,462.8 | 305.4 | 4.79× faster |
| 2D vector addition | existing row, tuple as right operand | 720.9 | 150.5 | 4.79× faster |
| array | 1,024 elements | 30,240.0 | 6,311.3 | 4.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,561.5 | 325.0 | 4.80× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 29,021.1 | 6,033.0 | 4.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,037.7 | 1,046.9 | 4.81× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,340,871.6 | 485,338.4 | 4.82× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,319.8 | 1,310.2 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 727.2 | 150.6 | 4.83× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,839.5 | 2,865.2 | 4.83× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,671.2 | 1,377.9 | 4.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,331.5 | 1,100.9 | 4.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,025.3 | 1,037.4 | 4.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 29,141.1 | 6,014.9 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 729.0 | 150.4 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 760.1 | 156.7 | 4.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,757.8 | 2,628.5 | 4.85× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,397.9 | 2,553.4 | 4.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 29,208.9 | 6,014.6 | 4.86× faster |
| unique: return counts | 512 elements | 13,462.9 | 2,770.5 | 4.86× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,765,962.4 | 1,185,551.6 | 4.86× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 7,218.2 | 1,483.0 | 4.87× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,746,351.0 | 1,178,816.2 | 4.87× faster |
| 3D vector addition | existing row, tuple as right operand | 752.0 | 154.2 | 4.88× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,559.6 | 524.9 | 4.88× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,420.0 | 63,038.1 | 4.88× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,060.4 | 62,714.5 | 4.88× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 83,700.4 | 17,140.4 | 4.88× faster |
| inner | 3 elements | 756.6 | 154.8 | 4.89× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,520.8 | 515.8 | 4.89× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 83,832.3 | 17,150.0 | 4.89× faster |
| Array method: any | 3 elements | 1,136.5 | 232.5 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,919.2 | 1,414.8 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 754.7 | 154.2 | 4.89× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,799.5 | 62,822.2 | 4.90× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 942,166.0 | 192,288.8 | 4.90× faster |
| repeat | 1,024 elements | 2,956.4 | 603.2 | 4.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 83,728.3 | 17,059.3 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 753.0 | 153.4 | 4.91× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,435.8 | 1,714.7 | 4.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 768.2 | 156.1 | 4.92× faster |
| 2D vector addition | existing row, tuple as left operand | 753.9 | 153.2 | 4.92× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,944.6 | 800.1 | 4.93× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 29,787.0 | 6,041.1 | 4.93× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 62,718.5 | 12,711.8 | 4.93× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,115,235.2 | 428,630.2 | 4.93× faster |
| round | 3 elements | 932.5 | 188.9 | 4.94× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 705,962.2 | 142,967.6 | 4.94× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,898.4 | 1,397.0 | 4.94× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 309,365.3 | 62,634.8 | 4.94× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,407.5 | 8,788.0 | 4.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,226.9 | 1,058.1 | 4.94× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,840.8 | 777.2 | 4.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,494.1 | 302.3 | 4.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,834.2 | 1,180.0 | 4.94× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 33,524.1 | 6,780.1 | 4.94× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,215.1 | 1,458.9 | 4.95× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,395.6 | 1,697.4 | 4.95× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,458.5 | 8,381.0 | 4.95× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,352.7 | 8,758.1 | 4.95× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,383.1 | 480.4 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 763.5 | 153.8 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,092.5 | 1,225.1 | 4.97× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,182.6 | 8,681.5 | 4.97× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,907.2 | 383.1 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 782.6 | 157.2 | 4.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,030.4 | 1,010.0 | 4.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,109.0 | 1,025.5 | 4.98× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,283.5 | 2,864.4 | 4.99× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 14,233.9 | 2,854.4 | 4.99× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,206.7 | 442.0 | 4.99× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,734.0 | 1,147.5 | 5.00× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,550.7 | 11,911.7 | 5.00× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,720.3 | 1,143.3 | 5.00× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,494.5 | 698.2 | 5.00× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 947,341.6 | 189,252.8 | 5.01× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,547.2 | 2,505.2 | 5.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,216.4 | 841.8 | 5.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,354.5 | 1,266.2 | 5.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,343.5 | 8,633.2 | 5.02× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,656.5 | 528.5 | 5.03× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 8,072.5 | 1,605.9 | 5.03× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,005.8 | 1,193.4 | 5.03× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,235.3 | 444.1 | 5.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,099.0 | 1,013.0 | 5.03× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 181,021.6 | 35,955.2 | 5.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,938.9 | 2,568.9 | 5.04× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,058.4 | 3,981.1 | 5.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,430.2 | 482.1 | 5.04× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,937.3 | 35,887.8 | 5.04× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,512.2 | 696.5 | 5.04× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,381.4 | 1,265.5 | 5.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,207.5 | 3,809.0 | 5.04× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,054.8 | 3,976.8 | 5.04× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,521.2 | 697.9 | 5.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,958.0 | 1,180.5 | 5.05× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,994.9 | 1,187.6 | 5.05× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,189.5 | 1,621.7 | 5.05× faster |
| in-place mod | 3 elements | 859.5 | 170.1 | 5.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,763.3 | 1,138.1 | 5.06× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,643.3 | 8,025.1 | 5.06× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,114.0 | 1,206.5 | 5.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,942.3 | 383.0 | 5.07× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,672.4 | 1,511.9 | 5.07× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,169.0 | 1,411.7 | 5.08× faster |
| indices | 32 × 32 | 3,309.4 | 651.5 | 5.08× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,796,283.6 | 550,397.2 | 5.08× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,613.7 | 7,992.0 | 5.08× faster |
| isclose | 1,024 elements | 17,778.6 | 3,491.7 | 5.09× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,078.6 | 1,193.4 | 5.09× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,191.5 | 1,608.0 | 5.09× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,590.6 | 2,863.3 | 5.10× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,549.8 | 696.6 | 5.10× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,558.9 | 1,287.0 | 5.10× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,720.9 | 1,514.4 | 5.10× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,159.3 | 1,404.1 | 5.10× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,248.5 | 1,617.3 | 5.10× faster |
| in-place right shift | 3 elements | 887.6 | 173.5 | 5.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,570.1 | 2,064.9 | 5.12× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,431.1 | 1,255.9 | 5.12× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,575.5 | 2,258.5 | 5.13× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,558.6 | 304.0 | 5.13× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,603.4 | 1,677.1 | 5.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 87,737.6 | 17,070.7 | 5.14× faster |
| in-place bitwise or | 3 elements | 849.0 | 165.1 | 5.14× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,183.6 | 8,394.4 | 5.14× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 315,986.1 | 61,233.6 | 5.16× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,315.1 | 8,779.9 | 5.16× faster |
| mean: empty rows | 576 elements | 7,175.4 | 1,388.2 | 5.17× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,603.8 | 503.3 | 5.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,780.9 | 730.6 | 5.17× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,532.5 | 295.9 | 5.18× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 33,602.7 | 6,484.4 | 5.18× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,865.9 | 1,324.8 | 5.18× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,560.5 | 1,265.8 | 5.18× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,488.9 | 480.1 | 5.18× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,575.7 | 2,425.3 | 5.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,082,077.4 | 978,849.2 | 5.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,742.6 | 4,566.0 | 5.20× faster |
| in-place floor divide | 3 elements | 936.0 | 180.0 | 5.20× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 371,875.0 | 71,507.0 | 5.20× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 371,798.2 | 71,432.8 | 5.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,316.9 | 829.3 | 5.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,346.5 | 3,711.4 | 5.21× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,187.2 | 8,666.2 | 5.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,890.5 | 1,129.2 | 5.22× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,613.9 | 61,062.8 | 5.22× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,379.4 | 71,299.8 | 5.22× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,014.4 | 1,151.3 | 5.22× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,511.2 | 2,394.7 | 5.22× faster |
| deg2rad | 1,024 elements | 1,752.7 | 335.3 | 5.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,953.9 | 3,816.6 | 5.23× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 372,496.8 | 71,227.6 | 5.23× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,406.2 | 650.9 | 5.23× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,723.0 | 37,393.4 | 5.23× faster |
| Output reuse: radians | 512 × 3, float64 | 2,403.2 | 458.7 | 5.24× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,126,119.6 | 978,028.8 | 5.24× faster |
| zeros like: dtype=bool | 8 elements | 1,070.2 | 203.8 | 5.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,752.4 | 2,235.1 | 5.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,622.0 | 2,588.1 | 5.26× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,404.0 | 456.4 | 5.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,873.0 | 3,772.6 | 5.27× faster |
| Contour: bound column add | 40 × 2, float64 | 540.9 | 102.6 | 5.27× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,515.6 | 1,615.5 | 5.27× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,202.4 | 1,365.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,495.0 | 849.5 | 5.29× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,525.8 | 37,303.8 | 5.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,161.5 | 1,538.6 | 5.30× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,494.8 | 2,355.1 | 5.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,787.9 | 713.5 | 5.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,956.1 | 4,511.4 | 5.31× faster |
| Output reuse: mean | 512 × 3, float64 | 11,552.4 | 2,175.5 | 5.31× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,107.7 | 208.6 | 5.31× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,444.6 | 647.3 | 5.32× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,721.2 | 36,768.0 | 5.32× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,395.8 | 2,325.4 | 5.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,545.3 | 475.7 | 5.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,739.5 | 4,435.0 | 5.35× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,818.8 | 2,394.2 | 5.35× faster |
| tile | 1,024 elements | 2,938.6 | 548.5 | 5.36× faster |
| cross | 1,024 × 3 | 23,412.1 | 4,361.6 | 5.37× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,960.9 | 737.3 | 5.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,001.6 | 4,466.5 | 5.37× faster |
| Array protocol: repr | 1,024 int64 elements | 31,540.9 | 5,855.4 | 5.39× faster |
| in-place multiply | 3 elements | 856.9 | 159.0 | 5.39× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,671.6 | 36,680.8 | 5.39× faster |
| zeros like: dtype=bool | 512 elements | 1,117.2 | 206.9 | 5.40× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,499.3 | 462.9 | 5.40× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,446.5 | 452.8 | 5.40× faster |
| meshgrid | two 32-element vectors | 12,303.1 | 2,274.2 | 5.41× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,818.6 | 2,920.9 | 5.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,877.5 | 1,449.1 | 5.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,537.5 | 1,202.0 | 5.44× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,574.2 | 1,206.9 | 5.45× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,533.9 | 281.5 | 5.45× faster |
| Output reuse: std | 512 × 3, float64 | 29,623.8 | 5,435.5 | 5.45× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,561.0 | 285.9 | 5.46× faster |
| allclose | 1,024 elements | 19,817.8 | 3,628.5 | 5.46× faster |
| zeros like: dtype=int | 8 elements | 1,079.8 | 197.6 | 5.47× faster |
| in-place subtract | 3 elements | 864.0 | 158.0 | 5.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,251.9 | 410.7 | 5.48× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,949.3 | 720.2 | 5.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,683.8 | 488.8 | 5.49× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,794.5 | 690.7 | 5.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,929.4 | 6,709.9 | 5.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,996.0 | 725.5 | 5.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,294.9 | 1,323.4 | 5.51× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,577.1 | 286.0 | 5.51× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,447.0 | 1,169.1 | 5.51× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,862.6 | 3,777.9 | 5.52× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,866.8 | 3,777.5 | 5.52× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,666.6 | 1,206.8 | 5.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,680.4 | 485.1 | 5.53× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,267.7 | 410.4 | 5.53× faster |
| rad2deg | 1,024 elements | 1,762.3 | 318.8 | 5.53× faster |
| degrees | 1,024 elements | 1,763.4 | 318.8 | 5.53× faster |
| in-place true divide | 3 elements | 930.5 | 168.1 | 5.54× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,470.5 | 445.7 | 5.54× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,551.3 | 1,181.9 | 5.54× faster |
| radians | 1,024 elements | 1,766.3 | 318.5 | 5.55× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 65,503.8 | 11,806.8 | 5.55× faster |
| integer divide | 3 elements, int64 | 835.6 | 150.4 | 5.56× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,167.5 | 1,288.7 | 5.56× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,905.5 | 342.5 | 5.56× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,698.5 | 1,021.3 | 5.58× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,669.8 | 1,195.2 | 5.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,170.1 | 747.0 | 5.58× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,524.0 | 452.0 | 5.58× faster |
| integer operator.matmul | 3 elements, int64 | 759.1 | 135.9 | 5.59× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,857.5 | 1,402.0 | 5.60× faster |
| in-place bitwise xor | 3 elements | 874.9 | 156.0 | 5.61× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,882.3 | 1,761.1 | 5.61× faster |
| integer true divide | 3 elements, int64 | 844.2 | 150.3 | 5.62× faster |
| Output reuse: stack | 8 × 3, float64 | 2,254.6 | 401.3 | 5.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,901.7 | 1,406.0 | 5.62× faster |
| Output reuse: prod | 512 × 3, float64 | 8,765.9 | 1,559.3 | 5.62× faster |
| Array method: mean | 1,024 elements | 2,186.1 | 388.8 | 5.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,900.5 | 4,249.0 | 5.62× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,776.4 | 1,203.9 | 5.63× faster |
| zeros like: dtype=float | 8 elements | 1,092.2 | 193.8 | 5.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,367.1 | 773.6 | 5.65× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,584.1 | 280.1 | 5.66× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,360.6 | 58,380.6 | 5.66× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 90,721.9 | 16,018.0 | 5.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,440.5 | 2,372.4 | 5.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,439.6 | 783.5 | 5.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,024.4 | 1,765.3 | 5.68× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,474.6 | 4,306.0 | 5.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,770.1 | 663.3 | 5.68× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 331,411.4 | 58,260.9 | 5.69× faster |
| Output reuse: var | 512 × 3, float64 | 28,782.6 | 5,056.7 | 5.69× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,599.8 | 58,011.3 | 5.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,276.0 | 4,259.4 | 5.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,330.0 | 759.5 | 5.70× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,527.5 | 618.7 | 5.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,447.4 | 780.0 | 5.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,193.4 | 559.9 | 5.70× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,880.0 | 57,943.4 | 5.71× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,689.8 | 646.1 | 5.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,859.5 | 4,519.0 | 5.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,316.6 | 4,238.4 | 5.74× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 91,874.4 | 15,992.7 | 5.74× faster |
| zeros like: dtype=float | 512 elements | 1,302.8 | 226.7 | 5.75× faster |
| in-place add | 3 elements | 891.5 | 155.1 | 5.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,079.6 | 4,709.5 | 5.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,288.7 | 397.3 | 5.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,228.4 | 559.4 | 5.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,109.5 | 4,524.0 | 5.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,832.6 | 663.7 | 5.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,954.0 | 4,489.0 | 5.78× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 14,353.5 | 2,478.0 | 5.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,766.5 | 1,167.5 | 5.80× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,941.9 | 334.5 | 5.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,211.4 | 1,069.2 | 5.81× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 47,055.2 | 8,099.9 | 5.81× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,873.5 | 1,010.8 | 5.81× faster |
| zeros like: dtype=int | 512 elements | 1,313.7 | 226.0 | 5.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,472.0 | 4,210.6 | 5.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,891.5 | 1,013.6 | 5.81× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,228.0 | 1,242.3 | 5.82× faster |
| in-place bitwise and | 3 elements | 909.0 | 156.0 | 5.83× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,125.6 | 5,163.4 | 5.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,875.9 | 1,006.6 | 5.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,705.6 | 2,346.0 | 5.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,390.1 | 4,517.0 | 5.84× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,811.0 | 1,164.8 | 5.85× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,628.4 | 619.5 | 5.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,470.0 | 933.5 | 5.86× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,320.8 | 1,078.5 | 5.86× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 38,100.0 | 6,494.0 | 5.87× faster |
| Arguments: std correction | 512 × 3, float64 | 30,327.5 | 5,163.7 | 5.87× faster |
| random.randint | 1,024 elements | 11,657.7 | 1,981.9 | 5.88× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,801.0 | 645.1 | 5.89× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,637.2 | 5,197.8 | 5.89× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,102.4 | 525.2 | 5.91× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,172.4 | 367.2 | 5.92× faster |
| Arguments: index range | 8 × 3, float64 | 2,385.3 | 403.0 | 5.92× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,826.9 | 308.3 | 5.92× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,999.2 | 1,180.4 | 5.93× faster |
| in-place left shift | 3 elements | 895.6 | 150.9 | 5.94× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,279.0 | 1,056.7 | 5.94× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,087.8 | 519.4 | 5.94× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 648.2 | 109.0 | 5.94× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,427.8 | 1,080.8 | 5.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,980.5 | 1,172.1 | 5.96× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 48,232.1 | 8,091.6 | 5.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,596.1 | 932.8 | 6.00× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,230.7 | 3,029.1 | 6.02× faster |
| clip | 3 elements | 1,894.6 | 314.8 | 6.02× faster |
| Arguments: var correction | 512 × 3, float64 | 29,125.6 | 4,821.6 | 6.04× faster |
| hstack | 3 elements | 1,356.4 | 224.4 | 6.04× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 669.7 | 110.8 | 6.05× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,621.9 | 926.4 | 6.07× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,364.5 | 2,033.3 | 6.08× faster |
| expand dims | 1,024 elements | 1,336.8 | 219.8 | 6.08× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,685.2 | 934.2 | 6.09× faster |
| ones like | 3 elements | 1,088.3 | 178.4 | 6.10× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,595.2 | 4,847.0 | 6.11× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,511.3 | 410.9 | 6.11× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,245.7 | 14,763.7 | 6.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,320.9 | 4,786.3 | 6.13× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,667.4 | 14,780.3 | 6.13× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,711.1 | 14,786.1 | 6.13× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,128.7 | 14,681.3 | 6.14× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,311.0 | 14,710.9 | 6.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,147.1 | 512.3 | 6.14× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,502.8 | 2,033.7 | 6.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,554.9 | 5,129.8 | 6.15× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,607.5 | 261.1 | 6.16× faster |
| broadcast shapes | 1,024 elements | 1,248.4 | 202.8 | 6.16× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,107.9 | 14,636.7 | 6.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,128.1 | 507.9 | 6.16× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,064.6 | 497.0 | 6.17× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,417.0 | 14,643.0 | 6.17× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,408.1 | 1,522.3 | 6.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,408.1 | 60,235.5 | 6.18× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,315.3 | 14,604.0 | 6.18× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,809.0 | 939.2 | 6.19× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,521.5 | 60,186.7 | 6.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,256.7 | 60,240.6 | 6.20× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,416.1 | 228.5 | 6.20× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,417.8 | 60,180.9 | 6.20× faster |
| operator.matmul | 3 elements | 788.9 | 127.1 | 6.21× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,458.2 | 60,160.6 | 6.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 375,681.4 | 60,264.1 | 6.23× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,074.9 | 4,977.4 | 6.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,127.5 | 4,658.5 | 6.25× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,921.5 | 1,265.9 | 6.26× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,927.2 | 1,266.8 | 6.26× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,750.3 | 2,036.9 | 6.26× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,216.9 | 4,965.3 | 6.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,822.7 | 9,673.5 | 6.29× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,024.1 | 9,698.5 | 6.29× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,887.0 | 1,253.4 | 6.29× faster |
| linspace: dtype=bool | 512 samples | 6,699.4 | 1,064.2 | 6.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,626.4 | 733.8 | 6.30× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,341.5 | 4,970.1 | 6.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,980.5 | 313.6 | 6.32× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,384.9 | 219.2 | 6.32× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,518.4 | 4,982.8 | 6.33× faster |
| Array method: any | 1,024 elements | 1,465.4 | 230.9 | 6.35× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,656.1 | 4,041.7 | 6.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,264.1 | 4,920.0 | 6.35× faster |
| ones | 3 elements | 821.3 | 128.9 | 6.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,038.7 | 4,872.2 | 6.37× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,225.8 | 4,901.1 | 6.37× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 365,296.3 | 57,235.1 | 6.38× faster |
| Output reuse: amin | 512 × 3, float64 | 19,158.1 | 2,999.3 | 6.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 365,516.7 | 57,217.8 | 6.39× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 364,326.4 | 57,016.4 | 6.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,666.4 | 730.2 | 6.39× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 365,671.5 | 57,213.7 | 6.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,037.5 | 9,692.9 | 6.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 370,354.8 | 57,860.5 | 6.40× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,595.3 | 40,531.8 | 6.40× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 365,291.7 | 56,984.2 | 6.41× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 370,140.1 | 57,732.1 | 6.41× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 365,201.8 | 56,960.0 | 6.41× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,128.1 | 9,681.5 | 6.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,233.5 | 503.1 | 6.43× faster |
| outer | 1,024 elements | 11,731.8 | 1,821.4 | 6.44× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,522.1 | 1,166.6 | 6.45× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,545.6 | 1,170.2 | 6.45× faster |
| isneginf | 3 elements | 1,221.3 | 189.4 | 6.45× faster |
| Output reuse: amax | 512 × 3, float64 | 18,989.9 | 2,941.2 | 6.46× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,665.1 | 412.4 | 6.46× faster |
| outer | 3 elements | 1,909.6 | 295.3 | 6.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 13,196.1 | 2,039.6 | 6.47× faster |
| integer operator.true divide | 3 elements, int64 | 898.3 | 138.6 | 6.48× faster |
| zeros like | 1,024 elements | 1,206.4 | 184.9 | 6.52× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,096.8 | 932.8 | 6.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,420.6 | 52,301.5 | 6.55× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 340,581.0 | 51,997.5 | 6.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,537.5 | 52,281.8 | 6.55× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,665.8 | 52,235.5 | 6.56× faster |
| sum | 1,024 elements | 1,730.0 | 263.6 | 6.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,761.7 | 9,699.3 | 6.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,640.6 | 9,674.7 | 6.58× faster |
| broadcast shapes | 3 elements | 1,239.5 | 188.3 | 6.58× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,290.0 | 52,116.4 | 6.61× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,718.1 | 411.0 | 6.61× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,391.3 | 361.6 | 6.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,178.3 | 9,700.7 | 6.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,830.2 | 427.6 | 6.62× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,337.0 | 9,715.0 | 6.62× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,299.1 | 51,981.6 | 6.62× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,107.5 | 318.1 | 6.63× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,194.2 | 179.8 | 6.64× faster |
| broadcast to | 1,024 elements | 2,274.8 | 342.2 | 6.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,206.6 | 481.0 | 6.67× faster |
| Arguments: split axis | 512 × 3, float64 | 5,860.5 | 877.8 | 6.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,007.5 | 1,346.9 | 6.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,157.0 | 1,360.0 | 6.73× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 342,085.6 | 50,759.3 | 6.74× faster |
| matmul | 3 elements | 796.7 | 118.1 | 6.74× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 23,438.4 | 3,474.6 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,010.0 | 444.9 | 6.77× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,390.3 | 50,527.5 | 6.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,283.4 | 626.0 | 6.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,065.4 | 60,380.3 | 6.86× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 415,629.4 | 60,457.1 | 6.87× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 415,964.8 | 60,371.3 | 6.89× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,880.4 | 60,062.9 | 6.89× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,135.5 | 453.1 | 6.92× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 415,986.4 | 60,061.2 | 6.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,940.5 | 424.5 | 6.93× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 416,322.4 | 60,082.6 | 6.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,843.6 | 410.0 | 6.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,238.6 | 3,920.9 | 6.95× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,949.0 | 1,142.9 | 6.96× faster |
| Arguments: split axis | 8 × 3, float64 | 5,634.8 | 809.0 | 6.97× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,528.4 | 649.0 | 6.98× faster |
| split | 1,024 elements | 6,542.8 | 935.4 | 6.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,256.0 | 465.0 | 7.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,951.5 | 1,276.5 | 7.01× faster |
| determinant | 3 × 3 | 2,467.4 | 351.8 | 7.01× faster |
| expand dims | 3 elements | 1,320.7 | 187.8 | 7.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,904.0 | 1,264.9 | 7.04× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,201.4 | 737.9 | 7.05× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,936.7 | 274.0 | 7.07× faster |
| linalg.det | 3 × 3 | 2,487.5 | 351.8 | 7.07× faster |
| meshgrid | two 3-element vectors | 10,825.1 | 1,530.1 | 7.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,733.1 | 4,623.5 | 7.08× faster |
| Arguments: unique options | 512 elements | 32,257.1 | 4,550.3 | 7.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,591.1 | 9,530.2 | 7.09× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,790.1 | 393.3 | 7.09× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,328.7 | 1,172.2 | 7.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,879.0 | 403.0 | 7.14× faster |
| nanmin | 1,024 elements, finite/NaN | 2,929.3 | 410.0 | 7.14× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,137.1 | 9,522.2 | 7.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,606.9 | 3,019.0 | 7.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,231.0 | 728.9 | 7.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,514.0 | 3,132.5 | 7.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,507.4 | 1,183.5 | 7.19× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,819.2 | 1,644.0 | 7.19× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,821.2 | 1,643.6 | 7.19× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,752.2 | 382.3 | 7.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,095.0 | 429.6 | 7.20× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,287.8 | 455.8 | 7.21× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,869.9 | 1,643.2 | 7.22× faster |
| broadcast to | 3 elements | 2,317.9 | 320.6 | 7.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,881.6 | 2,606.1 | 7.25× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 168,864.1 | 23,301.7 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,910.5 | 401.5 | 7.25× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,044.6 | 419.8 | 7.25× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 168,719.0 | 23,256.6 | 7.25× faster |
| indices | 2 × 2 | 2,333.9 | 321.4 | 7.26× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,632.5 | 362.4 | 7.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,843.0 | 2,593.6 | 7.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,476.9 | 2,950.5 | 7.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,254.0 | 3,056.5 | 7.28× faster |
| nanmax | 1,024 elements, finite/NaN | 2,984.1 | 409.3 | 7.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,986.5 | 409.1 | 7.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,579.0 | 3,092.5 | 7.30× faster |
| cumsum | 3 elements | 1,329.6 | 181.9 | 7.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,771.0 | 1,199.1 | 7.31× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,773.6 | 378.9 | 7.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,910.1 | 3,128.9 | 7.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,392.0 | 3,058.0 | 7.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,424.5 | 740.5 | 7.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,687.8 | 636.9 | 7.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,871.6 | 388.9 | 7.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,280.4 | 3,143.4 | 7.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,026.1 | 3,100.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,709.5 | 902.5 | 7.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,793.5 | 375.1 | 7.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,683.0 | 2,642.5 | 7.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,660.0 | 356.9 | 7.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,188.5 | 427.5 | 7.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,585.0 | 2,625.5 | 7.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,559.4 | 3,018.5 | 7.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,012.0 | 3,067.9 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,128.5 | 416.0 | 7.52× faster |
| array split | 1,024 elements | 6,094.3 | 808.8 | 7.53× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,914.2 | 1,575.9 | 7.56× faster |
| Array method: mean | 3 elements | 1,831.6 | 242.0 | 7.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,933.5 | 387.5 | 7.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,862.0 | 376.5 | 7.60× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,874.6 | 1,561.8 | 7.60× faster |
| unique: return index | 8 elements | 5,290.1 | 695.1 | 7.61× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,720.1 | 1,405.8 | 7.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,574.6 | 468.6 | 7.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,874.9 | 2,997.9 | 7.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,656.5 | 348.0 | 7.63× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,309.4 | 60,403.7 | 7.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,528.0 | 852.0 | 7.66× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,464.6 | 60,182.5 | 7.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,523.1 | 329.0 | 7.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,518.3 | 8,013.2 | 7.68× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,867.6 | 243.2 | 7.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,814.5 | 365.1 | 7.71× faster |
| random.uniform | 3 elements | 1,810.4 | 234.4 | 7.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,879.1 | 372.4 | 7.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,316.0 | 299.4 | 7.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,569.6 | 60,502.4 | 7.74× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,543.6 | 327.5 | 7.77× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,625.5 | 60,213.2 | 7.78× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 470,047.9 | 60,392.2 | 7.78× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,638.4 | 338.1 | 7.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,477.1 | 317.1 | 7.81× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 470,041.9 | 60,146.9 | 7.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,916.6 | 373.0 | 7.82× faster |
| Arguments: interp period | 8 elements | 10,451.5 | 1,334.5 | 7.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,816.1 | 8,018.0 | 7.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,601.5 | 332.0 | 7.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,722.5 | 346.9 | 7.85× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,762.9 | 1,370.8 | 7.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,911.0 | 370.5 | 7.86× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,428.1 | 2,598.0 | 7.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,567.2 | 199.2 | 7.87× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,261.4 | 287.2 | 7.87× faster |
| Array method: all | 3 elements | 1,104.4 | 140.1 | 7.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,696.9 | 342.0 | 7.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,965.4 | 375.6 | 7.90× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,421.0 | 2,577.3 | 7.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 314,341.9 | 39,609.2 | 7.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,206.0 | 403.5 | 7.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,766.1 | 1,354.7 | 7.95× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,353.5 | 546.8 | 7.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,896.5 | 362.5 | 7.99× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,729.6 | 341.4 | 7.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,499.0 | 312.6 | 7.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,999.6 | 375.0 | 8.00× faster |
| diagflat | 32 elements | 4,469.1 | 558.3 | 8.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,837.5 | 353.9 | 8.02× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 186,823.8 | 23,290.3 | 8.02× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,652.9 | 330.6 | 8.02× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,503.5 | 312.0 | 8.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 314,549.8 | 39,195.8 | 8.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 314,546.7 | 39,193.5 | 8.03× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,825.1 | 351.9 | 8.03× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,091.5 | 385.0 | 8.03× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 185,966.7 | 23,125.3 | 8.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,957.6 | 243.3 | 8.05× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,833.1 | 350.5 | 8.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,659.5 | 329.0 | 8.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,784.9 | 344.5 | 8.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,811.5 | 346.9 | 8.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,752.4 | 339.5 | 8.11× faster |
| Output reuse: any | 8 × 3, float64 | 1,949.8 | 240.2 | 8.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,939.5 | 361.9 | 8.12× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,162.2 | 635.1 | 8.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,913.4 | 481.4 | 8.13× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,611.3 | 444.1 | 8.13× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,901.1 | 356.5 | 8.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,133.4 | 383.6 | 8.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,802.5 | 342.5 | 8.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,537.0 | 309.7 | 8.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,804.4 | 341.9 | 8.20× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,478.1 | 1,399.0 | 8.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,648.6 | 322.5 | 8.21× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,898.1 | 1,448.6 | 8.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,783.0 | 460.5 | 8.21× faster |
| linspace: dtype=int64 | 8 samples | 6,011.5 | 731.6 | 8.22× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,655.5 | 444.3 | 8.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,333.6 | 283.6 | 8.23× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,569.4 | 311.5 | 8.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,324.8 | 281.7 | 8.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,087.0 | 373.9 | 8.26× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,809.5 | 340.0 | 8.26× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,845.5 | 344.4 | 8.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,980.6 | 360.5 | 8.27× faster |
| stack | 3 elements | 2,022.9 | 244.7 | 8.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,713.6 | 327.9 | 8.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,883.4 | 348.4 | 8.28× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 326,542.4 | 39,449.6 | 8.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,765.6 | 334.0 | 8.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,036.0 | 366.0 | 8.29× faster |
| 3D vector dot product | pre-existing rows | 546.7 | 65.8 | 8.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,653.9 | 319.1 | 8.32× faster |
| interp.periodic | 3 elements | 10,005.0 | 1,202.6 | 8.32× faster |
| 2D vector dot product | pre-existing rows | 547.3 | 65.8 | 8.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,014.6 | 361.9 | 8.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,779.4 | 333.5 | 8.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 326,438.6 | 39,120.6 | 8.34× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 326,235.9 | 39,079.9 | 8.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,846.6 | 341.0 | 8.35× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,244.9 | 388.7 | 8.35× faster |
| dot | 3 elements | 549.3 | 65.8 | 8.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,008.5 | 360.0 | 8.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,856.5 | 341.4 | 8.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,961.0 | 353.9 | 8.37× faster |
| diagflat | 3 elements | 3,881.6 | 463.5 | 8.37× faster |
| split | 3 elements | 5,781.1 | 689.3 | 8.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,986.9 | 355.5 | 8.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,326.2 | 276.9 | 8.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,809.9 | 334.3 | 8.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,879.0 | 342.5 | 8.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,877.5 | 818.1 | 8.41× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,956.0 | 351.5 | 8.41× faster |
| Output reuse: amax | 8 × 3, float64 | 2,187.3 | 260.1 | 8.41× faster |
| zeros like | 3 elements | 964.5 | 114.6 | 8.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,909.0 | 821.1 | 8.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,229.0 | 383.5 | 8.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,783.5 | 330.5 | 8.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,839.0 | 337.0 | 8.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,847.9 | 693.6 | 8.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,656.1 | 314.9 | 8.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,699.6 | 320.0 | 8.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,789.4 | 330.5 | 8.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,897.1 | 342.6 | 8.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,024.9 | 357.6 | 8.46× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,948.5 | 39,094.7 | 8.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,011.1 | 355.5 | 8.47× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,945.5 | 39,147.1 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,840.1 | 334.9 | 8.48× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,962.0 | 349.0 | 8.49× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,381.8 | 280.6 | 8.49× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,588.6 | 304.9 | 8.49× faster |
| array split | 3 elements | 5,183.9 | 610.4 | 8.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,158.6 | 371.6 | 8.50× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,812.2 | 1,271.0 | 8.51× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,788.5 | 1,267.5 | 8.51× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,770.5 | 325.5 | 8.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,957.9 | 347.5 | 8.51× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,231.9 | 379.5 | 8.52× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,772.4 | 325.5 | 8.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,858.5 | 335.5 | 8.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,236.9 | 379.5 | 8.53× faster |
| Output reuse: prod | 8 × 3, float64 | 1,937.9 | 227.2 | 8.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,961.0 | 347.0 | 8.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,864.5 | 335.5 | 8.54× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,744.0 | 320.5 | 8.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,052.5 | 356.5 | 8.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,148.0 | 367.5 | 8.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,338.1 | 272.9 | 8.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,934.9 | 341.6 | 8.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,826.4 | 328.5 | 8.60× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,792.3 | 1,254.2 | 8.61× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,610.1 | 186.9 | 8.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,055.0 | 354.5 | 8.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,848.6 | 330.2 | 8.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,011.1 | 348.5 | 8.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,126.1 | 361.5 | 8.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,886.5 | 333.5 | 8.65× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,574.3 | 181.6 | 8.67× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,744.6 | 662.3 | 8.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,924.1 | 337.0 | 8.68× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,956.0 | 340.5 | 8.68× faster |
| Output reuse: sum | 8 × 3, float64 | 2,057.0 | 236.9 | 8.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,030.5 | 348.5 | 8.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,380.6 | 387.5 | 8.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,822.5 | 322.9 | 8.74× faster |
| Output reuse: amin | 8 × 3, float64 | 2,251.9 | 257.5 | 8.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,770.9 | 316.5 | 8.75× faster |
| mean | 1,024 elements | 2,659.0 | 303.7 | 8.76× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,813.5 | 321.1 | 8.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,318.1 | 492.0 | 8.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,837.0 | 322.9 | 8.79× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,583.0 | 5,983.7 | 8.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,571.0 | 292.4 | 8.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,973.9 | 338.1 | 8.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,292.0 | 373.9 | 8.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,023.5 | 343.0 | 8.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,479.5 | 507.1 | 8.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,889.0 | 326.5 | 8.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,035.4 | 343.0 | 8.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,908.2 | 328.5 | 8.85× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,656.4 | 5,947.7 | 8.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,105.4 | 350.5 | 8.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,790.5 | 314.9 | 8.86× faster |
| cumprod | 3 elements | 1,259.0 | 141.6 | 8.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,016.0 | 339.0 | 8.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,946.0 | 331.0 | 8.90× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,953.1 | 331.7 | 8.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,785.4 | 312.0 | 8.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,831.0 | 316.9 | 8.93× faster |
| squared length | 3 elements | 607.7 | 68.0 | 8.94× faster |
| 3D vector squared length | pre-existing rows | 609.1 | 68.1 | 8.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,612.4 | 627.1 | 8.95× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,789.5 | 311.5 | 8.95× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,860.4 | 319.4 | 8.95× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,853.5 | 318.5 | 8.96× faster |
| 2D vector squared length | pre-existing rows | 609.9 | 68.0 | 8.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,145.0 | 350.4 | 8.98× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,856.9 | 318.0 | 8.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,538.9 | 505.0 | 8.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,962.5 | 329.6 | 8.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,835.5 | 315.0 | 9.00× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,862.2 | 317.5 | 9.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,877.9 | 318.5 | 9.04× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,710.0 | 410.1 | 9.05× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,899.0 | 320.0 | 9.06× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,735.6 | 6,808.2 | 9.07× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,009.4 | 6,833.9 | 9.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,083.0 | 338.5 | 9.11× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,339.9 | 6,728.5 | 9.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,892.0 | 317.0 | 9.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,957.5 | 323.9 | 9.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,511.0 | 602.9 | 9.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,817.9 | 308.0 | 9.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,969.5 | 324.6 | 9.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,120.0 | 340.4 | 9.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,122.6 | 340.5 | 9.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,901.1 | 316.0 | 9.18× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,981.5 | 324.6 | 9.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,128.1 | 340.5 | 9.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,406.3 | 370.3 | 9.20× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,045.5 | 8,905.1 | 9.21× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,942.8 | 6,719.9 | 9.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,653.2 | 1,262.4 | 9.23× faster |
| tile | 3 elements | 2,332.5 | 252.5 | 9.24× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,142.6 | 17,185.7 | 9.26× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,041.0 | 328.1 | 9.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,976.5 | 320.5 | 9.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,922.3 | 16,674.7 | 9.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 154,368.3 | 16,612.3 | 9.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,190.5 | 343.0 | 9.30× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,607.1 | 78,631.0 | 9.30× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,941.9 | 315.5 | 9.32× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,629.3 | 282.0 | 9.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 733,386.2 | 78,629.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,079.5 | 329.9 | 9.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,599.9 | 78,347.6 | 9.34× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,960.6 | 78,419.6 | 9.35× faster |
| prod | 3 elements | 1,379.3 | 147.2 | 9.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,032.9 | 323.5 | 9.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,201.0 | 341.4 | 9.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,611.4 | 384.5 | 9.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,145.7 | 334.5 | 9.41× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,452.3 | 684.1 | 9.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,780.0 | 400.5 | 9.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,641.9 | 279.8 | 9.44× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,571.0 | 166.2 | 9.45× faster |
| nanmax | 3 elements, finite/NaN | 2,594.7 | 274.2 | 9.46× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,852.5 | 6,112.7 | 9.46× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 12,010.5 | 1,263.6 | 9.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,344.2 | 456.3 | 9.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,087.0 | 323.5 | 9.54× faster |
| nanmin | 3 elements, finite/NaN | 2,591.8 | 271.5 | 9.54× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,564.7 | 268.0 | 9.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,118.0 | 325.5 | 9.58× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,653.8 | 6,017.3 | 9.58× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,093,780.4 | 527,786.2 | 9.65× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,978.0 | 204.7 | 9.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,486.1 | 463.6 | 9.68× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,128.0 | 6,099.6 | 9.69× faster |
| nansum | 1,024 elements, finite/NaN | 7,631.9 | 786.4 | 9.70× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,675.3 | 275.0 | 9.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,970.1 | 407.9 | 9.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,324.5 | 648.9 | 9.75× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,143.1 | 4,114.7 | 9.76× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,845.6 | 189.1 | 9.76× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,252.0 | 640.6 | 9.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,974.3 | 6,445.8 | 9.77× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,899.0 | 194.1 | 9.78× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,749.6 | 6,005.0 | 9.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,192.9 | 630.0 | 9.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,322.2 | 437.9 | 9.87× faster |
| linspace: dtype=bool | 8 samples | 5,542.4 | 561.2 | 9.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,770.3 | 380.4 | 9.91× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,716.4 | 273.8 | 9.92× faster |
| linspace: endpoint=False | 512 samples | 4,937.6 | 497.3 | 9.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,090.2 | 311.2 | 9.93× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,878.3 | 590.4 | 9.96× faster |
| argwhere | 3 elements | 2,006.4 | 201.1 | 9.98× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,446.0 | 343.0 | 10.05× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 89,620.4 | 8,910.2 | 10.06× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,447.2 | 6,405.4 | 10.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,650.6 | 261.7 | 10.13× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 174,697.6 | 17,156.1 | 10.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,048.5 | 397.4 | 10.19× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,861,282.6 | 1,066,098.4 | 10.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,101.4 | 1,776.5 | 10.19× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,518,997.2 | 538,516.0 | 10.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,852.6 | 375.6 | 10.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,495.5 | 340.6 | 10.26× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,343.3 | 228.2 | 10.27× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,961.9 | 190.2 | 10.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,704.0 | 2,200.8 | 10.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,579.0 | 1,797.0 | 10.34× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,867.2 | 760.3 | 10.35× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 734,590.8 | 70,842.0 | 10.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,898.1 | 856.5 | 10.39× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 735,121.0 | 70,754.8 | 10.39× faster |
| in-place mod | 1,024 elements | 9,117.2 | 870.0 | 10.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,556.6 | 1,765.9 | 10.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,526.0 | 430.0 | 10.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,092.0 | 387.1 | 10.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,062.0 | 1,791.6 | 10.64× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,570.5 | 6,431.1 | 10.66× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 649,255.4 | 60,628.7 | 10.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,233.0 | 488.0 | 10.72× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,836.2 | 2,036.1 | 10.72× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,848.0 | 60,539.5 | 10.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,732.0 | 1,832.6 | 10.77× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,487,220.4 | 1,066,480.0 | 10.77× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 8,024.5 | 744.7 | 10.78× faster |
| linspace: retstep=True | 512 samples | 5,538.4 | 513.9 | 10.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,741.6 | 531.4 | 10.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 654,857.2 | 60,603.5 | 10.81× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 652,521.4 | 60,376.3 | 10.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,740.8 | 60,668.0 | 10.81× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,036.0 | 558.2 | 10.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,495.0 | 507.9 | 10.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,003.2 | 2,032.8 | 10.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,366.0 | 402.6 | 10.85× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,076.8 | 60,330.1 | 10.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,309.0 | 396.5 | 10.87× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,400.6 | 6,383.2 | 10.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,039.5 | 462.5 | 10.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,673.6 | 1,804.9 | 10.90× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,358.5 | 307.1 | 10.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,296.9 | 1,672.9 | 10.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,126.3 | 466.0 | 11.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,698.7 | 790.2 | 11.01× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,643.5 | 783.8 | 11.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,320.0 | 300.6 | 11.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,133.1 | 1,728.0 | 11.07× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,065.1 | 457.0 | 11.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,574.1 | 412.1 | 11.10× faster |
| linspace | 1,024 elements | 5,715.3 | 513.6 | 11.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,834.5 | 343.9 | 11.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,948.9 | 443.7 | 11.15× faster |
| roll | 1,024 elements | 6,436.4 | 571.7 | 11.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,943.1 | 438.9 | 11.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,410.2 | 302.4 | 11.28× faster |
| linspace: endpoint=False | 8 samples | 4,202.9 | 370.5 | 11.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,582.0 | 314.4 | 11.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,881.1 | 340.5 | 11.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,503.4 | 392.9 | 11.46× faster |
| amax | 3 elements | 1,384.3 | 120.7 | 11.47× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 28,966.9 | 2,466.5 | 11.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,838.0 | 411.5 | 11.76× faster |
| amin | 3 elements | 1,413.3 | 119.9 | 11.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,489.1 | 378.6 | 11.86× faster |
| Arguments: size axis | 512 × 3, float64 | 1,891.0 | 159.4 | 11.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,607.0 | 303.8 | 11.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 29,490.0 | 2,476.6 | 11.91× faster |
| sum | 16,384 values, packed bool | 9,705.9 | 808.7 | 12.00× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,995.5 | 165.9 | 12.03× faster |
| linspace: retstep=True | 8 samples | 4,705.3 | 389.9 | 12.07× faster |
| linspace: dtype=float64 | 512 samples | 5,990.2 | 493.2 | 12.15× faster |
| Arguments: size axis | 8 × 3, float64 | 1,831.9 | 150.8 | 12.15× faster |
| sum | 3 elements | 1,441.0 | 117.7 | 12.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,296.0 | 431.4 | 12.28× faster |
| any | 3 elements | 1,829.7 | 148.0 | 12.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,372.9 | 349.5 | 12.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,170.5 | 407.1 | 12.70× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 84,044.3 | 6,465.0 | 13.00× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 83,925.4 | 6,455.0 | 13.00× faster |
| linalg.norm | 3 elements | 1,064.6 | 81.9 | 13.01× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,052.1 | 387.9 | 13.02× faster |
| 3D vector distance | pre-existing rows | 1,586.3 | 121.3 | 13.08× faster |
| roll | 3 elements | 5,680.1 | 432.9 | 13.12× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,885.8 | 372.0 | 13.13× faster |
| 2D vector distance | pre-existing rows | 1,589.2 | 120.5 | 13.19× faster |
| 2D vector squared distance | pre-existing rows | 1,036.5 | 78.6 | 13.19× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,142.6 | 2,130.7 | 13.21× faster |
| squared distance | 3 elements | 1,059.2 | 80.0 | 13.25× faster |
| 3D vector length (norm) | pre-existing rows | 1,093.3 | 82.0 | 13.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,247.5 | 393.0 | 13.35× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,290.0 | 919.2 | 13.37× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,361.6 | 324.8 | 13.43× faster |
| 2D vector length (norm) | pre-existing rows | 1,084.7 | 80.4 | 13.49× faster |
| distance | 3 elements | 1,633.0 | 120.8 | 13.51× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 31,908.4 | 2,358.2 | 13.53× faster |
| 3D vector squared distance | pre-existing rows | 1,067.6 | 78.8 | 13.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,138.4 | 377.8 | 13.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,269.1 | 385.1 | 13.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.5 | 416.4 | 13.69× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,758.8 | 19,996.6 | 13.69× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,802.7 | 929.4 | 13.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,147.1 | 444.1 | 13.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,513.9 | 396.4 | 13.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,673.6 | 910.3 | 13.92× faster |
| linspace: dtype=float64 | 8 samples | 5,244.7 | 373.6 | 14.04× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,102.2 | 924.9 | 14.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,205.6 | 366.5 | 14.20× faster |
| isclose | 16 × 16, strided int64, broadcast column | 21,282.0 | 1,488.9 | 14.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,074.1 | 353.1 | 14.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,121.5 | 355.9 | 14.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,986.9 | 413.0 | 14.49× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,948.3 | 410.3 | 14.50× faster |
| mean | 3 elements | 2,307.0 | 158.4 | 14.56× faster |
| Arguments: unique equal nan | 8 elements | 9,364.9 | 641.9 | 14.59× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 874,623.0 | 59,669.0 | 14.66× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,965.5 | 404.9 | 14.73× faster |
| unique: axis=0, return counts | 512 × 2 | 200,440.9 | 13,568.1 | 14.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,854.4 | 395.6 | 14.80× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 177,373.4 | 11,944.2 | 14.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,482.5 | 435.9 | 14.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,095.5 | 342.5 | 14.88× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,184.9 | 883.9 | 14.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,628.1 | 376.6 | 14.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,911.0 | 395.0 | 14.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,294.0 | 420.5 | 14.97× faster |
| normalize | 3 elements | 1,780.8 | 118.2 | 15.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,598.5 | 900.0 | 15.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,638.0 | 373.0 | 15.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,785.0 | 382.4 | 15.13× faster |
| any | 1,024 elements | 2,225.6 | 147.0 | 15.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,345.1 | 352.5 | 15.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,093.5 | 401.4 | 15.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,415.6 | 1,141.1 | 15.26× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,523.3 | 361.6 | 15.27× faster |
| unique: axis=0, return index | 512 × 2 | 208,331.7 | 13,477.1 | 15.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,999.4 | 323.3 | 15.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,942.1 | 378.6 | 15.70× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 922,264.2 | 58,755.2 | 15.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,013.4 | 381.0 | 15.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,715.1 | 361.1 | 15.83× faster |
| random.randint | 3 elements | 4,381.9 | 276.9 | 15.83× faster |
| linspace | 3 elements | 4,382.6 | 276.9 | 15.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,336.9 | 336.9 | 15.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,606.4 | 416.5 | 15.86× faster |
| 3D vector normalization | pre-existing rows | 1,873.0 | 118.0 | 15.87× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,713.5 | 359.5 | 15.89× faster |
| Output reuse: var | 8 × 3, float64 | 10,095.3 | 632.5 | 15.96× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,285.5 | 1,394.3 | 15.98× faster |
| Output reuse: mean | 8 × 3, float64 | 3,987.6 | 247.2 | 16.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,825.1 | 358.4 | 16.25× faster |
| isclose | 16 × 16, strided float64, broadcast column | 20,460.7 | 1,258.6 | 16.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,917.5 | 424.5 | 16.30× faster |
| 2D vector normalization | pre-existing rows | 1,919.3 | 116.9 | 16.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,087.0 | 370.5 | 16.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,053.0 | 366.5 | 16.52× faster |
| Output reuse: std | 8 × 3, float64 | 10,423.4 | 629.1 | 16.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,278.5 | 318.5 | 16.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,111.9 | 368.0 | 16.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 232,919.8 | 13,959.3 | 16.69× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,019.0 | 893.6 | 16.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,833.0 | 404.9 | 16.88× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,960.1 | 293.6 | 16.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,879.6 | 347.0 | 16.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,881.1 | 344.1 | 17.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,845.4 | 340.9 | 17.15× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,958.8 | 172.0 | 17.20× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,597.8 | 2,005.4 | 17.25× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 955,320.6 | 55,335.0 | 17.26× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,047.6 | 868.1 | 17.33× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 968,633.4 | 55,045.8 | 17.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,930.9 | 673.1 | 17.73× faster |
| var | 1,024 elements | 10,593.8 | 594.8 | 17.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,343.0 | 410.4 | 17.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,527.5 | 416.5 | 18.07× faster |
| random.seed | seed value | 1,460.1 | 80.5 | 18.15× faster |
| all | 3 elements | 2,038.7 | 110.9 | 18.39× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,832.6 | 316.3 | 18.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,421.6 | 669.0 | 18.57× faster |
| std | 1,024 elements | 11,276.5 | 594.5 | 18.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,748.1 | 723.5 | 19.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,676.1 | 607.8 | 19.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,466.9 | 541.8 | 19.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,030.6 | 671.6 | 19.40× faster |
| Arguments: var correction | 8 × 3, float64 | 10,266.4 | 525.0 | 19.55× faster |
| sum | 128 values, packed bool | 2,169.5 | 110.6 | 19.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 727.1 | 19.67× faster |
| unique: return counts | 8 elements | 9,843.5 | 500.4 | 19.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,940.5 | 656.6 | 19.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,794.0 | 597.6 | 19.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,150.4 | 608.0 | 19.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,504.5 | 668.6 | 20.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,122.8 | 252.7 | 20.27× faster |
| Arguments: unique options | 8 elements | 19,323.2 | 949.9 | 20.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,040.8 | 540.4 | 20.43× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,244.0 | 501.2 | 20.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,721.5 | 666.5 | 20.59× faster |
| Array protocol: contains | 3 int64 elements | 1,475.8 | 71.3 | 20.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,270.1 | 590.0 | 20.80× faster |
| Arguments: std correction | 8 × 3, float64 | 10,958.1 | 524.3 | 20.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,725.0 | 557.4 | 21.04× faster |
| coplanar: integer points | 576 elements | 34,235.5 | 1,620.8 | 21.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,506.0 | 544.0 | 21.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,499.1 | 680.4 | 21.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,678.4 | 545.1 | 21.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,532.5 | 631.4 | 21.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,450.2 | 950.2 | 21.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,904.4 | 594.0 | 21.73× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,984.0 | 501.0 | 21.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,423.5 | 565.3 | 21.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,147.0 | 597.0 | 22.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,504.5 | 519.1 | 22.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,774.0 | 618.4 | 22.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,698.0 | 519.6 | 22.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,827.6 | 566.5 | 22.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,659.0 | 558.0 | 22.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,261.6 | 627.9 | 22.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,943.6 | 523.9 | 22.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,762.0 | 559.5 | 22.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,319.5 | 539.6 | 22.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,237.6 | 534.8 | 22.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,307.4 | 581.5 | 22.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,714.5 | 599.0 | 22.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,699.1 | 597.0 | 22.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,624.1 | 544.5 | 23.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,239.0 | 611.5 | 23.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,497.0 | 535.5 | 23.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,286.9 | 561.5 | 23.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,192.2 | 599.0 | 23.69× faster |
| nansum | 3 elements, finite/NaN | 3,813.3 | 158.8 | 24.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,635.0 | 525.4 | 24.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,120.5 | 585.1 | 24.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,549.9 | 561.0 | 24.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,519.5 | 557.6 | 24.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,112.0 | 539.5 | 24.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,337.5 | 548.4 | 24.32× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,651.6 | 1,013.6 | 24.32× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,956.0 | 655.2 | 24.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,690.0 | 561.6 | 24.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,278.9 | 584.1 | 24.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,327.6 | 575.0 | 24.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,573.6 | 538.9 | 25.19× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 17,619.3 | 624.3 | 28.22× faster |
| allclose | 3 elements | 15,526.4 | 543.8 | 28.55× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 15,838.7 | 501.9 | 31.56× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 15,799.4 | 492.9 | 32.05× faster |
| isclose | 3 elements | 13,564.0 | 422.1 | 32.13× faster |
| Arguments: allclose atol | 8 × 3, float64 | 16,047.6 | 492.1 | 32.61× faster |
| unique | 3 elements | 7,913.0 | 224.6 | 35.23× faster |
| var | 3 elements | 8,908.1 | 234.0 | 38.07× faster |
| Arguments: isclose atol | 8 × 3, float64 | 14,165.0 | 366.3 | 38.67× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 14,269.1 | 366.5 | 38.93× faster |
| std | 3 elements | 9,493.0 | 234.6 | 40.46× faster |
| unique: axis=0, return index | 8 × 2 | 35,153.2 | 761.6 | 46.15× faster |
| unique: axis=0, return counts | 8 × 2 | 41,845.5 | 852.8 | 49.07× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,030.6 | 893.1 | 50.42× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 118,811.4 | 2,318.2 | 51.25× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,877.0 | 972.8 | 56.41× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 29,928.5 | 254.8 | 117.46× faster |
| cross | 3 elements | 15,585.5 | 114.0 | 136.70× faster |
| 3D vector cross product | pre-existing rows | 15,841.7 | 114.9 | 137.87× faster |
| Array protocol: repr | 3 int64 elements | 20,190.8 | 109.0 | 185.15× faster |
| coplanar | 4 points | 20,935.9 | 100.4 | 208.63× faster |
| coplanar | 1,024 points | 1,182,102.3 | 1,753.5 | 674.12× faster |
| get vector math | Python setting | — | 61.2 | — |
| set vector math | Python setting | — | 52.3 | — |
| vector math | Python setting | — | 1,134.1 | — |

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

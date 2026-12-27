# nvarray common-path full benchmark (x86_64, linux)

**Run started** 2026-12-26 16:41 MST on **george2**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4240/5042**
Output reuse at or above 2.0× NumPy: **594/1372**
Median nvarray vs NumPy: **2.06× faster** · Average nvarray vs NumPy: **3.40× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,387.2 | 157,955.0 | 7.39× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,800.0 | 158,517.0 | 7.27× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,997.0 | 144,967.6 | 7.25× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,005.8 | 144,341.8 | 7.22× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,864.6 | 157,697.4 | 7.21× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,943.2 | 158,162.4 | 7.21× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,208.4 | 144,633.2 | 7.16× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,139.4 | 157,525.6 | 7.12× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,451.2 | 144,743.0 | 7.08× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,903.2 | 145,579.4 | 6.96× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,585.8 | 156,988.8 | 6.95× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,884.4 | 143,758.8 | 6.88× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,915.6 | 159,648.2 | 6.68× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,628.8 | 144,103.2 | 6.66× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,655.6 | 144,015.8 | 6.65× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,956.6 | 158,855.8 | 6.63× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,138.4 | 158,665.8 | 6.57× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,245.8 | 159,080.4 | 6.56× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,648.2 | 147,624.8 | 6.24× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,873.4 | 160,621.0 | 6.21× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,669.8 | 146,367.4 | 6.18× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,726.2 | 146,072.8 | 6.16× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,731.2 | 176,213.6 | 6.13× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 26,030.0 | 159,569.4 | 6.13× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,663.6 | 175,616.4 | 6.13× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,672.4 | 144,969.4 | 6.12× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,016.6 | 146,666.0 | 6.11× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,984.8 | 145,907.4 | 6.08× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,065.4 | 145,721.6 | 6.06× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,340.4 | 182,873.2 | 6.03× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,499.0 | 183,692.0 | 6.02× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,173.8 | 145,328.0 | 6.01× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,563.0 | 159,396.2 | 6.00× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,134.0 | 158,563.0 | 5.84× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,358.4 | 159,679.4 | 5.84× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,912.2 | 146,704.2 | 5.66× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 26,104.0 | 147,733.8 | 5.66× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,888.0 | 146,130.8 | 5.64× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,881.2 | 145,705.8 | 5.63× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 29,046.4 | 159,421.8 | 5.49× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,267.0 | 146,700.2 | 5.38× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,453.0 | 147,608.6 | 5.38× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,036.2 | 160,333.2 | 5.34× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,819.6 | 147,972.6 | 5.32× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,315.4 | 160,719.2 | 5.30× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,606.2 | 146,322.4 | 5.30× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,031.4 | 162,638.2 | 5.24× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,763.0 | 160,540.6 | 5.22× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 31,354.6 | 150,368.2 | 4.80× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 31,005.6 | 148,600.6 | 4.79× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 31,077.8 | 148,909.6 | 4.79× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,236.8 | 148,707.2 | 4.61× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 33,203.2 | 149,427.8 | 4.50× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 33,123.6 | 148,542.2 | 4.48× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,590.2 | 148,157.8 | 4.41× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,985.8 | 149,124.4 | 4.39× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 7,000.8 | 24,963.2 | 3.57× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,114.1 | 38,437.9 | 3.46× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,762.3 | 36,425.9 | 3.38× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 47,123.8 | 156,424.0 | 3.32× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 46,945.0 | 155,626.8 | 3.32× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 47,820.6 | 156,748.2 | 3.28× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 47,731.0 | 155,880.4 | 3.27× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,413.6 | 159,939.4 | 3.24× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 10,743.9 | 34,750.7 | 3.23× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 49,963.6 | 161,491.4 | 3.23× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,821.9 | 37,820.8 | 3.20× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,998.8 | 160,242.0 | 3.14× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 51,421.2 | 160,863.2 | 3.13× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 60,093.8 | 182,813.8 | 3.04× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,686.5 | 29,259.8 | 3.02× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 60,160.8 | 181,405.6 | 3.02× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 11,591.6 | 34,809.3 | 3.00× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 61,338.8 | 183,479.0 | 2.99× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 61,557.8 | 180,683.4 | 2.94× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,083.4 | 25,068.8 | 2.76× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 9,729.7 | 26,219.7 | 2.69× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,999.8 | 23,898.9 | 2.66× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 64,872.8 | 168,428.4 | 2.60× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 63,568.4 | 164,353.4 | 2.59× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 63,391.0 | 162,238.4 | 2.56× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,239.8 | 23,598.7 | 2.55× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,307.7 | 23,492.5 | 2.52× slower |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 705.5 | 1,775.5 | 2.52× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 65,507.0 | 163,020.4 | 2.49× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,238.3 | 22,891.1 | 2.48× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 9,319.8 | 23,026.0 | 2.47× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,249.2 | 22,755.6 | 2.46× slower |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 720.7 | 1,757.0 | 2.44× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,560.0 | 52,034.4 | 2.41× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 7,076.3 | 17,043.8 | 2.41× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,096.0 | 21,871.5 | 2.40× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,210.4 | 21,895.0 | 2.38× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,242.0 | 21,929.2 | 2.37× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,020.4 | 52,065.0 | 2.36× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,999.3 | 21,079.6 | 2.34× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 9,041.8 | 21,161.5 | 2.34× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 6,067.7 | 14,117.5 | 2.33× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,214.1 | 21,334.3 | 2.32× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 20,231.7 | 46,843.3 | 2.32× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 9,046.5 | 20,934.3 | 2.31× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,255.5 | 21,184.3 | 2.29× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,704.0 | 51,963.4 | 2.29× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,861.0 | 45,447.3 | 2.29× slower |
| Column-major output: not equal **NumPy wins** | 99 × 331, float64, transposed | 9,362.2 | 20,984.0 | 2.24× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,151.7 | 11,532.7 | 2.24× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,013.0 | 53,613.2 | 2.23× slower |
| ceil **NumPy wins** | 1,024 elements | 621.4 | 1,378.0 | 2.22× slower |
| Column-major output: equal **NumPy wins** | 99 × 331, float64, transposed | 9,428.1 | 20,874.3 | 2.21× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,302.7 | 20,570.6 | 2.21× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,052.8 | 52,923.8 | 2.20× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,130.5 | 11,285.2 | 2.20× slower |
| Column-major output: greater **NumPy wins** | 99 × 331, float64, transposed | 9,111.0 | 20,016.9 | 2.20× slower |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 608.9 | 1,332.6 | 2.19× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 721.9 | 1,551.7 | 2.15× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,604.7 | 48,286.6 | 2.14× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,077.4 | 6,562.6 | 2.13× slower |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,045.9 | 68,249.2 | 2.13× slower |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,103.2 | 68,285.9 | 2.13× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 9,056.7 | 18,962.8 | 2.09× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,757.0 | 45,485.4 | 2.09× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 87,340.0 | 182,448.0 | 2.09× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,722.2 | 45,291.8 | 2.09× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,776.4 | 41,109.0 | 2.08× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,693.4 | 52,983.4 | 2.06× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 9,234.9 | 18,980.5 | 2.06× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,266.0 | 53,891.0 | 2.05× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 39,803.9 | 81,341.5 | 2.04× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,023.0 | 44,929.8 | 2.04× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,133.0 | 41,049.2 | 2.04× slower |
| Contour: minimum identical **NumPy wins** | 10,000 elements | 2,585.7 | 5,207.4 | 2.01× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,112.8 | 6,266.6 | 2.01× slower |
| Column-major output: less **NumPy wins** | 99 × 331, float64, transposed | 9,373.8 | 18,722.5 | 2.00× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,463.3 | 22,743.0 | 1.98× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,935.8 | 11,763.0 | 1.98× slower |
| Column-major output: less equal **NumPy wins** | 99 × 331, float64, transposed | 9,204.5 | 18,148.1 | 1.97× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,288.6 | 53,731.2 | 1.97× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,204.8 | 47,554.8 | 1.96× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 9,061.8 | 17,769.9 | 1.96× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,000.0 | 41,128.4 | 1.96× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,714.0 | 22,924.7 | 1.96× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,381.0 | 47,172.2 | 1.93× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 9,176.6 | 17,733.8 | 1.93× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 660,134.9 | 1,262,565.9 | 1.91× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,272.5 | 19,642.9 | 1.91× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 1,278.3 | 2,436.4 | 1.91× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,286.1 | 19,558.7 | 1.90× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,579.0 | 48,474.2 | 1.90× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,662.4 | 41,049.4 | 1.89× slower |
| Column-major output: greater equal **NumPy wins** | 99 × 331, float64, transposed | 9,321.9 | 17,645.1 | 1.89× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 4,693.2 | 8,872.8 | 1.89× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,116.1 | 19,095.6 | 1.89× slower |
| Contour: minimum identical **NumPy wins** | 16,384 elements | 4,828.1 | 9,079.0 | 1.88× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,203.0 | 19,096.5 | 1.87× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,076.6 | 3,866.4 | 1.86× slower |
| floor **NumPy wins** | 1,024 elements | 634.2 | 1,175.5 | 1.85× slower |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 14,760.9 | 27,343.6 | 1.85× slower |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 149,348.7 | 274,351.3 | 1.84× slower |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 149,748.6 | 274,944.0 | 1.84× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,943.2 | 54,732.0 | 1.83× slower |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,283.3 | 276,017.6 | 1.82× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,219.4 | 56,868.8 | 1.82× slower |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,536.3 | 275,462.0 | 1.82× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 833,442.6 | 1,491,742.7 | 1.79× slower |
| divmod **NumPy wins** | 1,024 elements | 9,991.7 | 17,802.6 | 1.78× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,095.4 | 17,917.9 | 1.77× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 378.5 | 671.1 | 1.77× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 384.6 | 679.9 | 1.77× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 103,556.0 | 182,296.2 | 1.76× slower |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 156,338.6 | 275,030.3 | 1.76× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,858.6 | 41,943.2 | 1.76× slower |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 156,351.7 | 274,808.6 | 1.76× slower |
| interp **NumPy wins** | 1,024 elements | 7,360.0 | 12,864.8 | 1.75× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,395.0 | 19,890.4 | 1.75× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,488.2 | 20,009.2 | 1.74× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,948.2 | 41,668.2 | 1.74× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,119.2 | 41,936.8 | 1.74× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,180.5 | 17,686.7 | 1.74× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 14,255.2 | 24,762.0 | 1.74× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 14,222.8 | 24,614.3 | 1.73× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 848,130.2 | 1,467,472.5 | 1.73× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,323.4 | 42,058.6 | 1.73× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,507.0 | 47,373.0 | 1.72× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,740.6 | 33,994.6 | 1.72× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 37,401.4 | 64,228.0 | 1.72× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,473.6 | 47,160.4 | 1.72× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,152.4 | 17,424.3 | 1.72× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 3,209.9 | 5,507.6 | 1.72× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,864.6 | 33,716.6 | 1.70× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,194.5 | 17,294.0 | 1.70× slower |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 686.2 | 1,162.4 | 1.69× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,938.6 | 47,325.4 | 1.69× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,053.2 | 3,457.0 | 1.68× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,139.2 | 52,158.0 | 1.67× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 14,238.8 | 23,807.2 | 1.67× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,445.4 | 209,492.2 | 1.67× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 126,019.6 | 209,416.4 | 1.66× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 14,223.2 | 23,563.0 | 1.66× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,814.9 | 22,720.5 | 1.64× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 125,830.0 | 206,872.0 | 1.64× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.9 | 88.6 | 1.64× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.8 | 88.3 | 1.64× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 126,337.6 | 207,265.4 | 1.64× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 489,020.7 | 797,552.3 | 1.63× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,267.6 | 49,321.8 | 1.63× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 71,554.1 | 115,516.1 | 1.61× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,999.0 | 22,589.2 | 1.61× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 29,097.8 | 46,909.2 | 1.61× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 73,630.7 | 117,984.4 | 1.60× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 622.9 | 997.1 | 1.60× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 350,162.0 | 560,402.2 | 1.60× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,009.0 | 41,528.4 | 1.60× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 35,937 × 17, float64/float64 | 669,449.2 | 1,068,302.3 | 1.60× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 31,353.2 | 49,982.8 | 1.59× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 26,358.4 | 41,789.6 | 1.59× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,068.4 | 33,337.0 | 1.58× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 352,410.5 | 555,907.3 | 1.58× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 625.5 | 984.8 | 1.57× slower |
| trunc **NumPy wins** | 1,024 elements | 690.0 | 1,080.0 | 1.57× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,302.6 | 42,711.2 | 1.56× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,271.2 | 50,430.8 | 1.56× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,823.7 | 21,512.3 | 1.56× slower |
| isinf **NumPy wins** | 1,024 elements | 608.9 | 944.0 | 1.55× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,770.8 | 36,802.4 | 1.55× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,655.8 | 36,486.8 | 1.54× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,769.8 | 42,821.0 | 1.54× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,699.6 | 33,287.6 | 1.53× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 9 by 9, float64/float64 | 344,458.4 | 528,026.2 | 1.53× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,139.6 | 3,257.5 | 1.52× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 35,937 × 9, float64/float64 | 342,818.5 | 521,400.3 | 1.52× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 676.0 | 1,026.2 | 1.52× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 14,059.9 | 21,312.5 | 1.52× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 512 × 9 | 2,134.8 | 3,232.5 | 1.51× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,354.7 | 54,721.3 | 1.51× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 624.9 | 940.4 | 1.50× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 661.9 | 994.1 | 1.50× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,001.6 | 30,035.6 | 1.50× slower |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 719.0 | 1,078.8 | 1.50× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,535.3 | 54,745.7 | 1.50× slower |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 149,232.3 | 222,949.3 | 1.49× slower |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 149,145.3 | 222,071.0 | 1.49× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,049.2 | 35,487.2 | 1.48× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 152,188.6 | 224,374.6 | 1.47× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 512 × 8 | 2,065.6 | 3,044.8 | 1.47× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,138.0 | 35,506.6 | 1.47× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,624.2 | 17,057.3 | 1.47× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 635.3 | 930.4 | 1.46× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 40,233.2 | 58,597.0 | 1.46× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,121.6 | 16,197.3 | 1.46× slower |
| right shift **NumPy wins** | 1,024 elements | 787.9 | 1,145.1 | 1.45× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 685.8 | 995.9 | 1.45× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 152,626.8 | 221,599.0 | 1.45× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 9,836.7 | 14,246.6 | 1.45× slower |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 629.6 | 911.8 | 1.45× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 683.9 | 990.2 | 1.45× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,733.0 | 8,287.1 | 1.45× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 512 × 64 | 9,752.3 | 14,096.3 | 1.45× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 834,231.4 | 1,205,536.9 | 1.45× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 70,889.7 | 102,406.7 | 1.44× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,026.6 | 28,899.3 | 1.44× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 70,186.6 | 101,200.7 | 1.44× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,333.1 | 1,922.0 | 1.44× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 361,432.4 | 521,078.0 | 1.44× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 31,639.4 | 45,580.6 | 1.44× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 120,902.0 | 174,072.6 | 1.44× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 841,881.7 | 1,210,544.9 | 1.44× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,492.0 | 46,687.6 | 1.44× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 619.6 | 889.1 | 1.43× slower |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 743.0 | 1,065.1 | 1.43× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 708.7 | 1,013.8 | 1.43× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 669.8 | 957.9 | 1.43× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 154,862.2 | 221,485.2 | 1.43× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 669.3 | 955.8 | 1.43× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,165.5 | 5,944.5 | 1.43× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,627.8 | 12,309.2 | 1.43× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,156.0 | 5,925.5 | 1.43× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 5,013.3 | 7,147.5 | 1.43× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,749.0 | 6,768.5 | 1.43× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 701.7 | 999.1 | 1.42× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,352.5 | 1,924.4 | 1.42× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 512 × 32 | 5,048.5 | 7,174.3 | 1.42× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,564.5 | 12,145.1 | 1.42× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,372.7 | 1,946.1 | 1.42× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 652.7 | 924.4 | 1.42× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 90,845.8 | 128,607.3 | 1.42× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 36,433.3 | 51,523.6 | 1.41× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,165.1 | 5,883.9 | 1.41× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 36,107.3 | 50,947.3 | 1.41× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 638.7 | 900.9 | 1.41× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,113.4 | 29,734.9 | 1.41× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,027.6 | 46,490.4 | 1.41× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,639.3 | 12,156.2 | 1.41× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 50,206.4 | 70,559.0 | 1.41× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,603.3 | 12,078.9 | 1.40× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,847.6 | 46,116.0 | 1.40× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,047.7 | 14,104.0 | 1.40× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,012.1 | 12,568.4 | 1.39× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,860.1 | 6,777.0 | 1.39× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,157.3 | 15,548.1 | 1.39× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 19,903.7 | 27,715.3 | 1.39× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,110.8 | 15,464.1 | 1.39× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 160,400.0 | 223,018.8 | 1.39× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,130.9 | 15,439.8 | 1.39× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 4,097 × 17 | 20,004.3 | 27,728.3 | 1.39× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,892.1 | 6,776.5 | 1.39× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,383.0 | 35,126.2 | 1.38× slower |
| fmin.different **NumPy wins** | 1,024 elements | 720.4 | 995.8 | 1.38× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,884.1 | 6,750.6 | 1.38× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,267.4 | 5,887.6 | 1.38× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 663.5 | 911.8 | 1.37× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,720.6 | 35,344.4 | 1.37× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 682.7 | 936.7 | 1.37× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,357.4 | 15,577.7 | 1.37× slower |
| Column-major output: equal **NumPy wins** | 16 × 8, float64, transposed | 495.3 | 678.5 | 1.37× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 14,474.2 | 19,822.9 | 1.37× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,280.1 | 15,443.3 | 1.37× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,170.0 | 15,281.4 | 1.37× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 60,263.6 | 82,364.2 | 1.37× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,501.0 | 11,615.5 | 1.37× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,617.4 | 11,770.6 | 1.37× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,321.6 | 15,451.1 | 1.36× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,401.7 | 15,551.3 | 1.36× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 219,448.6 | 299,262.3 | 1.36× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,703.8 | 11,816.3 | 1.36× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 219,997.7 | 297,913.3 | 1.35× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 838.2 | 1,134.9 | 1.35× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,458.9 | 11,400.3 | 1.35× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,528.3 | 15,530.8 | 1.35× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,251.4 | 8,412.5 | 1.35× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 710.3 | 954.9 | 1.34× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,255.7 | 8,403.8 | 1.34× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,367.7 | 50,191.0 | 1.34× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 657.6 | 882.4 | 1.34× slower |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 997.9 | 1,338.5 | 1.34× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,136.2 | 8,219.1 | 1.34× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 658.9 | 882.6 | 1.34× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,229.0 | 49,772.0 | 1.34× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,041.3 | 13,424.0 | 1.34× slower |
| Column-major output: greater equal **NumPy wins** | 16 × 8, float64, transposed | 499.4 | 667.0 | 1.34× slower |
| Column-major output: greater **NumPy wins** | 16 × 8, float64, transposed | 497.8 | 664.9 | 1.34× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 9 by 9, float64/float64 | 5,799.1 | 7,740.5 | 1.33× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,798.0 | 67,769.4 | 1.33× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 21,241.1 | 28,322.4 | 1.33× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,673.5 | 11,541.6 | 1.33× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,424.4 | 118,961.8 | 1.33× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 684.4 | 910.4 | 1.33× slower |
| Column-major output: equal **NumPy wins** | 15 × 9, float64, transposed | 503.5 | 669.3 | 1.33× slower |
| Column-major output: greater **NumPy wins** | 15 × 9, float64, transposed | 502.6 | 666.5 | 1.33× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,610.3 | 15,376.1 | 1.32× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,616.8 | 15,375.9 | 1.32× slower |
| not equal **NumPy wins** | 1,024 elements | 547.1 | 723.9 | 1.32× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,274.1 | 4,332.0 | 1.32× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,619.8 | 15,369.2 | 1.32× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 691.7 | 914.8 | 1.32× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,677.1 | 15,441.9 | 1.32× slower |
| Column-major output: less **NumPy wins** | 16 × 8, float64, transposed | 501.5 | 662.5 | 1.32× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,292.8 | 13,589.5 | 1.32× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,408.5 | 13,709.1 | 1.32× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,032.5 | 14,524.6 | 1.32× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,578.6 | 15,218.1 | 1.31× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,053.6 | 50,003.7 | 1.31× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 21,672.0 | 28,454.3 | 1.31× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 53,782.8 | 70,519.4 | 1.31× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,694.4 | 11,397.0 | 1.31× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 48,086.8 | 63,030.0 | 1.31× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,796.3 | 15,456.6 | 1.31× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 676.0 | 885.7 | 1.31× slower |
| isfinite **NumPy wins** | 1,024 elements | 617.7 | 808.9 | 1.31× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,141.5 | 14,579.4 | 1.31× slower |
| argmin: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 9,955.7 | 13,019.7 | 1.31× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 723.1 | 942.8 | 1.30× slower |
| fmin **NumPy wins** | 1,024 elements | 794.8 | 1,035.2 | 1.30× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 62,034.4 | 80,784.2 | 1.30× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 17 by 512 × 17, float64/float64 | 9,703.6 | 12,633.9 | 1.30× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 676.8 | 880.9 | 1.30× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,274.4 | 14,674.6 | 1.30× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,961.8 | 15,563.9 | 1.30× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 685.1 | 891.0 | 1.30× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,110.3 | 5,343.1 | 1.30× slower |
| Contour: isfinite all **NumPy wins** | 4,096 elements | 1,913.2 | 2,486.6 | 1.30× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,721.4 | 42,460.6 | 1.30× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,274.8 | 43,140.2 | 1.30× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 684.0 | 885.8 | 1.30× slower |
| Column-major output: less **NumPy wins** | 15 × 9, float64, transposed | 506.2 | 655.4 | 1.29× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,270.1 | 14,572.4 | 1.29× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,905.5 | 15,384.7 | 1.29× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 687.3 | 888.1 | 1.29× slower |
| rint **NumPy wins** | 1,024 elements | 663.3 | 856.9 | 1.29× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,722.8 | 11,251.5 | 1.29× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 48,276.4 | 62,268.6 | 1.29× slower |
| concatenate: rank 4, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 6,777.6 | 8,741.3 | 1.29× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,666.8 | 11,171.7 | 1.29× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,209.2 | 14,446.3 | 1.29× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,251.1 | 14,492.6 | 1.29× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 512 × 17 by 17, float64/float64 | 9,097.4 | 11,716.2 | 1.29× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 124,408.8 | 160,211.5 | 1.29× slower |
| argmax: axis=0, width 8, float64, columns, periodic **NumPy wins** | 4,097 × 8 | 9,909.0 | 12,735.0 | 1.29× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 38,038.3 | 48,876.0 | 1.28× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 9 by 512 × 9, float64/float64 | 6,150.8 | 7,900.5 | 1.28× slower |
| 2D maximum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 786,547.7 | 1,008,411.8 | 1.28× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 124,928.1 | 160,036.3 | 1.28× slower |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 578.8 | 741.1 | 1.28× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 2,712.7 | 3,472.4 | 1.28× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 704.4 | 900.6 | 1.28× slower |
| Strided predicates: isinf **NumPy wins** | 16 × 8, float64, transposed, column-major output | 408.3 | 521.5 | 1.28× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,182.9 | 5,342.2 | 1.28× slower |
| Column-major output: less equal **NumPy wins** | 16 × 8, float64, transposed | 494.1 | 630.5 | 1.28× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 64,802.0 | 82,577.4 | 1.27× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 481.9 | 613.9 | 1.27× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 712.2 | 907.0 | 1.27× slower |
| Column-major output: not equal **NumPy wins** | 16 × 8, float64, transposed | 496.5 | 632.1 | 1.27× slower |
| Column-major output: less equal **NumPy wins** | 15 × 9, float64, transposed | 498.9 | 634.3 | 1.27× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,830.0 | 15,036.7 | 1.27× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,692.4 | 3,419.0 | 1.27× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 60,160.8 | 76,366.4 | 1.27× slower |
| Column-major output: not equal **NumPy wins** | 15 × 9, float64, transposed | 503.2 | 638.0 | 1.27× slower |
| Strided predicates: isneginf **NumPy wins** | 256 × 128, float64, fully reversed | 21,821.2 | 27,666.9 | 1.27× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 126,157.1 | 159,665.0 | 1.27× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,280.0 | 14,264.3 | 1.26× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 6,243.1 | 7,888.9 | 1.26× slower |
| Contour: minimum identical **NumPy wins** | 2,048 elements | 931.6 | 1,177.1 | 1.26× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,331.5 | 7,999.2 | 1.26× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 6,205.4 | 7,838.0 | 1.26× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 4,097 × 9 | 11,270.3 | 14,221.4 | 1.26× slower |
| Column-major output: greater equal **NumPy wins** | 15 × 9, float64, transposed | 502.9 | 634.1 | 1.26× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 56,163.2 | 70,470.2 | 1.25× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 2,993.8 | 3,755.5 | 1.25× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,329.0 | 12,915.6 | 1.25× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, int64 | 1,378.5 | 1,719.7 | 1.25× slower |
| unique **NumPy wins** | 1,024 elements | 10,278.3 | 12,815.2 | 1.25× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,729.3 | 4,647.0 | 1.25× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 12,356.0 | 15,395.7 | 1.25× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 483.1 | 601.0 | 1.24× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 2,749.4 | 3,420.0 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 748.8 | 931.4 | 1.24× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 48,003.0 | 59,683.0 | 1.24× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 483.9 | 600.7 | 1.24× slower |
| argmax: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 5,101.0 | 6,331.8 | 1.24× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 483.4 | 600.0 | 1.24× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 483.8 | 600.4 | 1.24× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 47,612.4 | 58,981.2 | 1.24× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 128,610.2 | 159,202.9 | 1.24× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 128,846.0 | 159,427.9 | 1.24× slower |
| argmin: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 3,166.8 | 3,918.0 | 1.24× slower |
| equal **NumPy wins** | 1,024 elements | 591.5 | 731.0 | 1.24× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 128,880.4 | 159,059.5 | 1.23× slower |
| argmin: axis=0, width 4, float64, columns, periodic **NumPy wins** | 4,097 × 4 | 5,122.5 | 6,319.6 | 1.23× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 129,349.2 | 159,525.4 | 1.23× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,075.6 | 8,722.7 | 1.23× slower |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,802.6 | 14,547.2 | 1.23× slower |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 725.2 | 892.3 | 1.23× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 760.6 | 935.4 | 1.23× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,615.1 | 6,899.8 | 1.23× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 10,336.7 | 12,700.9 | 1.23× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,896.9 | 14,606.2 | 1.23× slower |
| argmax: axis=0, width 17, float64, columns, periodic **NumPy wins** | 512 × 17 | 3,185.8 | 3,908.5 | 1.23× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 10,391.1 | 12,727.1 | 1.22× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 685.6 | 839.2 | 1.22× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 62,093.8 | 75,914.4 | 1.22× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 65,223.6 | 79,572.0 | 1.22× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 710.0 | 865.2 | 1.22× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,628.3 | 17,824.5 | 1.22× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 543,336.9 | 661,855.6 | 1.22× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 725.6 | 883.6 | 1.22× slower |
| 2D repeat, axis 0 **NumPy wins** | 48 × 64, count 2 | 2,286.4 | 2,777.0 | 1.21× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 17 by 512 × 17, float64/float64 | 9,709.0 | 11,781.0 | 1.21× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,342.5 | 2,842.3 | 1.21× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 2,656.7 | 3,217.5 | 1.21× slower |
| Strided predicates: isfinite **NumPy wins** | 16 × 8, float64, transposed, column-major output | 407.5 | 493.4 | 1.21× slower |
| argmax: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,008.5 | 3,642.7 | 1.21× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,605.2 | 6,786.5 | 1.21× slower |
| concatenate: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,681.6 | 3,245.9 | 1.21× slower |
| Strided predicates: signbit **NumPy wins** | 16 × 8, float64, transposed, column-major output | 388.5 | 470.2 | 1.21× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 512 × 4 | 1,458.2 | 1,764.3 | 1.21× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 8,215.2 | 9,939.0 | 1.21× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 747.5 | 902.4 | 1.21× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 68,464.4 | 82,558.6 | 1.21× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,541.8 | 12,701.3 | 1.20× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 535.9 | 644.5 | 1.20× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 10,408.9 | 12,519.1 | 1.20× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,085.9 | 12,125.6 | 1.20× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, int64 | 1,379.1 | 1,657.2 | 1.20× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 694.7 | 834.4 | 1.20× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, int64 | 1,381.2 | 1,657.8 | 1.20× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 757.4 | 908.5 | 1.20× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 28,793.9 | 34,499.4 | 1.20× slower |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,374.5 | 26,802.5 | 1.20× slower |
| argmin: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 4,154.5 | 4,976.4 | 1.20× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 10,150.5 | 12,142.8 | 1.20× slower |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 748.8 | 895.3 | 1.20× slower |
| Slice assignment **NumPy wins** | 4 × 4 × 8, int64 to float64, reversed middle axis | 525.3 | 628.0 | 1.20× slower |
| Strided predicates: isnan **NumPy wins** | 16 × 8, float64, transposed, column-major output | 402.8 | 481.0 | 1.19× slower |
| argmax: axis=0, width 3, float64, columns, periodic **NumPy wins** | 4,097 × 3 | 4,165.7 | 4,958.7 | 1.19× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 475.9 | 566.1 | 1.19× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,789.0 | 3,316.0 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,330.8 | 2,765.3 | 1.19× slower |
| less **NumPy wins** | 1,024 elements | 563.5 | 667.8 | 1.19× slower |
| fmax **NumPy wins** | 1,024 elements | 780.7 | 924.4 | 1.18× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,812.0 | 2,139.5 | 1.18× slower |
| greater **NumPy wins** | 1,024 elements | 564.6 | 665.6 | 1.18× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,780.6 | 6,811.8 | 1.18× slower |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 549.8 | 647.5 | 1.18× slower |
| Column-major output: floor **NumPy wins** | 15 × 9, float64, transposed | 526.8 | 620.0 | 1.18× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,365.4 | 2,781.4 | 1.18× slower |
| Column-major output: add **NumPy wins** | 16 × 8, int64, transposed | 499.5 | 586.5 | 1.17× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,939.2 | 17,533.1 | 1.17× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,376.8 | 2,789.1 | 1.17× slower |
| Column-major output: bitwise or **NumPy wins** | 16 × 8, int64, transposed | 496.9 | 582.6 | 1.17× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,167.2 | 6,056.2 | 1.17× slower |
| Strided predicates: isposinf **NumPy wins** | 256 × 128, float64, fully reversed | 23,237.0 | 27,227.9 | 1.17× slower |
| Column-major output: subtract **NumPy wins** | 16 × 8, float64, transposed | 505.1 | 591.7 | 1.17× slower |
| 2D minimum with irregular reversed broadcast row **NumPy wins** | 35,937 × 17 by 17, float64/float64 | 805,549.5 | 942,484.2 | 1.17× slower |
| Column-major output: bitwise and **NumPy wins** | 16 × 8, int64, transposed | 499.5 | 584.1 | 1.17× slower |
| Column-major output: multiply **NumPy wins** | 16 × 8, float64, transposed | 506.7 | 591.4 | 1.17× slower |
| Column-major output: bitwise xor **NumPy wins** | 16 × 8, int64, transposed | 499.3 | 582.6 | 1.17× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 723.6 | 844.1 | 1.17× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 2,731.6 | 3,185.2 | 1.17× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 722.9 | 842.7 | 1.17× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 15,113.0 | 17,529.3 | 1.16× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 68,692.0 | 79,619.4 | 1.16× slower |
| Column-major output: add **NumPy wins** | 16 × 8, float64, transposed | 510.2 | 591.3 | 1.16× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,982.1 | 16,182.0 | 1.16× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 541,704.5 | 626,386.3 | 1.16× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 539,816.6 | 623,749.3 | 1.16× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,079.3 | 5,867.7 | 1.16× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 2,693.9 | 3,108.7 | 1.15× slower |
| left shift **NumPy wins** | 1,024 elements | 675.8 | 779.1 | 1.15× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 15,326.0 | 17,654.2 | 1.15× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,734.3 | 6,605.0 | 1.15× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,360.7 | 2,716.2 | 1.15× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 15,398.0 | 17,701.5 | 1.15× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 3,757.1 | 4,318.0 | 1.15× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 38,491.3 | 44,199.6 | 1.15× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,603.8 | 6,426.2 | 1.15× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 10,124.5 | 11,609.4 | 1.15× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,528.3 | 12,048.1 | 1.14× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 680.7 | 778.6 | 1.14× slower |
| greater equal **NumPy wins** | 1,024 elements | 562.6 | 643.2 | 1.14× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 612.7 | 700.4 | 1.14× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,891.9 | 6,731.0 | 1.14× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 15,372.8 | 17,558.9 | 1.14× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 38,504.0 | 43,919.3 | 1.14× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,642.4 | 6,434.3 | 1.14× slower |
| argsort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,310.4 | 8,336.3 | 1.14× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 28,780.0 | 32,789.0 | 1.14× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 615.1 | 700.6 | 1.14× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 621.1 | 706.9 | 1.14× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,210.6 | 5,922.2 | 1.14× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,045.9 | 5,729.3 | 1.14× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 15,397.0 | 17,480.6 | 1.14× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 632.2 | 717.4 | 1.13× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,870.1 | 16,868.3 | 1.13× slower |
| Column-major output: square **NumPy wins** | 15 × 9, float64, transposed | 544.3 | 616.6 | 1.13× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,937.7 | 16,920.9 | 1.13× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,984.3 | 16,957.6 | 1.13× slower |
| argmin: axis=0, width 2, float64, columns, periodic **NumPy wins** | 4,097 × 2 | 2,997.2 | 3,390.0 | 1.13× slower |
| sort **NumPy wins** | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,893.5 | 7,796.3 | 1.13× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 127,577.2 | 144,256.1 | 1.13× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 13,602.8 | 15,368.3 | 1.13× slower |
| Arguments: interp boundaries **NumPy wins** | 512 elements | 3,076.6 | 3,468.7 | 1.13× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 236,651.6 | 266,796.3 | 1.13× slower |
| Column-major output: logical xor **NumPy wins** | 15 × 9, float64, transposed | 630.2 | 710.3 | 1.13× slower |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,254.8 | 1,414.0 | 1.13× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,875.6 | 6,616.9 | 1.13× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,865.6 | 16,740.0 | 1.13× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,980.7 | 11,234.3 | 1.13× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 38,426.7 | 43,227.6 | 1.12× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 237,598.6 | 267,260.9 | 1.12× slower |
| Column-major output: logical or **NumPy wins** | 15 × 9, float64, transposed | 640.8 | 720.1 | 1.12× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,340.4 | 11,609.8 | 1.12× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 15,168.1 | 17,018.3 | 1.12× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 11,143.6 | 12,497.7 | 1.12× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 128,199.8 | 143,693.2 | 1.12× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 15,230.9 | 17,053.4 | 1.12× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 2,444.1 | 2,735.5 | 1.12× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 40,872.0 | 45,715.7 | 1.12× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, int64 | 128,752.9 | 143,970.2 | 1.12× slower |
| Column-major output: add **NumPy wins** | 15 × 9, int64, transposed | 525.9 | 588.0 | 1.12× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 15,035.9 | 16,803.1 | 1.12× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,476.6 | 10,582.2 | 1.12× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, int64 | 128,579.4 | 143,571.1 | 1.12× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 38,396.6 | 42,864.0 | 1.12× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,882.8 | 6,565.3 | 1.12× slower |
| Column-major output: bitwise or **NumPy wins** | 15 × 9, int64, transposed | 524.8 | 584.7 | 1.11× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, int64 | 128,780.7 | 143,468.8 | 1.11× slower |
| argmax: axis=0, width 2, float64, columns, periodic **NumPy wins** | 4,097 × 2 | 3,005.2 | 3,347.3 | 1.11× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,908.8 | 25,495.0 | 1.11× slower |
| less equal **NumPy wins** | 1,024 elements | 579.0 | 644.4 | 1.11× slower |
| Column-major output: bitwise xor **NumPy wins** | 15 × 9, int64, transposed | 525.0 | 583.9 | 1.11× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 633.6 | 704.1 | 1.11× slower |
| Column-major output: logical and **NumPy wins** | 15 × 9, float64, transposed | 641.9 | 712.6 | 1.11× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 38,353.3 | 42,545.3 | 1.11× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 156,712.0 | 173,814.2 | 1.11× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 10,180.2 | 11,279.1 | 1.11× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 41,191.0 | 45,625.6 | 1.11× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 41,324.3 | 45,770.0 | 1.11× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,547.6 | 10,574.0 | 1.11× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 10,121.1 | 11,193.7 | 1.11× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 41,403.0 | 45,747.7 | 1.10× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,082.8 | 21,082.7 | 1.10× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 15,456.9 | 17,068.1 | 1.10× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 582.6 | 643.2 | 1.10× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,258.9 | 16,840.0 | 1.10× slower |
| logical and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 15,268.4 | 16,838.8 | 1.10× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,317.0 | 10,273.5 | 1.10× slower |
| maximum **NumPy wins** | 1,024 elements | 709.3 | 781.8 | 1.10× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,977.2 | 6,576.4 | 1.10× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 15,283.8 | 16,805.3 | 1.10× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,332.1 | 2,563.8 | 1.10× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 38,398.0 | 42,113.0 | 1.10× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,067.2 | 20,876.7 | 1.09× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 461.3 | 504.1 | 1.09× slower |
| logical xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 15,364.3 | 16,782.8 | 1.09× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,016.2 | 20,760.3 | 1.09× slower |
| Arguments: ravel multi index modes **NumPy wins** | 512 elements | 3,677.2 | 4,014.1 | 1.09× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 38,380.3 | 41,844.3 | 1.09× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 521.9 | 568.9 | 1.09× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,310.5 | 5,781.3 | 1.09× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 4,309.0 | 4,689.1 | 1.09× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,872.0 | 6,382.6 | 1.09× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 651.0 | 707.1 | 1.09× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 38,393.7 | 41,657.0 | 1.08× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 15,464.6 | 16,778.0 | 1.08× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,697.6 | 8,348.2 | 1.08× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 46,158.0 | 50,034.3 | 1.08× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,881.2 | 15,045.0 | 1.08× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 1,238.2 | 1,341.5 | 1.08× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 40,779.0 | 44,171.0 | 1.08× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 693.0 | 750.2 | 1.08× slower |
| Column-major output: divide **NumPy wins** | 15 × 9, float64, transposed | 580.3 | 628.0 | 1.08× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 2,399.9 | 2,596.1 | 1.08× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 2,395.4 | 2,590.6 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 4,333.1 | 4,684.6 | 1.08× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 654.9 | 707.8 | 1.08× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 71,345.8 | 77,106.6 | 1.08× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 40,877.3 | 44,155.0 | 1.08× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,823.3 | 16,006.6 | 1.08× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,336.1 | 5,761.4 | 1.08× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 2,381.8 | 2,570.9 | 1.08× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 40,907.3 | 44,151.0 | 1.08× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 158,398.6 | 170,944.4 | 1.08× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 607.3 | 655.0 | 1.08× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,389.4 | 2,576.6 | 1.08× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 40,958.4 | 44,139.0 | 1.08× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,850.0 | 14,923.6 | 1.08× slower |
| Column-major output: bitwise and **NumPy wins** | 15 × 9, int64, transposed | 544.4 | 586.5 | 1.08× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,014.0 | 20,462.3 | 1.08× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 46,136.0 | 49,636.0 | 1.08× slower |
| Column-major output: subtract **NumPy wins** | 15 × 9, float64, transposed | 552.4 | 594.2 | 1.08× slower |
| Column-major output: add **NumPy wins** | 15 × 9, float64, transposed | 550.3 | 591.8 | 1.08× slower |
| stack: rank 2, bool, reversed, axis=0 **NumPy wins** | 4,097 × 3 | 9,428.7 | 10,130.1 | 1.07× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 156,566.5 | 168,138.1 | 1.07× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 512 × 3 | 1,357.5 | 1,457.0 | 1.07× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 81,031.0 | 86,960.0 | 1.07× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 2,825.5 | 3,032.1 | 1.07× slower |
| Column-major output: multiply **NumPy wins** | 15 × 9, float64, transposed | 552.1 | 592.4 | 1.07× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,863.3 | 15,930.2 | 1.07× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,000.4 | 133,767.0 | 1.07× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,987.9 | 14,962.7 | 1.07× slower |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,778.2 | 16,858.5 | 1.07× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 10,113.5 | 10,799.8 | 1.07× slower |
| Output reuse: floor divide **Below 2.0×** | 512 × 3, float64 | 13,572.5 | 14,488.3 | 1.07× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,969.4 | 6,368.5 | 1.07× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 179,709.5 | 191,639.9 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 88.8 | 1.07× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, int64 | 2,096.6 | 2,235.3 | 1.07× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 116,378.4 | 124,075.6 | 1.07× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 115,473.8 | 123,107.4 | 1.07× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 616.6 | 656.7 | 1.07× slower |
| Column-major output: invert **NumPy wins** | 99 × 331, int64, transposed | 10,113.4 | 10,766.4 | 1.06× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 474.7 | 505.4 | 1.06× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 15,179.9 | 16,156.3 | 1.06× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 16,678.5 | 17,707.6 | 1.06× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 178,843.8 | 189,848.4 | 1.06× slower |
| logical or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,929.3 | 15,844.0 | 1.06× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 758,063.4 | 803,289.0 | 1.06× slower |
| floor divide **NumPy wins** | 1,024 elements | 9,098.0 | 9,635.1 | 1.06× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,897.2 | 14,699.9 | 1.06× slower |
| Column-major output: logical not **NumPy wins** | 16 × 8, float64, transposed | 531.0 | 561.6 | 1.06× slower |
| logical or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 16,496.4 | 17,429.2 | 1.06× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 126,204.8 | 133,305.8 | 1.06× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,370.3 | 2,503.4 | 1.06× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,929.1 | 6,261.0 | 1.06× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,696.8 | 16,574.8 | 1.06× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 157,772.5 | 166,538.6 | 1.06× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 81,043.7 | 85,544.4 | 1.06× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 179,002.2 | 188,864.5 | 1.06× slower |
| sort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,339.1 | 7,741.9 | 1.05× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,862.8 | 15,662.8 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.1 | 88.6 | 1.05× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 654.4 | 689.1 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,010.7 | 77,923.7 | 1.05× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 15,121.5 | 15,913.4 | 1.05× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 16,444.0 | 17,304.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 83.1 | 87.4 | 1.05× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 13,549.9 | 14,236.4 | 1.05× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 158,300.9 | 166,302.2 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,363.6 | 78,085.7 | 1.05× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 13,518.9 | 14,195.2 | 1.05× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 13,530.3 | 14,205.9 | 1.05× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,943.8 | 6,240.5 | 1.05× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 13,542.5 | 14,215.3 | 1.05× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 46,101.6 | 48,343.9 | 1.05× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 734.6 | 770.3 | 1.05× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 46,126.3 | 48,328.0 | 1.05× slower |
| Column-major output: bitwise and **NumPy wins** | 99 × 331, int64, transposed | 13,937.7 | 14,599.5 | 1.05× slower |
| Column-major output: logical not **NumPy wins** | 15 × 9, float64, transposed | 540.0 | 565.5 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,283.7 | 77,774.4 | 1.05× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 45,720.7 | 47,844.1 | 1.05× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 10,270.5 | 10,747.3 | 1.05× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 179,474.9 | 187,766.9 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,531.0 | 77,926.6 | 1.05× slower |
| stack: rank 3, int64, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 81,674.3 | 85,363.7 | 1.05× slower |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 36,935.1 | 38,580.5 | 1.04× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 179,830.6 | 187,686.6 | 1.04× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,752.5 | 5,998.3 | 1.04× slower |
| Column-major output: add **NumPy wins** | 99 × 331, int64, transposed | 13,925.8 | 14,511.7 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 83.1 | 86.5 | 1.04× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 240,413.2 | 250,069.6 | 1.04× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,982.2 | 130,825.8 | 1.04× slower |
| argmin: axis=0, width 9, float64, columns, periodic **NumPy wins** | 512 × 9 | 2,144.4 | 2,226.3 | 1.04× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,377.5 | 5,582.7 | 1.04× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 125,989.2 | 130,757.6 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 10,430.0 | 10,811.1 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,531.6 | 76,217.0 | 1.04× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,355.3 | 5,550.8 | 1.04× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 46,173.3 | 47,848.3 | 1.04× slower |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 36,865.8 | 38,140.4 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,637.7 | 76,174.0 | 1.03× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 45,736.0 | 47,242.0 | 1.03× slower |
| interp **NumPy wins** | 16 × 16, strided float64 queries, 128 samples | 4,475.2 | 4,622.3 | 1.03× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 46,064.4 | 47,554.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 74,061.0 | 76,449.9 | 1.03× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,099.7 | 86,649.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,914.0 | 76,114.7 | 1.03× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 15,465.9 | 15,922.4 | 1.03× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 625.1 | 642.9 | 1.03× slower |
| stack: rank 3, float64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 84,199.7 | 86,576.3 | 1.03× slower |
| Column-major output: bitwise xor **NumPy wins** | 99 × 331, int64, transposed | 14,101.7 | 14,498.6 | 1.03× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 × 3 | 757,238.2 | 778,487.2 | 1.03× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,850.0 | 14,237.1 | 1.03× slower |
| stack: rank 3, float64, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 82,438.3 | 84,712.0 | 1.03× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,383.0 | 86,663.7 | 1.03× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 684.0 | 701.0 | 1.02× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 494.4 | 506.7 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 684.8 | 701.5 | 1.02× slower |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,255.9 | 20,742.1 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 685.8 | 701.5 | 1.02× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,074.0 | 40,988.0 | 1.02× slower |
| stack: rank 3, int64, reversed, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 84,482.3 | 86,392.0 | 1.02× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,856.1 | 14,146.7 | 1.02× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 688.3 | 702.2 | 1.02× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 240,347.2 | 245,108.6 | 1.02× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 687.8 | 701.3 | 1.02× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,124.0 | 40,906.3 | 1.02× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 612.9 | 624.7 | 1.02× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 167,601.9 | 170,686.8 | 1.02× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 109,755.0 | 111,747.7 | 1.02× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,179.7 | 3,235.6 | 1.02× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 168,209.2 | 171,142.9 | 1.02× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,227.4 | 40,905.3 | 1.02× slower |
| argmax: axis=0, width 9, float64, columns, periodic **NumPy wins** | 512 × 9 | 2,184.3 | 2,221.1 | 1.02× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,455.3 | 7,573.8 | 1.02× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 166,573.8 | 169,153.5 | 1.02× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 10,331.1 | 10,487.7 | 1.02× slower |
| Output reuse: matmul **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,335.6 | 1,355.5 | 1.01× slower |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 1,306.1 | 1,325.2 | 1.01× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 606.4 | 614.4 | 1.01× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,752.7 | 40,254.4 | 1.01× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,766.0 | 40,238.3 | 1.01× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 602.6 | 609.4 | 1.01× slower |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,861.3 | 50,416.0 | 1.01× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,293.3 | 50,816.1 | 1.01× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 166,493.9 | 168,216.0 | 1.01× slower |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 37,012.5 | 37,388.8 | 1.01× slower |
| Column-major output: bitwise or **NumPy wins** | 99 × 331, int64, transposed | 13,995.3 | 14,132.9 | 1.01× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,994.2 | 14,129.0 | 1.01× slower |
| stack: rank 3, bool, reversed, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,378.7 | 7,449.2 | 1.01× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,333.8 | 7,401.3 | 1.01× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 96,967.1 | 97,827.0 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 696.6 | 702.7 | 1.01× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 21,852.8 | 21,992.3 | 1.01× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 167,749.4 | 168,791.1 | 1.01× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,534.5 | 7,580.2 | 1.01× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 24,894.4 | 24,994.4 | 1.00× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 654.3 | 656.8 | 1.00× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 135,452.4 | 135,923.6 | 1.00× slower |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 12,038.7 | 12,076.4 | 1.00× slower |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 441.4 | 442.7 | 1.00× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,155.6 | 40,266.4 | 1.00× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 3,419.8 | 3,428.6 | 1.00× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 17,057.3 | 17,091.6 | 1.00× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 21,834.3 | 21,862.3 | 1.00× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,522.4 | 1,524.3 | 1.00× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 166,090.4 | 166,284.2 | 1.00× slower |
| in-place power **NumPy wins** | 1,024 elements | 821.1 | 822.0 | 1.00× slower |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,756.7 | 15,772.3 | 1.00× slower |
| Column-major output: invert **NumPy wins** | 15 × 9, int64, transposed | 508.8 | 509.1 | 1.00× slower |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 110,431.3 | 110,476.4 | 1.00× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 167,387.8 | 167,434.2 | 1.00× slower |
| Column-major output: sqrt **NumPy wins** | 15 × 9, float64, transposed | 574.6 | 574.7 | 1.00× slower |
| remainder **NumPy wins** | 1,024 elements | 8,101.4 | 8,102.3 | 1.00× slower |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 440.2 | 440.1 | 1.00× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 21,829.8 | 21,793.8 | 1.00× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 166,256.8 | 165,925.7 | 1.00× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 166,822.3 | 166,406.4 | 1.00× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,855.6 | 8,831.9 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.4 | 47.2 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.4 | 47.3 | 1.00× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,096.1 | 25,026.1 | 1.00× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 36,980.5 | 36,828.0 | 1.00× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 446.8 | 444.8 | 1.00× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,589.7 | 22,487.3 | 1.00× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 5,138.0 | 5,114.2 | 1.00× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 21,896.5 | 21,791.8 | 1.00× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,890.6 | 24,755.3 | 1.01× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,032.4 | 40,806.7 | 1.01× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,275.3 | 40,043.7 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,127.2 | 24,976.1 | 1.01× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 711.0 | 705.6 | 1.01× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 22,449.4 | 22,273.1 | 1.01× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 96,070.3 | 95,135.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 20,984.3 | 20,767.7 | 1.01× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 37,900.0 | 37,461.2 | 1.01× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,712.0 | 22,438.1 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,414.0 | 26,090.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,863.1 | 40,358.5 | 1.01× faster |
| integer operator.equal | 1,024 elements, int64 | 643.5 | 634.3 | 1.01× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,951.7 | 40,361.3 | 1.01× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 72,237.4 | 71,170.2 | 1.01× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 111,044.3 | 109,247.3 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,712.0 | 21,352.0 | 1.02× faster |
| isnan | 1,024 elements | 584.6 | 573.9 | 1.02× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,500.6 | 22,083.8 | 1.02× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,643.7 | 22,216.5 | 1.02× faster |
| ravel multi index | 3 elements | 995.7 | 976.4 | 1.02× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,749.8 | 5,634.1 | 1.02× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,607.2 | 2,554.5 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,617.0 | 19,218.1 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,221.6 | 16,853.0 | 1.02× faster |
| count nonzero | 3 elements | 274.6 | 268.7 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,325.1 | 40,403.6 | 1.02× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 71,318.2 | 69,658.2 | 1.02× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 725.1 | 708.0 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 293,105.1 | 285,998.7 | 1.02× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 723.5 | 705.7 | 1.03× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,201.5 | 19,696.4 | 1.03× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 79,179.6 | 77,199.3 | 1.03× faster |
| power | 1,024 elements | 16,717.6 | 16,298.9 | 1.03× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 13,428.8 | 13,090.9 | 1.03× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 725.5 | 707.2 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,413.3 | 10,150.0 | 1.03× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 519.9 | 506.7 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,949.1 | 21,387.5 | 1.03× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 70,020.0 | 68,208.4 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,157.4 | 48,856.5 | 1.03× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 644.6 | 627.7 | 1.03× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 111,467.4 | 108,537.3 | 1.03× faster |
| pow | 1,024 elements | 16,712.8 | 16,273.1 | 1.03× faster |
| sinh | 1,024 elements | 13,941.2 | 13,564.8 | 1.03× faster |
| Contour: bound column add | 1,000 × 2, float64 | 788.6 | 767.1 | 1.03× faster |
| arcsinh | 1,024 elements | 17,043.0 | 16,575.4 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,745.4 | 12,387.3 | 1.03× faster |
| arctan2 | 1,024 elements | 16,627.1 | 16,157.4 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 754.7 | 733.1 | 1.03× faster |
| tan | 1,024 elements | 8,138.2 | 7,905.8 | 1.03× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 37,983.3 | 36,872.6 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,050.0 | 24,317.0 | 1.03× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,102.6 | 36,008.7 | 1.03× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 68,083.7 | 66,070.7 | 1.03× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,176.8 | 1,141.8 | 1.03× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 70,276.7 | 68,171.0 | 1.03× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 726.6 | 704.3 | 1.03× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 11,173.0 | 10,829.4 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,790.6 | 8,519.9 | 1.03× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,384,182.6 | 1,341,352.6 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,428.6 | 48,854.6 | 1.03× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 726.3 | 703.5 | 1.03× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 729.6 | 706.5 | 1.03× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 729.0 | 705.7 | 1.03× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,474.5 | 21,740.6 | 1.03× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 70,156.7 | 67,856.0 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 790.7 | 764.8 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 765.0 | 739.5 | 1.03× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,398,502.0 | 1,351,412.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,924.5 | 19,253.6 | 1.03× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 21,516.0 | 20,769.9 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,557.7 | 11,156.0 | 1.04× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 444.0 | 428.5 | 1.04× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,836.0 | 32,643.7 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,986.2 | 17,350.5 | 1.04× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,396,193.2 | 1,346,711.6 | 1.04× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 651.6 | 628.3 | 1.04× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 758.8 | 731.4 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,253.8 | 10,845.9 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,534.0 | 20,752.5 | 1.04× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 68,912.0 | 66,337.3 | 1.04× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 70,546.4 | 67,878.7 | 1.04× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 752.9 | 724.2 | 1.04× faster |
| mod | 1,024 elements | 8,455.4 | 8,125.8 | 1.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,053.2 | 2,934.2 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,579.5 | 21,687.4 | 1.04× faster |
| sin | 1,024 elements | 6,812.2 | 6,538.8 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,962.0 | 23,908.4 | 1.04× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 69,077.3 | 66,109.7 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,677.5 | 20,745.4 | 1.04× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,402,376.2 | 1,342,001.8 | 1.04× faster |
| isclose | 128 × 128, strided int64, broadcast column | 73,938.4 | 70,713.7 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,059.6 | 17,259.5 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 68,307.7 | 65,256.4 | 1.05× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 50,762.3 | 48,494.7 | 1.05× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 332,950.2 | 318,017.6 | 1.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,033.2 | 2,896.9 | 1.05× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 318,110.2 | 303,820.2 | 1.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,455.3 | 2,342.6 | 1.05× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,975.0 | 64,802.7 | 1.05× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 336,491.4 | 320,626.6 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,369.0 | 24,150.6 | 1.05× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 35,741.6 | 34,021.4 | 1.05× faster |
| arctan | 1,024 elements | 6,244.5 | 5,941.5 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,723.0 | 16,856.9 | 1.05× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 50,894.7 | 48,375.3 | 1.05× faster |
| Contour: isfinite all | 2,048 elements | 1,471.7 | 1,398.5 | 1.05× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,137.5 | 2,031.3 | 1.05× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 68,233.3 | 64,790.0 | 1.05× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,166.3 | 21,046.5 | 1.05× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 535.0 | 507.8 | 1.05× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,424.7 | 37,404.1 | 1.05× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,337.3 | 24,031.3 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 760.0 | 720.7 | 1.05× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 264,737.2 | 250,984.6 | 1.05× faster |
| expm1 | 1,024 elements | 7,511.0 | 7,118.0 | 1.06× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 59,353.7 | 56,237.7 | 1.06× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,315.6 | 3,141.3 | 1.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 25,299.7 | 23,968.1 | 1.06× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 264,681.9 | 250,612.6 | 1.06× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 651.8 | 617.1 | 1.06× faster |
| log | 1,024 elements | 6,090.7 | 5,765.7 | 1.06× faster |
| integer greater | 1,024 elements, int64 | 679.9 | 643.6 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 77,605.0 | 73,446.7 | 1.06× faster |
| integer less | 1,024 elements, int64 | 679.1 | 642.5 | 1.06× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 264,890.5 | 250,610.2 | 1.06× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,464.0 | 24,073.7 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 774.9 | 732.5 | 1.06× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,458.4 | 1,378.4 | 1.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,209.6 | 3,030.3 | 1.06× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 25,905.1 | 24,457.4 | 1.06× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,149.6 | 2,029.4 | 1.06× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 264,791.4 | 249,986.1 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,446.6 | 65,548.5 | 1.06× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 67,480.1 | 63,689.0 | 1.06× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,697.7 | 6,321.4 | 1.06× faster |
| integer operator.not equal | 1,024 elements, int64 | 670.5 | 632.8 | 1.06× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,075.3 | 34,970.1 | 1.06× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,841.4 | 8,335.7 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 694.9 | 654.7 | 1.06× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,246.8 | 20,957.2 | 1.06× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 693.1 | 652.9 | 1.06× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,148.4 | 34,989.0 | 1.06× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,491.6 | 8,938.8 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 77,023.0 | 72,503.0 | 1.06× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,113.2 | 34,905.6 | 1.06× faster |
| log1p | 1,024 elements | 8,411.8 | 7,909.5 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 789.4 | 742.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 25,837.4 | 24,283.4 | 1.06× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,194.0 | 34,946.3 | 1.06× faster |
| integer less equal | 1,024 elements, int64 | 684.4 | 643.0 | 1.06× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 692.4 | 650.2 | 1.06× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 687.1 | 645.1 | 1.07× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 68,245.0 | 64,043.6 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 68,929.0 | 64,664.7 | 1.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 25,710.9 | 24,118.0 | 1.07× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 35,859.7 | 33,622.7 | 1.07× faster |
| minimum | 1,024 elements | 705.9 | 661.7 | 1.07× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 67,844.0 | 63,592.6 | 1.07× faster |
| integer greater equal | 1,024 elements, int64 | 685.4 | 642.2 | 1.07× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 794.0 | 743.7 | 1.07× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,405.4 | 4,126.7 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,458.0 | 4,174.2 | 1.07× faster |
| bincount | 1,024 elements | 1,300.4 | 1,217.6 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,580.9 | 25,809.5 | 1.07× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 35,921.3 | 33,610.3 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 25,540.4 | 23,877.3 | 1.07× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,466.9 | 2,304.4 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,258.5 | 19,857.4 | 1.07× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,701.8 | 8,127.8 | 1.07× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 327,397.8 | 305,762.6 | 1.07× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,106,681.6 | 1,033,341.0 | 1.07× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 785.0 | 732.9 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,781.0 | 10,064.2 | 1.07× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 59,348.3 | 55,385.7 | 1.07× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 798.4 | 745.0 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,596.6 | 17,334.6 | 1.07× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,904.8 | 8,294.4 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 77,002.0 | 71,710.4 | 1.07× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,446.2 | 3,208.1 | 1.07× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 795.6 | 740.4 | 1.07× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,111,687.8 | 1,034,147.0 | 1.07× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,451.2 | 3,209.1 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,582.1 | 12,624.4 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,977.1 | 17,614.0 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,143.5 | 17,766.4 | 1.08× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,470.9 | 3,220.9 | 1.08× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 684.4 | 634.2 | 1.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,220.7 | 23,323.0 | 1.08× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,212.8 | 11,287.8 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,011.8 | 58,223.2 | 1.08× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 34,775.0 | 32,128.3 | 1.08× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,809.1 | 1,671.0 | 1.08× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,341.1 | 24,315.9 | 1.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,227.9 | 2,979.8 | 1.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,573.0 | 1,452.0 | 1.08× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,131,075.6 | 1,043,949.0 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 786.2 | 725.4 | 1.08× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 795.8 | 734.1 | 1.08× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,276.3 | 23,315.7 | 1.08× faster |
| squared length | 16,384 values, stepped bool | 5,875.7 | 5,419.8 | 1.08× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 804.1 | 741.6 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,838.6 | 12,751.9 | 1.09× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,314,132.4 | 1,210,743.6 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,818.4 | 17,336.5 | 1.09× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 25,469.7 | 23,449.3 | 1.09× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,682.2 | 4,310.4 | 1.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,264.0 | 25,986.5 | 1.09× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,593.3 | 23,523.0 | 1.09× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 101,748.0 | 93,513.4 | 1.09× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 25,172.3 | 23,130.7 | 1.09× faster |
| searchsorted | 1,024 elements | 13,611.1 | 12,507.2 | 1.09× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 815.5 | 748.5 | 1.09× faster |
| arccos | 1,024 elements | 6,344.1 | 5,819.0 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 686.4 | 629.4 | 1.09× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 59,343.7 | 54,397.0 | 1.09× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 59,235.6 | 54,284.7 | 1.09× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,204.3 | 8,429.4 | 1.09× faster |
| Arguments: tobytes order | 8 × 3, float64 | 361.3 | 330.8 | 1.09× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,100.3 | 11,079.3 | 1.09× faster |
| signbit | 1,024 elements | 562.8 | 515.2 | 1.09× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 715.3 | 654.6 | 1.09× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 38,073.7 | 34,839.6 | 1.09× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 37,096.7 | 33,925.0 | 1.09× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 799.4 | 730.4 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,066.5 | 19,218.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 226.5 | 206.6 | 1.10× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 26,262.0 | 23,948.7 | 1.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 726.0 | 661.8 | 1.10× faster |
| argmax | 1,024 elements | 1,132.8 | 1,032.2 | 1.10× faster |
| Arguments: tobytes order | 512 × 3, float64 | 953.4 | 868.1 | 1.10× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 797.5 | 725.8 | 1.10× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 101,601.3 | 92,449.0 | 1.10× faster |
| log2 | 1,024 elements | 7,462.6 | 6,787.5 | 1.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,849.1 | 19,867.6 | 1.10× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,629.2 | 9,664.4 | 1.10× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 270.1 | 245.5 | 1.10× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,806.8 | 3,459.1 | 1.10× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 684.4 | 621.8 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,776.0 | 2,521.5 | 1.10× faster |
| log10 | 1,024 elements | 9,417.8 | 8,550.3 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 4,058.8 | 3,678.9 | 1.10× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 685.1 | 620.5 | 1.10× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 685.5 | 620.6 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,189,535.8 | 1,076,473.4 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,219.7 | 24,632.2 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 682.9 | 617.6 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.2 | 112.3 | 1.11× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 686.1 | 620.0 | 1.11× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 844.7 | 763.1 | 1.11× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,785.8 | 27,779.4 | 1.11× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 721.2 | 650.7 | 1.11× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 18,235.6 | 16,449.4 | 1.11× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 25,988.3 | 23,422.6 | 1.11× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,109.0 | 1,899.9 | 1.11× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,529.4 | 2,274.7 | 1.11× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,833.8 | 3,446.8 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 684.0 | 614.9 | 1.11× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,730.9 | 3,353.6 | 1.11× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,214,004.0 | 1,091,051.0 | 1.11× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,304.1 | 2,967.5 | 1.11× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 25,527.0 | 22,896.0 | 1.11× faster |
| Array method: tolist | 3 elements | 125.3 | 112.4 | 1.12× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,182,575.6 | 1,060,088.4 | 1.12× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 759.8 | 680.9 | 1.12× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 758.1 | 679.3 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 25,804.7 | 23,111.0 | 1.12× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 70,804.8 | 63,406.2 | 1.12× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 26,921.9 | 24,084.2 | 1.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 707.9 | 633.1 | 1.12× faster |
| integer operator.greater | 1,024 elements, int64 | 708.8 | 632.9 | 1.12× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,413.1 | 3,047.3 | 1.12× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 19,127.2 | 17,068.6 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.5 | 123.6 | 1.12× faster |
| arcsin | 1,024 elements | 6,236.3 | 5,563.0 | 1.12× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 818.9 | 730.4 | 1.12× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,582.2 | 3,194.1 | 1.12× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 826.6 | 736.9 | 1.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 67,383.0 | 60,050.4 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,553.6 | 19,206.5 | 1.12× faster |
| cos | 1,024 elements | 7,626.5 | 6,793.7 | 1.12× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 724.7 | 645.5 | 1.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 711.4 | 633.4 | 1.12× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,480.1 | 3,093.3 | 1.13× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 18,659.0 | 16,585.3 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 25,900.0 | 23,003.0 | 1.13× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,142.1 | 1,902.4 | 1.13× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 99,701.5 | 88,427.0 | 1.13× faster |
| integer operator.less | 1,024 elements, int64 | 714.5 | 633.6 | 1.13× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 723.4 | 641.5 | 1.13× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,341.8 | 2,963.3 | 1.13× faster |
| count nonzero | 1,024 elements | 798.2 | 707.6 | 1.13× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 862.3 | 764.1 | 1.13× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 324,465.2 | 287,486.9 | 1.13× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,421.4 | 3,917.5 | 1.13× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 655.5 | 580.3 | 1.13× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 200,642.3 | 177,543.0 | 1.13× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 462.7 | 409.3 | 1.13× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 665.6 | 588.8 | 1.13× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 322,207.0 | 284,657.1 | 1.13× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 709.5 | 626.7 | 1.13× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 655.8 | 579.3 | 1.13× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 561,481.2 | 495,636.6 | 1.13× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,322.6 | 23,232.7 | 1.13× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 203,610.9 | 179,568.6 | 1.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,262.6 | 20,512.7 | 1.13× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 811.2 | 715.1 | 1.13× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 662.3 | 583.3 | 1.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,850.9 | 2,510.6 | 1.14× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 603,731.6 | 531,655.6 | 1.14× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 659.4 | 580.6 | 1.14× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,221.6 | 12,515.6 | 1.14× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 724.6 | 637.4 | 1.14× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 663.7 | 583.7 | 1.14× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 658.5 | 579.1 | 1.14× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 14,231.5 | 12,509.8 | 1.14× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 947.0 | 832.4 | 1.14× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 69,417.8 | 60,991.4 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.3 | 123.2 | 1.14× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,158.8 | 1,016.0 | 1.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,608.6 | 2,287.1 | 1.14× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,215,233.6 | 1,065,135.6 | 1.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,333.5 | 20,448.9 | 1.14× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 605,998.6 | 531,020.4 | 1.14× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,631.3 | 6,684.4 | 1.14× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 25,119.2 | 21,975.3 | 1.14× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,212.9 | 13,291.9 | 1.14× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,611.6 | 6,648.2 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 868.9 | 758.1 | 1.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,210.7 | 13,262.4 | 1.15× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,205.9 | 12,386.1 | 1.15× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,021.0 | 889.5 | 1.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,152.7 | 2,744.9 | 1.15× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,967.6 | 8,677.4 | 1.15× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,414.0 | 13,408.6 | 1.15× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,263.4 | 12,396.7 | 1.15× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 33,641.5 | 29,234.2 | 1.15× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 509.7 | 442.7 | 1.15× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 18,772.6 | 16,302.8 | 1.15× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,912.7 | 24,238.6 | 1.15× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,184.7 | 14,911.8 | 1.15× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,076.5 | 12,208.0 | 1.15× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,644.4 | 6,629.4 | 1.15× faster |
| isfinite | 3 elements | 386.6 | 335.3 | 1.15× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 481.5 | 417.5 | 1.15× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,032.6 | 8,699.4 | 1.15× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 712.6 | 617.7 | 1.15× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,617.3 | 20,471.4 | 1.15× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 956.9 | 829.5 | 1.15× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,572.0 | 5,696.4 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,035.1 | 14,761.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 129.0 | 111.7 | 1.15× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 17,295.0 | 14,972.0 | 1.16× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 507.7 | 439.5 | 1.16× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 941.7 | 814.8 | 1.16× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 19,591.7 | 16,946.9 | 1.16× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,094.7 | 12,187.5 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 25,766.0 | 22,277.7 | 1.16× faster |
| Array method: transpose | 1,024 elements | 255.4 | 220.6 | 1.16× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 850.8 | 734.9 | 1.16× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,234.5 | 1,066.2 | 1.16× faster |
| Array method: transpose | 3 elements | 248.2 | 214.1 | 1.16× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,214.4 | 1,047.0 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,096.9 | 945.5 | 1.16× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,146.7 | 12,187.4 | 1.16× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,539.4 | 1,325.8 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.1 | 119.7 | 1.16× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,159.6 | 12,181.6 | 1.16× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 797.1 | 685.7 | 1.16× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 697.6 | 600.0 | 1.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,616.6 | 2,250.1 | 1.16× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 724.8 | 622.7 | 1.16× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,319.3 | 29,481.3 | 1.16× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,624.3 | 7,398.9 | 1.17× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 482.3 | 413.5 | 1.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 22,943.8 | 19,666.1 | 1.17× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 472.9 | 405.0 | 1.17× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 480.4 | 411.3 | 1.17× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,020.5 | 8,578.6 | 1.17× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,809.0 | 13,533.5 | 1.17× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,800.8 | 13,523.5 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,353.8 | 4,580.5 | 1.17× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 683.4 | 584.6 | 1.17× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,255.0 | 14,758.5 | 1.17× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 6,132.4 | 5,243.3 | 1.17× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 99,173.7 | 84,766.7 | 1.17× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 23,100.4 | 19,740.1 | 1.17× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 471.9 | 403.2 | 1.17× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 724.6 | 618.1 | 1.17× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 471.3 | 401.9 | 1.17× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 473.1 | 403.3 | 1.17× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,336.5 | 1,138.2 | 1.17× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 473.6 | 403.3 | 1.17× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 488.6 | 416.1 | 1.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,688.0 | 20,157.0 | 1.18× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 804.5 | 684.5 | 1.18× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 473.2 | 402.5 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,395.3 | 4,589.5 | 1.18× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 483.6 | 411.3 | 1.18× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 980.5 | 833.9 | 1.18× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 688.4 | 585.4 | 1.18× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 797.1 | 677.7 | 1.18× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 480.8 | 408.8 | 1.18× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 723.1 | 614.7 | 1.18× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 6,165.9 | 5,241.1 | 1.18× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,762.1 | 16,797.5 | 1.18× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 1,074.4 | 913.1 | 1.18× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,980.0 | 8,481.3 | 1.18× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 481.2 | 408.9 | 1.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,826.3 | 3,251.0 | 1.18× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 472.0 | 400.9 | 1.18× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 471.9 | 400.7 | 1.18× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,712.9 | 14,190.3 | 1.18× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 18,097.7 | 15,364.6 | 1.18× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 585,439.0 | 496,973.6 | 1.18× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,985.3 | 8,472.1 | 1.18× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 10,103.0 | 8,571.7 | 1.18× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 909.6 | 771.0 | 1.18× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 974.6 | 826.1 | 1.18× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,221.0 | 8,661.1 | 1.18× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,757.6 | 14,196.9 | 1.18× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,171.3 | 1,839.3 | 1.18× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 484.7 | 410.3 | 1.18× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 704.3 | 596.0 | 1.18× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,170.7 | 1,836.2 | 1.18× faster |
| take | 1,024 elements | 2,289.0 | 1,936.1 | 1.18× faster |
| isclose | 128 × 128, strided float64, broadcast column | 70,717.8 | 59,813.5 | 1.18× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,146.1 | 11,960.7 | 1.18× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,394.2 | 12,164.1 | 1.18× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,628.2 | 14,892.3 | 1.18× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 457.9 | 386.8 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,489.0 | 14,769.5 | 1.18× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 862.5 | 728.2 | 1.18× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,150.9 | 1,815.7 | 1.18× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,386.7 | 19,721.8 | 1.19× faster |
| Column-major output: add | 99 × 331, float64, transposed | 17,096.7 | 14,413.8 | 1.19× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 725.2 | 611.3 | 1.19× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,195.4 | 10,278.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.5 | 147.0 | 1.19× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,610.4 | 20,706.3 | 1.19× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 698.0 | 586.8 | 1.19× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,356,113.2 | 1,139,785.4 | 1.19× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 843.6 | 708.9 | 1.19× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,172.2 | 1,824.2 | 1.19× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 20,467.4 | 17,187.6 | 1.19× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,437.6 | 5,403.7 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,727.3 | 3,126.5 | 1.19× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 696.2 | 583.9 | 1.19× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 215,295.4 | 180,337.8 | 1.19× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 824.9 | 690.9 | 1.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,047.6 | 2,551.2 | 1.19× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 696.1 | 582.6 | 1.19× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 14,554.0 | 12,175.3 | 1.20× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,187.1 | 1,829.1 | 1.20× faster |
| Array method: reshape | 1,024 elements | 206.9 | 173.0 | 1.20× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,202.1 | 1,841.6 | 1.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,549.1 | 9,654.5 | 1.20× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,202.4 | 8,523.4 | 1.20× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,718.1 | 17,301.5 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 834.9 | 1.20× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 699.9 | 584.4 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 958.9 | 800.5 | 1.20× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,262.6 | 11,889.9 | 1.20× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,834.6 | 9,024.8 | 1.20× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 25,029.0 | 20,837.2 | 1.20× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,598.4 | 19,638.3 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,682.3 | 2,231.9 | 1.20× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,259.9 | 10,199.8 | 1.20× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,632.0 | 12,170.8 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 938.7 | 780.6 | 1.20× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,597.6 | 3,823.2 | 1.20× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,680.3 | 3,890.0 | 1.20× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,359.6 | 11,102.9 | 1.20× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 949.6 | 789.2 | 1.20× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,201.0 | 10,137.8 | 1.20× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,618.3 | 4,660.6 | 1.21× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,551.0 | 3,774.4 | 1.21× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 923.6 | 766.0 | 1.21× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 693.7 | 575.3 | 1.21× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,668.4 | 8,844.2 | 1.21× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 18,198.8 | 15,078.7 | 1.21× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 714.0 | 591.4 | 1.21× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 215,327.1 | 178,304.7 | 1.21× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed bool input and stepped output | 19,946.4 | 16,510.4 | 1.21× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 21,652.5 | 17,912.8 | 1.21× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,625.4 | 12,094.0 | 1.21× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,722.9 | 3,902.7 | 1.21× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 17,460.5 | 14,419.4 | 1.21× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 17,434.9 | 14,376.2 | 1.21× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,198.1 | 10,042.7 | 1.21× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,868.3 | 5,652.9 | 1.21× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 1,313.5 | 1,080.3 | 1.22× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,660.3 | 8,767.2 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.5 | 88.3 | 1.22× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,800.1 | 10,521.8 | 1.22× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,668.6 | 8,759.7 | 1.22× faster |
| allclose | 128 × 128, strided float64, broadcast column | 73,188.9 | 60,078.7 | 1.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 73,151.0 | 60,032.7 | 1.22× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 481.6 | 394.8 | 1.22× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,618.0 | 11,976.0 | 1.22× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 6,815.3 | 5,581.9 | 1.22× faster |
| Arguments: identity dtype | 512 × 512, int64 | 46,536.9 | 38,113.4 | 1.22× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,827.5 | 3,952.2 | 1.22× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 36,184.0 | 29,615.4 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,635.6 | 6,246.7 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,661.6 | 2,992.6 | 1.22× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,187.6 | 970.1 | 1.22× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,704.9 | 8,743.6 | 1.22× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,560.8 | 11,890.6 | 1.22× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 1,323.1 | 1,079.9 | 1.23× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,613.6 | 6,213.7 | 1.23× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,313.1 | 27,994.9 | 1.23× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 632.9 | 515.6 | 1.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,071.8 | 2,501.0 | 1.23× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 624.0 | 507.9 | 1.23× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,308.6 | 4,319.3 | 1.23× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.4 | 398.0 | 1.23× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,649.0 | 20,045.0 | 1.23× faster |
| Column-major output: add | 128 × 256, float64, transposed | 17,464.2 | 14,188.6 | 1.23× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 215,377.6 | 174,958.5 | 1.23× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,395,278.0 | 1,132,897.8 | 1.23× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,897.6 | 11,278.1 | 1.23× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 65,916.7 | 53,480.2 | 1.23× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,694.1 | 11,892.3 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,264.2 | 52,799.0 | 1.24× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 20,207.0 | 16,346.7 | 1.24× faster |
| Arguments: bincount minlength | 512 elements | 928.2 | 750.9 | 1.24× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 624.9 | 505.0 | 1.24× faster |
| exp | 1,024 elements | 6,176.5 | 4,991.7 | 1.24× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 493.3 | 398.5 | 1.24× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,036.4 | 837.3 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,722.2 | 2,199.0 | 1.24× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 617.3 | 498.2 | 1.24× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,848.0 | 85,406.0 | 1.24× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,020.8 | 11,312.1 | 1.24× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,576.9 | 6,110.1 | 1.24× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,862.0 | 3,919.2 | 1.24× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 496.7 | 400.3 | 1.24× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,567.9 | 6,096.5 | 1.24× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 626.0 | 504.2 | 1.24× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 634.8 | 511.1 | 1.24× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,178.0 | 13,821.7 | 1.24× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,615.6 | 11,759.1 | 1.24× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 715.3 | 575.4 | 1.24× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,200.6 | 13,816.6 | 1.24× faster |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 1,667.8 | 1,339.5 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 718.1 | 576.5 | 1.25× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 495.6 | 397.9 | 1.25× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,271.7 | 10,651.9 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 717.9 | 575.9 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,478.4 | 10,007.3 | 1.25× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 6,206.0 | 4,976.6 | 1.25× faster |
| Arguments: ravel multi index modes | 8 elements | 1,032.8 | 827.6 | 1.25× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,325.7 | 1,061.9 | 1.25× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 1,432.0 | 1,146.9 | 1.25× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,429.3 | 1,144.8 | 1.25× faster |
| integer multiply | 1,024 elements, int64 | 739.4 | 591.7 | 1.25× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,861.1 | 5,488.1 | 1.25× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 488.6 | 390.3 | 1.25× faster |
| Array protocol: reversed | 3 int64 elements | 301.9 | 241.1 | 1.25× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 488.0 | 389.7 | 1.25× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,898.7 | 3,910.9 | 1.25× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 708.4 | 565.4 | 1.25× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,620.0 | 11,668.9 | 1.25× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 323,487.4 | 257,990.2 | 1.25× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,670.7 | 4,522.4 | 1.25× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,796.7 | 49,996.0 | 1.26× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 18,685.3 | 14,876.1 | 1.26× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,392.0 | 4,292.1 | 1.26× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 963.5 | 766.8 | 1.26× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,540.0 | 9,978.7 | 1.26× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 6,503.7 | 5,169.1 | 1.26× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 114,282.0 | 90,805.0 | 1.26× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,751.2 | 11,717.5 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,591.1 | 10,001.3 | 1.26× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 18,012.9 | 14,295.5 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,551.0 | 9,960.2 | 1.26× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 967.2 | 767.4 | 1.26× faster |
| squared length | 16,384 values, packed bool | 1,031.4 | 818.1 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,515.7 | 20,228.7 | 1.26× faster |
| Arguments: bincount weights | 512 elements | 1,014.0 | 803.7 | 1.26× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 18,046.6 | 14,294.2 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 724.4 | 573.5 | 1.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 726.8 | 575.1 | 1.26× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,818.6 | 8,559.7 | 1.26× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,989.2 | 7,111.9 | 1.26× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,369.9 | 2,666.0 | 1.26× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 532,215.2 | 420,846.4 | 1.26× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,177.4 | 9,620.9 | 1.27× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 62,881.7 | 49,649.7 | 1.27× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,770.2 | 8,502.4 | 1.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 729.3 | 575.7 | 1.27× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,059.3 | 10,305.0 | 1.27× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 114,026.0 | 89,976.3 | 1.27× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 107,480.0 | 84,791.6 | 1.27× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 495.9 | 391.1 | 1.27× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,464.6 | 123,408.3 | 1.27× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.7 | 386.2 | 1.27× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,091.5 | 123,076.9 | 1.27× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,836.2 | 10,105.2 | 1.27× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 19,399.7 | 15,271.0 | 1.27× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,819.0 | 8,516.2 | 1.27× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,961.8 | 3,904.3 | 1.27× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.5 | 386.0 | 1.27× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 8,010.3 | 6,302.2 | 1.27× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,164.9 | 916.5 | 1.27× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 6,805.6 | 5,350.0 | 1.27× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 323,165.3 | 254,020.3 | 1.27× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 495.8 | 389.5 | 1.27× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 557.9 | 438.1 | 1.27× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 492.4 | 386.6 | 1.27× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 971.0 | 762.0 | 1.27× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,821.5 | 8,491.5 | 1.27× faster |
| count nonzero | 16,384 values, packed bool | 1,028.0 | 806.4 | 1.27× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,874.4 | 8,527.7 | 1.28× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,214.2 | 9,574.1 | 1.28× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 497.6 | 390.0 | 1.28× faster |
| Output reuse: logical xor **Below 2.0×** | 512 × 3, float64 | 1,939.5 | 1,519.9 | 1.28× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,880.2 | 3,038.1 | 1.28× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,385.1 | 1,084.4 | 1.28× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 19,270.8 | 15,077.2 | 1.28× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,644.7 | 20,055.6 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,229.0 | 2,524.7 | 1.28× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 114,315.7 | 89,378.0 | 1.28× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,289.0 | 7,258.4 | 1.28× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,026.4 | 800.2 | 1.28× faster |
| integer abs | 1,024 elements, int64 | 612.3 | 476.8 | 1.28× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,289.1 | 1,782.0 | 1.28× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,837.3 | 8,434.1 | 1.28× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 70,005.0 | 54,456.0 | 1.29× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,618.3 | 54,116.4 | 1.29× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,905.0 | 10,026.6 | 1.29× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 498.3 | 387.1 | 1.29× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,996.0 | 54,372.9 | 1.29× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 500.1 | 388.4 | 1.29× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 550,480.4 | 427,481.2 | 1.29× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,542.7 | 53,972.0 | 1.29× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 739.3 | 573.8 | 1.29× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,856.3 | 6,097.1 | 1.29× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,027.7 | 797.2 | 1.29× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 989.2 | 766.8 | 1.29× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 495.0 | 383.7 | 1.29× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 38,373.2 | 29,715.4 | 1.29× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 16,492.4 | 12,762.6 | 1.29× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 539,415.0 | 416,926.6 | 1.29× faster |
| Contour: add row in-place | 31 × 3, float64 | 944.8 | 730.0 | 1.29× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,929.6 | 9,987.5 | 1.29× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 16,771.6 | 12,953.4 | 1.29× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 537.5 | 415.1 | 1.29× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 62,842.6 | 48,525.3 | 1.30× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,365.8 | 1,054.4 | 1.30× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,480.4 | 1,142.9 | 1.30× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 644.1 | 497.1 | 1.30× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,029.6 | 794.2 | 1.30× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,183.6 | 10,937.9 | 1.30× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 558,646.4 | 430,570.6 | 1.30× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,085.5 | 10,852.9 | 1.30× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,873.1 | 9,912.4 | 1.30× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 114,275.1 | 87,975.3 | 1.30× faster |
| Contour: add row in-place | 32 × 3, float64 | 947.8 | 729.4 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,368.3 | 44,892.8 | 1.30× faster |
| Array method: max | 1,024 elements | 684.7 | 526.3 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,962.1 | 6,886.0 | 1.30× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 906.5 | 696.5 | 1.30× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,277.2 | 7,122.5 | 1.30× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,689.6 | 8,971.8 | 1.30× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,282.5 | 15,564.6 | 1.30× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,968.7 | 88,031.7 | 1.31× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,204.2 | 10,875.7 | 1.31× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,433.5 | 1,097.3 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,866.6 | 2,194.0 | 1.31× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,475.9 | 15,653.2 | 1.31× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,084.7 | 48,216.7 | 1.31× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 50,448.2 | 38,546.0 | 1.31× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 19,333.7 | 14,751.7 | 1.31× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,108,739.9 | 845,579.2 | 1.31× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,257.3 | 10,869.1 | 1.31× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,046.1 | 796.7 | 1.31× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,348.1 | 1,786.2 | 1.31× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,983.6 | 87,445.7 | 1.31× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,461.6 | 6,432.7 | 1.32× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,430.0 | 86,958.7 | 1.32× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,733.8 | 8,156.9 | 1.32× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 236,546.2 | 179,672.0 | 1.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,006.5 | 2,281.0 | 1.32× faster |
| Array method: astype | 1,024 elements | 773.8 | 586.5 | 1.32× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,221.0 | 6,986.8 | 1.32× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 20,115.2 | 15,234.7 | 1.32× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 521.4 | 394.8 | 1.32× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,438.7 | 1,089.1 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,868.2 | 2,169.2 | 1.32× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,752.4 | 8,121.8 | 1.32× faster |
| clip | 1,024 elements | 2,180.4 | 1,646.5 | 1.32× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,514.6 | 86,451.3 | 1.32× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 643,488.4 | 485,461.2 | 1.33× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.2 | 3,451.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.9 | 110.0 | 1.33× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 624.4 | 470.7 | 1.33× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,025.9 | 772.7 | 1.33× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,515.4 | 6,412.8 | 1.33× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,732.4 | 5,065.6 | 1.33× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,215.5 | 6,926.4 | 1.33× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,910.1 | 5,191.8 | 1.33× faster |
| Arguments: unique equal nan | 512 elements | 10,658.4 | 8,005.4 | 1.33× faster |
| Contour: add row in-place | 36 × 2, float64 | 959.5 | 720.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,241.5 | 1,682.1 | 1.33× faster |
| sqrt | 1,024 elements | 1,183.2 | 887.9 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.0 | 119.3 | 1.33× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 6,966.8 | 5,223.8 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,372.7 | 3,275.7 | 1.33× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,748.8 | 5,054.4 | 1.34× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,955.2 | 5,204.8 | 1.34× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,723.2 | 8,023.8 | 1.34× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 527.0 | 394.0 | 1.34× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,030.8 | 5,256.4 | 1.34× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,019.7 | 762.3 | 1.34× faster |
| Arguments: empty dtype | 8 × 3, int64 | 264.8 | 197.7 | 1.34× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,028.5 | 767.6 | 1.34× faster |
| integer operator.multiply | 1,024 elements, int64 | 777.4 | 579.8 | 1.34× faster |
| logical not | 1,024 elements | 1,062.0 | 792.0 | 1.34× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 426.2 | 317.5 | 1.34× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 6,973.4 | 5,192.9 | 1.34× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 527.5 | 392.6 | 1.34× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,106.0 | 12,723.9 | 1.34× faster |
| interp.periodic | 1,024 elements | 38,149.5 | 28,345.4 | 1.35× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 428.3 | 318.2 | 1.35× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 299.6 | 222.6 | 1.35× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,401.7 | 4,009.8 | 1.35× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,703.8 | 7,941.0 | 1.35× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,428.5 | 1,059.7 | 1.35× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,186.9 | 6,072.2 | 1.35× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,628.3 | 7,880.1 | 1.35× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 271.2 | 201.0 | 1.35× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,462.3 | 9,234.4 | 1.35× faster |
| Array method: reshape | 3 elements | 206.4 | 152.9 | 1.35× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 304.7 | 225.6 | 1.35× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,188.9 | 14,926.1 | 1.35× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,219.2 | 14,936.1 | 1.35× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,907.8 | 5,841.3 | 1.35× faster |
| Contour: add row in-place | 48 × 2, float64 | 991.9 | 732.0 | 1.35× faster |
| Contour: add row in-place | 47 × 2, float64 | 988.4 | 729.3 | 1.36× faster |
| logical or | 1,024 elements | 1,625.2 | 1,198.1 | 1.36× faster |
| integer absolute | 1,024 elements, int64 | 639.3 | 471.2 | 1.36× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,048.9 | 12,564.1 | 1.36× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 16,833.6 | 12,403.9 | 1.36× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 306.4 | 225.5 | 1.36× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,755.1 | 9,375.9 | 1.36× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,694.6 | 3,450.3 | 1.36× faster |
| hypot | 1,024 elements | 9,154.7 | 6,723.8 | 1.36× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 303.2 | 222.6 | 1.36× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,295.8 | 6,089.2 | 1.36× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,678.3 | 7,831.9 | 1.36× faster |
| Array method: min | 1,024 elements | 720.3 | 528.2 | 1.36× faster |
| logical and | 1,024 elements | 1,634.2 | 1,198.1 | 1.36× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 309.0 | 226.4 | 1.36× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,859.4 | 9,421.1 | 1.36× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,391.8 | 1,019.6 | 1.36× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,141.2 | 3,032.2 | 1.37× faster |
| sign | 1,024 elements | 1,223.1 | 895.4 | 1.37× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 1,316.4 | 962.3 | 1.37× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 17,647.7 | 12,888.0 | 1.37× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 491.3 | 358.7 | 1.37× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,995.0 | 404,294.9 | 1.37× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 1,446.8 | 1,055.7 | 1.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,052.1 | 2,225.8 | 1.37× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,270.9 | 6,029.0 | 1.37× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,489.5 | 404,081.6 | 1.37× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,763.5 | 7,840.6 | 1.37× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,206.5 | 404,379.4 | 1.37× faster |
| logical xor | 1,024 elements | 1,631.5 | 1,188.2 | 1.37× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,932.5 | 404,026.3 | 1.37× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,589.2 | 14,989.1 | 1.37× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 17,627.2 | 12,826.7 | 1.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,009.1 | 1,461.9 | 1.37× faster |
| minimum | 512 × 1, float64 | 623.2 | 453.3 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,742.5 | 7,810.6 | 1.38× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,780.4 | 7,835.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 311.4 | 226.3 | 1.38× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,626.3 | 402,760.2 | 1.38× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,345.0 | 976.2 | 1.38× faster |
| nonzero | 1,024 elements | 2,943.9 | 2,133.0 | 1.38× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 541.4 | 392.2 | 1.38× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,190.6 | 3,035.8 | 1.38× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,869.5 | 401,934.1 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,460.4 | 3,229.2 | 1.38× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,317.7 | 3,848.7 | 1.38× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,036.8 | 750.2 | 1.38× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,766.6 | 7,786.4 | 1.38× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 7,966.8 | 5,759.4 | 1.38× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,296.2 | 937.0 | 1.38× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,628.0 | 14,895.8 | 1.38× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 438.4 | 316.6 | 1.38× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 440.2 | 317.8 | 1.39× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 665,015.4 | 479,853.6 | 1.39× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,299.0 | 936.7 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,736.5 | 1,251.1 | 1.39× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,863.1 | 1,340.8 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,747.0 | 1,254.1 | 1.39× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,177.9 | 1,561.7 | 1.39× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,504.0 | 18,285.0 | 1.39× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,013.9 | 725.9 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,171.7 | 6,566.8 | 1.40× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,141.7 | 14,416.2 | 1.40× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,306.9 | 5,219.6 | 1.40× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,287.7 | 5,920.0 | 1.40× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 521.8 | 372.6 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,163.3 | 6,539.0 | 1.40× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 1,259.4 | 898.5 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,736.8 | 3,374.0 | 1.40× faster |
| around.decimals | 1,024 elements | 3,587.7 | 2,553.9 | 1.40× faster |
| Array method: ravel | 1,024 elements | 138.4 | 98.4 | 1.41× faster |
| Array method: prod | 1,024 elements | 1,735.0 | 1,233.6 | 1.41× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 64,509.7 | 45,837.7 | 1.41× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,446,943.7 | 1,027,958.7 | 1.41× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 64,242.6 | 45,637.4 | 1.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,351.6 | 6,641.4 | 1.41× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 583.7 | 414.4 | 1.41× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,243.3 | 6,561.4 | 1.41× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,221.8 | 867.0 | 1.41× faster |
| random.seed | seed value | 1,384.4 | 982.1 | 1.41× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,427,058.0 | 1,011,990.0 | 1.41× faster |
| round.decimals | 1,024 elements | 3,603.1 | 2,553.2 | 1.41× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 557.1 | 394.7 | 1.41× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,604.2 | 1,136.6 | 1.41× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,973.2 | 5,644.3 | 1.41× faster |
| Array method: all | 1,024 elements | 1,248.4 | 883.6 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,222.0 | 3,695.0 | 1.41× faster |
| sqrt out **Below 2.0×** | 512 elements | 779.7 | 550.8 | 1.42× faster |
| integer mod | 1,024 elements, int64 | 8,388.0 | 5,923.9 | 1.42× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,431.4 | 10,890.4 | 1.42× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,212.8 | 2,973.0 | 1.42× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 478.3 | 337.3 | 1.42× faster |
| integer remainder | 1,024 elements, int64 | 8,397.6 | 5,921.3 | 1.42× faster |
| Array method: ravel | 3 elements | 138.3 | 97.5 | 1.42× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 330.0 | 232.4 | 1.42× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 587.1 | 413.2 | 1.42× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 479.3 | 336.8 | 1.42× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,675.2 | 3,282.0 | 1.42× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 880.2 | 617.4 | 1.43× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 371,416.4 | 260,518.3 | 1.43× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 15,062.3 | 10,558.3 | 1.43× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 455.1 | 318.9 | 1.43× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,261.3 | 883.9 | 1.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 647.1 | 453.3 | 1.43× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,797.0 | 17,356.9 | 1.43× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 453.3 | 317.3 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,835.2 | 3,381.7 | 1.43× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.1 | 355.2 | 1.43× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 15,114.6 | 10,560.9 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,289.0 | 3,691.5 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,318.0 | 3,711.0 | 1.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.4 | 263.3 | 1.43× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 39,056.6 | 27,233.0 | 1.43× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,971.0 | 2,071.0 | 1.43× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,564.5 | 3,177.0 | 1.44× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 9,046.6 | 6,294.8 | 1.44× faster |
| nonzero | 3 elements | 511.8 | 356.1 | 1.44× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 834.1 | 580.3 | 1.44× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,589.9 | 1,801.1 | 1.44× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 490.6 | 341.1 | 1.44× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,591.5 | 3,192.0 | 1.44× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,278.2 | 888.4 | 1.44× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 126,805.3 | 88,008.7 | 1.44× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,605.9 | 5,971.7 | 1.44× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 784.8 | 544.6 | 1.44× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 126,996.3 | 88,116.3 | 1.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,518.3 | 5,904.8 | 1.44× faster |
| power | 3 elements | 410.3 | 284.4 | 1.44× faster |
| pow | 3 elements | 413.8 | 286.8 | 1.44× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 488.0 | 338.2 | 1.44× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,032.0 | 6,258.1 | 1.44× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 321.1 | 222.2 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,841.4 | 3,349.3 | 1.45× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,281.4 | 886.0 | 1.45× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,529.6 | 3,130.3 | 1.45× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 810.3 | 560.0 | 1.45× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,709.5 | 3,253.1 | 1.45× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,539.8 | 3,132.9 | 1.45× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 858,824.2 | 592,474.0 | 1.45× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 854.9 | 589.4 | 1.45× faster |
| where(condition): 1d | 8 elements | 372.2 | 256.5 | 1.45× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 39,789.3 | 27,421.3 | 1.45× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 64,189.3 | 44,236.3 | 1.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,145.2 | 6,302.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,522.5 | 3,116.4 | 1.45× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 64,145.3 | 44,170.6 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 716.1 | 492.6 | 1.45× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 519.3 | 357.1 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 705.7 | 485.2 | 1.45× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,307.3 | 898.2 | 1.46× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,277.2 | 876.8 | 1.46× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,836.5 | 1,260.5 | 1.46× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 3,956.5 | 2,714.0 | 1.46× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,064.7 | 6,207.8 | 1.46× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,588.8 | 3,140.5 | 1.46× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 535.6 | 366.3 | 1.46× faster |
| float64 | scalar 3 | 131.8 | 90.1 | 1.46× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,255.1 | 1,541.9 | 1.46× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 9,092.6 | 6,216.9 | 1.46× faster |
| float64 | scalar 1,024 | 131.7 | 90.0 | 1.46× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,199.7 | 6,284.0 | 1.46× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,866.5 | 3,323.5 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,121.9 | 8,272.2 | 1.47× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,313.2 | 3,625.0 | 1.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 717.0 | 489.1 | 1.47× faster |
| determinant | 32 × 32 | 9,590.7 | 6,539.5 | 1.47× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,741.5 | 8,687.5 | 1.47× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,684.8 | 3,193.6 | 1.47× faster |
| linalg.det | 32 × 32 | 9,559.3 | 6,516.4 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,905.4 | 3,343.7 | 1.47× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,042.0 | 2,072.9 | 1.47× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,215.1 | 2,870.1 | 1.47× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 6,013.0 | 4,090.8 | 1.47× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 129,904.1 | 88,366.3 | 1.47× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,297.2 | 881.9 | 1.47× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 498.2 | 338.6 | 1.47× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,312.2 | 890.7 | 1.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,448.6 | 3,695.0 | 1.47× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 1,178.3 | 798.9 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,409.4 | 6,377.6 | 1.48× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 12,869.2 | 8,717.7 | 1.48× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 125,219.7 | 84,823.0 | 1.48× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 1,420.0 | 961.7 | 1.48× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 125,759.0 | 85,104.3 | 1.48× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,320.8 | 11,718.8 | 1.48× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,205.5 | 8,257.1 | 1.48× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,318.4 | 890.9 | 1.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 699.6 | 472.2 | 1.48× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,119.4 | 3,455.4 | 1.48× faster |
| radians | 3 elements | 326.5 | 220.3 | 1.48× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 125,075.3 | 84,337.3 | 1.48× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,245,928.8 | 6,904,488.8 | 1.48× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,174.4 | 6,179.5 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,028.8 | 2,040.0 | 1.48× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 133,500.7 | 89,911.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 147,483.0 | 99,323.3 | 1.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 712.2 | 479.1 | 1.49× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 856.2 | 575.9 | 1.49× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,511.2 | 11,777.1 | 1.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 542.2 | 364.5 | 1.49× faster |
| degrees | 3 elements | 327.7 | 220.2 | 1.49× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,189.8 | 6,173.5 | 1.49× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.3 | 3,092.1 | 1.49× faster |
| true divide | 1,024 elements | 976.7 | 655.5 | 1.49× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,011.6 | 8,059.9 | 1.49× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,734.5 | 3,174.1 | 1.49× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 147,525.0 | 98,840.3 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 714.4 | 478.6 | 1.49× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,238.8 | 6,188.4 | 1.49× faster |
| Arguments: repeat counts | 8 × 3, float64 | 842.8 | 564.4 | 1.49× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 21,043.8 | 14,081.3 | 1.49× faster |
| deg2rad | 3 elements | 326.3 | 218.4 | 1.49× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 21,082.5 | 14,106.8 | 1.49× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 449.7 | 300.6 | 1.50× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 132,092.0 | 88,274.3 | 1.50× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,299.1 | 106,409.5 | 1.50× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 132,098.3 | 88,204.9 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 150,772.4 | 100,636.0 | 1.50× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 129,616.0 | 86,505.0 | 1.50× faster |
| rad2deg | 3 elements | 326.8 | 218.0 | 1.50× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 147,280.7 | 98,162.3 | 1.50× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,152.2 | 8,094.1 | 1.50× faster |
| integer power | 3 elements, int64 | 364.4 | 242.5 | 1.50× faster |
| integer pow | 3 elements, int64 | 364.7 | 242.5 | 1.50× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 14,996.5 | 9,970.5 | 1.50× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,204.3 | 3,459.9 | 1.50× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,478.8 | 2,312.1 | 1.50× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,981.2 | 3,972.2 | 1.51× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 640.4 | 425.3 | 1.51× faster |
| Output reuse: take **Below 2.0×** | 512 × 3, float64 | 3,703.3 | 2,459.3 | 1.51× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 136,735.7 | 90,742.0 | 1.51× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,974.5 | 3,962.0 | 1.51× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,655.7 | 3,086.3 | 1.51× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,994.0 | 2,646.7 | 1.51× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 388,564.2 | 257,374.8 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 152,007.3 | 100,653.4 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,053.1 | 2,021.2 | 1.51× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,861.6 | 3,217.8 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,860.7 | 98,522.0 | 1.51× faster |
| where(condition): 2d | 8 × 2 | 642.3 | 425.0 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,317.4 | 2,855.5 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,361.2 | 2,883.3 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 149,904.3 | 99,101.0 | 1.51× faster |
| divide | 1,024 elements | 988.9 | 653.7 | 1.51× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 146,460.6 | 96,682.0 | 1.51× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,081.7 | 1,374.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 49,958.4 | 32,971.3 | 1.52× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 133,613.3 | 88,009.7 | 1.52× faster |
| Contour: same column | 10,000 × 2, float64 | 241.7 | 159.1 | 1.52× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 484.3 | 318.8 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 49,894.4 | 32,842.3 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,083.7 | 32,963.7 | 1.52× faster |
| Arguments: add output broadcast **Below 2.0×** | 512 × 3, float64 | 2,435.2 | 1,602.6 | 1.52× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,087.2 | 4,005.5 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,413.0 | 33,164.3 | 1.52× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.0 | 292.3 | 1.52× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,423.5 | 3,561.7 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,261.4 | 827.8 | 1.52× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 125,952.4 | 82,504.0 | 1.53× faster |
| round | 1,024 elements | 1,313.1 | 859.8 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 13,926.6 | 9,116.6 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,486.1 | 33,023.1 | 1.53× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,008.4 | 53,634.8 | 1.53× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 136,978.0 | 89,490.0 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,283.4 | 94,838.7 | 1.53× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 14,001.6 | 9,134.4 | 1.53× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,080.3 | 1,356.3 | 1.53× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 463.2 | 301.8 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,720.3 | 94,888.0 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,719.0 | 94,884.3 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,264.8 | 9,286.6 | 1.54× faster |
| around | 1,024 elements | 1,396.6 | 909.0 | 1.54× faster |
| iterable | 3 elements | 128.7 | 83.7 | 1.54× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 133,842.4 | 87,061.4 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,885.5 | 16,184.1 | 1.54× faster |
| Arguments: empty dtype | 512 × 3, int64 | 320.2 | 208.2 | 1.54× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 49,780.7 | 32,363.7 | 1.54× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,539.5 | 8,151.5 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,709.4 | 94,677.3 | 1.54× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,618.4 | 1,051.5 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,019.6 | 32,478.3 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,370.7 | 94,990.6 | 1.54× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,199.4 | 5,321.0 | 1.54× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 726.5 | 471.0 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,087.9 | 704.9 | 1.54× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 476.9 | 308.9 | 1.54× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.5 | 302.8 | 1.54× faster |
| zeros | 1,024 elements | 285.0 | 184.6 | 1.54× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.2 | 301.8 | 1.55× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 981.1 | 634.8 | 1.55× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,375.0 | 889.2 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,095.3 | 32,393.0 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,503.4 | 32,655.7 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,247.1 | 4,037.5 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,273.7 | 32,478.6 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 671.7 | 433.5 | 1.55× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,081.1 | 697.8 | 1.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 771.5 | 497.6 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,355.1 | 32,470.3 | 1.55× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 130,944.7 | 84,421.7 | 1.55× faster |
| flatnonzero | 1,024 elements | 3,369.4 | 2,171.8 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,212.0 | 32,356.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,955.0 | 12,855.8 | 1.55× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,270.9 | 5,324.0 | 1.55× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 131,431.3 | 84,583.0 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,062.7 | 93,965.6 | 1.55× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 770.4 | 495.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 146,199.3 | 93,923.3 | 1.56× faster |
| integer add | 1,024 elements, int64 | 668.7 | 429.4 | 1.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 774.5 | 497.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 145,953.0 | 93,657.0 | 1.56× faster |
| iterable | 1,024 elements | 129.6 | 83.2 | 1.56× faster |
| in-place floor divide | 1,024 elements | 2,023.1 | 1,297.4 | 1.56× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 368,135.2 | 235,877.2 | 1.56× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,329.3 | 3,413.7 | 1.56× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,337.8 | 234,568.2 | 1.56× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,186,085.8 | 3,318,569.8 | 1.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 772.2 | 494.1 | 1.56× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,117.6 | 2,632.8 | 1.56× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 574,012.6 | 366,938.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 49,890.6 | 31,890.0 | 1.56× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,291.9 | 4,020.4 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 777.3 | 496.5 | 1.57× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 366,098.2 | 233,814.2 | 1.57× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,176.3 | 751.0 | 1.57× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,402.2 | 3,448.3 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,172.1 | 12,875.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,081.4 | 690.2 | 1.57× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 365,874.1 | 233,320.6 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,048.7 | 31,904.7 | 1.57× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 627,887.7 | 400,211.0 | 1.57× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,490.7 | 2,861.4 | 1.57× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 570,832.3 | 363,442.3 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,379.0 | 32,073.7 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,375.6 | 12,969.9 | 1.57× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,148.0 | 31,920.7 | 1.57× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,932.0 | 2,501.5 | 1.57× faster |
| Arguments: interp period | 512 elements | 16,349.1 | 10,395.2 | 1.57× faster |
| Array method: astype | 3 elements | 314.0 | 199.6 | 1.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,524.0 | 968.6 | 1.57× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,016.1 | 1,281.2 | 1.57× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,687,459.3 | 1,071,622.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,238.8 | 12,849.0 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,979.7 | 12,675.7 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,840.6 | 8,779.8 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,095.3 | 12,743.4 | 1.58× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,560.1 | 4,159.1 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 769.0 | 487.5 | 1.58× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,931.4 | 2,491.8 | 1.58× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 575,466.4 | 364,417.7 | 1.58× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 9, float64 | 360,754.6 | 228,369.0 | 1.58× faster |
| Contour: same column | 1,000 × 2, float64 | 233.3 | 147.6 | 1.58× faster |
| Contour: same column | 40 × 2, float64 | 232.8 | 147.3 | 1.58× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 643.2 | 406.9 | 1.58× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 628,195.0 | 397,425.0 | 1.58× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 576,382.7 | 364,199.4 | 1.58× faster |
| integer floor divide | 1,024 elements, int64 | 8,270.5 | 5,220.8 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,153.5 | 12,705.3 | 1.59× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 361,982.2 | 228,197.3 | 1.59× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,874.0 | 3,699.2 | 1.59× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,217.5 | 15,247.6 | 1.59× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,429.1 | 899.4 | 1.59× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 574,218.0 | 361,176.7 | 1.59× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,287.8 | 2,696.1 | 1.59× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,193.2 | 2,007.2 | 1.59× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,878,994.4 | 6,838,226.8 | 1.59× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,443.6 | 107,128.0 | 1.59× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 14,766.9 | 9,271.5 | 1.59× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,186.0 | 744.6 | 1.59× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,319.9 | 4,593.8 | 1.59× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,387.3 | 4,007.0 | 1.59× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,852.2 | 3,671.0 | 1.59× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 441.9 | 277.1 | 1.59× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 574,460.0 | 360,204.7 | 1.59× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,494.1 | 4,071.3 | 1.60× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,247.7 | 2,035.9 | 1.60× faster |
| arctan2 | 3 elements | 402.0 | 252.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,373.2 | 4,621.2 | 1.60× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 573,768.0 | 359,588.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 775.3 | 485.7 | 1.60× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,937.2 | 3,719.3 | 1.60× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,470.7 | 12,820.0 | 1.60× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 873.4 | 546.9 | 1.60× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,619.0 | 4,141.8 | 1.60× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,816.1 | 3,635.0 | 1.60× faster |
| square | 1,024 elements | 680.6 | 424.9 | 1.60× faster |
| where | 1,024 elements | 1,753.0 | 1,094.3 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,508.4 | 4,686.2 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,857.9 | 12,392.7 | 1.60× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,729,463.7 | 1,078,518.0 | 1.60× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,918.4 | 3,690.7 | 1.60× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,857.6 | 3,652.2 | 1.60× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,778.0 | 12,317.9 | 1.61× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 14,845.9 | 9,242.5 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,270.5 | 3,903.4 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,953.5 | 12,410.8 | 1.61× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 580,059.7 | 360,477.9 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,843.0 | 8,600.7 | 1.61× faster |
| squared length | 128 values, stepped bool | 287.7 | 178.7 | 1.61× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 495.4 | 307.7 | 1.61× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,383.1 | 4,583.9 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,306.0 | 3,914.1 | 1.61× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,566.5 | 4,075.2 | 1.61× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,610.4 | 54,365.2 | 1.61× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,108.3 | 687.4 | 1.61× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,327.8 | 2,681.7 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,055.3 | 12,422.0 | 1.61× faster |
| integer negative | 1,024 elements, int64 | 538.2 | 333.3 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 13,971.9 | 8,640.7 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,424.1 | 4,590.2 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,105.1 | 683.2 | 1.62× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,444.9 | 3,362.7 | 1.62× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,567.7 | 8,993.3 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,291.6 | 12,523.2 | 1.62× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 671.2 | 414.1 | 1.62× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,273.5 | 785.1 | 1.62× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,611.7 | 8,389.2 | 1.62× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 656.4 | 404.5 | 1.62× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,002.8 | 3,699.0 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,924.6 | 12,278.0 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,260.9 | 777.0 | 1.62× faster |
| in-place left shift | 1,024 elements | 1,217.5 | 749.9 | 1.62× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,915.8 | 3,643.8 | 1.62× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 15,383.9 | 9,474.3 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 13,964.8 | 8,598.6 | 1.62× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,957.5 | 3,667.6 | 1.62× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,578.4 | 4,663.1 | 1.63× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,690.0 | 2,270.1 | 1.63× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,560.6 | 4,031.9 | 1.63× faster |
| arange: bool | 1 elements | 273.6 | 168.1 | 1.63× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,497.3 | 4,604.7 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 948.8 | 582.6 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,240.0 | 12,429.0 | 1.63× faster |
| integer operator.power | 3 elements, int64 | 385.5 | 236.7 | 1.63× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,959.6 | 3,658.2 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,635.5 | 4,686.4 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,007.7 | 12,276.0 | 1.63× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,373.9 | 843.0 | 1.63× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 4,977.5 | 3,048.7 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,478.4 | 4,579.0 | 1.63× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,004.3 | 3,675.3 | 1.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 531.5 | 325.3 | 1.63× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,964.0 | 1,202.0 | 1.63× faster |
| arange: integer step float dtype | 576 elements | 739.1 | 452.3 | 1.63× faster |
| operator.floordiv | 1,024 elements | 8,487.4 | 5,193.3 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,431.5 | 3,935.0 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,356.9 | 829.2 | 1.64× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 532.7 | 325.4 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,303.0 | 4,460.9 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,421.0 | 3,921.5 | 1.64× faster |
| bitwise not | 1,024 elements | 575.7 | 351.4 | 1.64× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,523.1 | 4,591.5 | 1.64× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,291.6 | 8,720.3 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,061.5 | 647.6 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,091.2 | 665.5 | 1.64× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,155.8 | 3,142.6 | 1.64× faster |
| Arguments: sort axis | 512 × 3, float64 | 28,980.8 | 17,657.5 | 1.64× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,753.6 | 4,723.4 | 1.64× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,178.5 | 1,936.0 | 1.64× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,076.3 | 7,962.4 | 1.64× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,129.2 | 3,730.7 | 1.64× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,460,600.0 | 3,318,733.8 | 1.65× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 274,921.0 | 166,921.0 | 1.65× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 942.8 | 572.4 | 1.65× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,401.4 | 3,886.0 | 1.65× faster |
| concatenate | 3 elements | 601.8 | 365.1 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,444.8 | 4,516.5 | 1.65× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,393.2 | 3,870.4 | 1.65× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 288,533.0 | 174,480.7 | 1.65× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,939.5 | 1,172.4 | 1.65× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,468.5 | 2,095.8 | 1.65× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 4,745.4 | 2,866.8 | 1.66× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,452.5 | 103,517.0 | 1.66× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,319.6 | 796.5 | 1.66× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 274,937.7 | 165,859.7 | 1.66× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,206.7 | 3,139.1 | 1.66× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,479.7 | 4,506.7 | 1.66× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,226.3 | 3,148.3 | 1.66× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 943.5 | 568.2 | 1.66× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,354,283.0 | 3,222,290.4 | 1.66× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,844.6 | 44,415.5 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,623.0 | 4,583.7 | 1.66× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,542.6 | 2,128.9 | 1.66× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,759.6 | 1,658.1 | 1.66× faster |
| bitwise invert | 1,024 elements | 584.8 | 351.3 | 1.66× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,776.2 | 4,668.3 | 1.67× faster |
| arange: integer step float dtype | 10,000 elements | 5,468.7 | 3,278.8 | 1.67× faster |
| concatenate | 1,024 elements | 1,144.0 | 685.7 | 1.67× faster |
| column stack | 1,024 elements | 2,723.2 | 1,630.9 | 1.67× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 3,153.1 | 1,886.3 | 1.67× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,142.6 | 683.2 | 1.67× faster |
| empty | 3 elements | 168.5 | 100.6 | 1.67× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 275,667.4 | 164,581.4 | 1.67× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,976,235.6 | 6,551,190.2 | 1.68× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 277,768.7 | 165,692.7 | 1.68× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,934.8 | 1,153.6 | 1.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,853.2 | 52,317.2 | 1.68× faster |
| nvarray | 3 elements | 170.5 | 101.5 | 1.68× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,231.7 | 1,923.8 | 1.68× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 277,108.0 | 164,950.3 | 1.68× faster |
| Arguments: bincount minlength | 8 elements | 428.8 | 255.1 | 1.68× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 282,678.4 | 168,189.3 | 1.68× faster |
| arange: bool | 2 elements | 282.3 | 167.9 | 1.68× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,971.8 | 1,170.7 | 1.68× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,275.4 | 757.0 | 1.68× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 951.8 | 564.9 | 1.68× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,395.0 | 827.5 | 1.69× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,409.4 | 836.0 | 1.69× faster |
| zeros | 3 elements | 170.5 | 101.1 | 1.69× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 47,114.2 | 27,920.8 | 1.69× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 350,755.3 | 207,843.7 | 1.69× faster |
| in-place true divide | 1,024 elements | 1,679.1 | 992.6 | 1.69× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 161,710.7 | 95,357.7 | 1.70× faster |
| bitwise and | 1,024 elements | 718.3 | 423.5 | 1.70× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 276,616.0 | 163,002.6 | 1.70× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 163,139.3 | 96,096.3 | 1.70× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 713.3 | 419.5 | 1.70× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 277,708.4 | 162,806.4 | 1.71× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 158,459.0 | 92,810.3 | 1.71× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 99,501.0 | 58,240.4 | 1.71× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 691.5 | 404.7 | 1.71× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,097.8 | 2,396.6 | 1.71× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,110.2 | 649.0 | 1.71× faster |
| arange: descending float | 10,000 elements | 5,551.9 | 3,245.1 | 1.71× faster |
| arange: float stop | 10,000 elements | 5,526.6 | 3,229.9 | 1.71× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,522.6 | 2,058.1 | 1.71× faster |
| square | 3 elements | 381.8 | 223.1 | 1.71× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,294.6 | 3,092.3 | 1.71× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,517.0 | 885.9 | 1.71× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,515.0 | 883.9 | 1.71× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 287,810.7 | 167,858.3 | 1.71× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,635.6 | 2,118.5 | 1.72× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,498.0 | 22,419.8 | 1.72× faster |
| arange: integer step | 10,000 elements | 3,409.0 | 1,984.1 | 1.72× faster |
| arange: fractional step | 10,000 elements | 5,574.0 | 3,243.9 | 1.72× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,924.5 | 2,864.6 | 1.72× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 564,147.2 | 327,478.4 | 1.72× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 880.3 | 510.8 | 1.72× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 526.9 | 305.7 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,365.4 | 3,107.4 | 1.73× faster |
| nvarray | 1,024 elements | 290.5 | 168.2 | 1.73× faster |
| in-place right shift | 1,024 elements | 1,294.5 | 748.9 | 1.73× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 283,022.0 | 163,713.0 | 1.73× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,444.5 | 22,234.1 | 1.73× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 276,901.0 | 160,027.7 | 1.73× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,361.0 | 3,097.7 | 1.73× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 159,786.7 | 92,328.3 | 1.73× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,124.6 | 649.0 | 1.73× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 563,337.6 | 324,789.2 | 1.73× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,331.0 | 2,494.5 | 1.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,881.9 | 1,658.0 | 1.74× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,536.1 | 3,184.4 | 1.74× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 6,497.5 | 3,734.4 | 1.74× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,794.6 | 4,477.5 | 1.74× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,286.5 | 3,608.5 | 1.74× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 7,113.1 | 4,082.7 | 1.74× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,822.9 | 2,764.9 | 1.74× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 4,007.1 | 2,296.6 | 1.74× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,583.4 | 1,480.3 | 1.75× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,291.2 | 3,603.4 | 1.75× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,548.0 | 886.0 | 1.75× faster |
| in-place power | 3 elements | 454.4 | 260.1 | 1.75× faster |
| Arguments: astype dtype | 8 × 3, float64 | 339.5 | 194.1 | 1.75× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,820.6 | 4,466.3 | 1.75× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 474,504.0 | 270,971.3 | 1.75× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,064.3 | 1,178.8 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,736.0 | 2,704.0 | 1.75× faster |
| array equal | 1,024 elements | 1,696.1 | 968.1 | 1.75× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 474,074.6 | 270,559.8 | 1.75× faster |
| Output reuse: radians **Below 2.0×** | 8 × 3, float64 | 341.1 | 194.6 | 1.75× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 554,155.8 | 316,137.0 | 1.75× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,557.5 | 2,029.4 | 1.75× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,299.5 | 3,020.4 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 430,602.7 | 245,334.2 | 1.76× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,117.1 | 636.2 | 1.76× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,374.4 | 782.5 | 1.76× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,230,232.0 | 1,838,586.7 | 1.76× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,272.6 | 724.1 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,076.6 | 1,181.5 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,711.4 | 2,679.5 | 1.76× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 430,927.4 | 245,078.2 | 1.76× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,307.4 | 3,584.6 | 1.76× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 540.8 | 307.3 | 1.76× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,277.5 | 3,566.2 | 1.76× faster |
| integer operator.negative | 1,024 elements, int64 | 566.6 | 321.7 | 1.76× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 564,362.0 | 320,259.4 | 1.76× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 341.6 | 193.8 | 1.76× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,344.9 | 3,032.0 | 1.76× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,366.0 | 774.5 | 1.76× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,448.4 | 242,830.7 | 1.76× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,241,104.0 | 1,834,983.6 | 1.77× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 7,818.9 | 4,421.6 | 1.77× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,152.5 | 651.5 | 1.77× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 432,012.3 | 244,129.1 | 1.77× faster |
| hypot | 3 elements | 378.3 | 213.8 | 1.77× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,564.6 | 883.9 | 1.77× faster |
| Output reuse: 2D maximum with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 429,708.2 | 242,713.6 | 1.77× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,552.9 | 3,135.9 | 1.77× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 432,251.9 | 243,935.7 | 1.77× faster |
| integer operator.subtract | 1,024 elements, int64 | 726.1 | 409.5 | 1.77× faster |
| arange: float dtype | 10,000 elements | 5,485.7 | 3,092.6 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,926.7 | 1,648.0 | 1.78× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,296,116.1 | 1,855,101.4 | 1.78× faster |
| arcsinh | 3 elements | 411.6 | 231.5 | 1.78× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,180.9 | 4,600.5 | 1.78× faster |
| Arguments: argsort axis | 512 × 3, float64 | 27,337.9 | 15,356.1 | 1.78× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 540.4 | 303.3 | 1.78× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,306,557.3 | 1,854,434.0 | 1.78× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 976,920.4 | 547,357.2 | 1.78× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 4,843.8 | 2,710.9 | 1.79× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.1 | 693.1 | 1.79× faster |
| argmin | 1,024 elements | 1,156.1 | 646.3 | 1.79× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,313,613.0 | 733,647.7 | 1.79× faster |
| where(condition): 2d | 512 × 2 | 5,488.1 | 3,064.6 | 1.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,472.4 | 820.5 | 1.79× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,355.0 | 755.0 | 1.79× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,643.8 | 2,030.0 | 1.79× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,114.7 | 1,178.1 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,425.7 | 3,021.4 | 1.80× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,156.5 | 11,223.2 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 378.1 | 210.4 | 1.80× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 724,513.3 | 402,933.3 | 1.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 353,603.5 | 196,609.3 | 1.80× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,487.6 | 3,047.8 | 1.80× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,111.2 | 616.6 | 1.80× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,309.7 | 4,051.4 | 1.80× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,363.3 | 2,972.2 | 1.80× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,772.8 | 4,306.2 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 489.2 | 270.7 | 1.81× faster |
| integer operator.add | 1,024 elements, int64 | 737.6 | 407.9 | 1.81× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,499.7 | 3,041.1 | 1.81× faster |
| size | 1,024 elements | 222.7 | 123.1 | 1.81× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,248.4 | 22,237.6 | 1.81× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 352,969.9 | 194,867.9 | 1.81× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 | 40,424.4 | 22,295.4 | 1.81× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,119.2 | 617.0 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 468.5 | 258.2 | 1.81× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,054.9 | 1,683.0 | 1.82× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 332,748.1 | 183,235.6 | 1.82× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,430.6 | 2,989.7 | 1.82× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,052.8 | 1,680.2 | 1.82× faster |
| size | 3 elements | 223.7 | 123.0 | 1.82× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.2 | 603.7 | 1.82× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 355,075.1 | 194,801.5 | 1.82× faster |
| sinh | 3 elements | 412.3 | 226.2 | 1.82× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,175.6 | 3,935.3 | 1.82× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,081.0 | 592.8 | 1.82× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,005.4 | 1,099.4 | 1.82× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 737,189.7 | 403,921.7 | 1.83× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,349.4 | 2,930.1 | 1.83× faster |
| ptp | 1,024 elements | 2,486.4 | 1,361.1 | 1.83× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,652.7 | 3,087.0 | 1.83× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 334.6 | 182.5 | 1.83× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 382,437.4 | 208,552.6 | 1.83× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,412.1 | 1,860.4 | 1.83× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,030.1 | 2,196.3 | 1.83× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 15,001.9 | 8,174.3 | 1.84× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 382,922.2 | 208,637.4 | 1.84× faster |
| Output reuse: 2D subtract with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 353,548.1 | 192,613.9 | 1.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,917.0 | 2,131.1 | 1.84× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,422.8 | 193,322.6 | 1.84× faster |
| Output reuse: ceil **Below 2.0×** | 8 × 3, float64 | 329.2 | 179.0 | 1.84× faster |
| arange: float stop | 576 elements | 793.7 | 431.6 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,962.4 | 1,610.7 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,111.0 | 1,147.1 | 1.84× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,060.0 | 2,205.9 | 1.84× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,279.4 | 695.0 | 1.84× faster |
| random.rand | 1,024 elements | 6,273.3 | 3,407.1 | 1.84× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 314,746.6 | 170,880.7 | 1.84× faster |
| empty | 1,024 elements | 219.7 | 119.2 | 1.84× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.8 | 603.1 | 1.85× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,208.4 | 192,430.5 | 1.85× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 354,283.3 | 191,890.4 | 1.85× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,468.1 | 4,044.8 | 1.85× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 732.0 | 396.5 | 1.85× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,203.9 | 8,234.4 | 1.85× faster |
| sin out **Below 2.0×** | 8 elements | 426.4 | 230.9 | 1.85× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,347.4 | 192,402.3 | 1.85× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,331.8 | 1,262.5 | 1.85× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,510.9 | 2,981.8 | 1.85× faster |
| expm1 | 3 elements | 386.1 | 208.8 | 1.85× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,023.9 | 1,635.1 | 1.85× faster |
| frombuffer.writable | 3 elements | 243.6 | 131.6 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,477.6 | 2,959.0 | 1.85× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,346.3 | 1,807.5 | 1.85× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.7 | 655.0 | 1.85× faster |
| Contour: column slice add | 40 × 2, float64 | 931.5 | 502.6 | 1.85× faster |
| log1p | 3 elements | 387.6 | 208.8 | 1.86× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 383,280.7 | 206,501.3 | 1.86× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,763.9 | 2,026.1 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,132.2 | 1,685.2 | 1.86× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 384,067.8 | 206,609.3 | 1.86× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.9 | 655.7 | 1.86× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,179.9 | 1,709.5 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 8 × 3, float64 | 330.0 | 177.3 | 1.86× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,485.7 | 4,018.8 | 1.86× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.5 | 587.9 | 1.86× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 300,672.7 | 161,200.9 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,633.0 | 875.4 | 1.87× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 316.9 | 169.9 | 1.87× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,703.3 | 3,055.7 | 1.87× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,507.6 | 4,020.1 | 1.87× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,491.6 | 4,010.7 | 1.87× faster |
| Array method: readonly_view | 1,024 elements | 251.4 | 134.4 | 1.87× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,236.7 | 660.5 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 246.9 | 131.9 | 1.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 738.5 | 393.9 | 1.87× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 266,055.9 | 141,820.7 | 1.88× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,540.9 | 2,952.8 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,465.1 | 780.4 | 1.88× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,638.0 | 4,068.4 | 1.88× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 341,588.5 | 181,726.2 | 1.88× faster |
| log2 | 3 elements | 384.4 | 204.4 | 1.88× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 260,558.9 | 138,474.2 | 1.88× faster |
| arcsin | 3 elements | 383.5 | 203.8 | 1.88× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,402.7 | 2,869.9 | 1.88× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,448.1 | 2,890.6 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,120.7 | 594.5 | 1.89× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 930.0 | 493.3 | 1.89× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 259,953.4 | 137,837.0 | 1.89× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,853.3 | 2,040.6 | 1.89× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 340,947.1 | 180,458.6 | 1.89× faster |
| Contour: readonly view | 12 × 2, float64 | 257.3 | 136.0 | 1.89× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,386.6 | 2,314.1 | 1.90× faster |
| log10 | 3 elements | 392.4 | 206.9 | 1.90× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,050,409.8 | 553,839.2 | 1.90× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,509.4 | 795.6 | 1.90× faster |
| invert | 1,024 elements | 589.5 | 310.7 | 1.90× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.8 | 692.1 | 1.90× faster |
| vecdot | 1,024 elements | 835.9 | 440.3 | 1.90× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.2 | 173.7 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 959.1 | 504.6 | 1.90× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,356,039.4 | 713,293.4 | 1.90× faster |
| Array method: readonly_view | 3 elements | 251.1 | 132.0 | 1.90× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 555.0 | 291.5 | 1.90× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,357.7 | 2,286.6 | 1.91× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 7, float64 | 314,390.2 | 164,956.3 | 1.91× faster |
| Output reuse: nansum along axis 1 **Below 2.0×** | 512 × 64, float64, finite/NaN | 43,230.2 | 22,681.1 | 1.91× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,882.1 | 2,036.5 | 1.91× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 162,455.8 | 85,168.7 | 1.91× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,360.0 | 2,282.6 | 1.91× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,407.5 | 3,877.3 | 1.91× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,912.9 | 2,047.6 | 1.91× faster |
| Output reuse: positive **Below 2.0×** | 8 × 3, float64 | 329.5 | 172.3 | 1.91× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,380.6 | 2,290.2 | 1.91× faster |
| Contour: readonly view | 100 × 2, float64 | 260.5 | 135.9 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,069.3 | 557.6 | 1.92× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,341.9 | 1,742.4 | 1.92× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,963.9 | 2,065.0 | 1.92× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,821.9 | 3,551.8 | 1.92× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,889.8 | 2,022.6 | 1.92× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 130,239.3 | 67,679.7 | 1.92× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,488.0 | 773.0 | 1.93× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 556.3 | 288.9 | 1.93× faster |
| arctan | 3 elements | 383.0 | 198.9 | 1.93× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 955.0 | 495.8 | 1.93× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,591.7 | 2,383.5 | 1.93× faster |
| fabs | 3 elements | 370.9 | 192.4 | 1.93× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,262.9 | 655.3 | 1.93× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,387.8 | 2,276.1 | 1.93× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,494.0 | 1,293.7 | 1.93× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 130,165.7 | 67,507.0 | 1.93× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,285.7 | 2,222.5 | 1.93× faster |
| bitwise xor | 1,024 elements | 661.6 | 343.0 | 1.93× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 543.8 | 281.9 | 1.93× faster |
| array equiv | 1,024 elements | 2,010.4 | 1,041.5 | 1.93× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,074.0 | 66,773.3 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,330.7 | 2,237.5 | 1.94× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 565.4 | 292.1 | 1.94× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 558.9 | 288.5 | 1.94× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,864.7 | 67,016.7 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 1,112.9 | 574.3 | 1.94× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,880.1 | 3,549.1 | 1.94× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,296.0 | 1,700.1 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 1,114.9 | 574.6 | 1.94× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,471.3 | 2,303.6 | 1.94× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,362.8 | 1,732.4 | 1.94× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,819.3 | 3,512.9 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,337.3 | 2,233.2 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,574.0 | 2,354.6 | 1.94× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,633.4 | 139,186.8 | 1.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,589.0 | 817.1 | 1.94× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,457.7 | 2,291.9 | 1.95× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 4,858.8 | 2,498.0 | 1.95× faster |
| integer operator.positive | 1,024 elements, int64 | 603.3 | 310.1 | 1.95× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,562.7 | 2,345.0 | 1.95× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,982.6 | 139,266.9 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,748.3 | 2,440.2 | 1.95× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,908.1 | 139,146.1 | 1.95× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,951.8 | 139,142.5 | 1.95× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 304,414.4 | 156,279.2 | 1.95× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,598.2 | 139,419.2 | 1.95× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 742.5 | 381.1 | 1.95× faster |
| ravel multi index | 1,024 elements | 5,712.2 | 2,931.3 | 1.95× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,207.3 | 619.4 | 1.95× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,099.4 | 139,068.1 | 1.95× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,804.9 | 1,950.1 | 1.95× faster |
| arange: integer step | 576 elements | 650.4 | 333.2 | 1.95× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 946.1 | 484.7 | 1.95× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 303,592.6 | 155,462.2 | 1.95× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,482.9 | 2,294.8 | 1.95× faster |
| negative | 1,024 elements | 601.6 | 307.9 | 1.95× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,278.9 | 654.5 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,614.9 | 2,361.6 | 1.95× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,219.0 | 623.7 | 1.95× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,400.3 | 9,414.7 | 1.95× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,411.2 | 2,767.9 | 1.95× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,335.0 | 2,217.4 | 1.95× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 445.3 | 227.7 | 1.96× faster |
| bincount | 3 elements | 371.2 | 189.9 | 1.96× faster |
| Contour: readonly view | 1,000 × 2, float64 | 266.1 | 135.8 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,285.1 | 655.8 | 1.96× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 548.2 | 279.7 | 1.96× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,556.9 | 2,324.8 | 1.96× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,451.5 | 2,780.3 | 1.96× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,432,931.7 | 729,739.7 | 1.96× faster |
| Contour: readonly view | 36 × 2, float64 | 267.3 | 136.1 | 1.96× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,883.7 | 3,504.9 | 1.96× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,341.5 | 2,209.9 | 1.96× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 4,908.7 | 2,497.3 | 1.97× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,055.7 | 2,063.2 | 1.97× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,686.8 | 1,875.3 | 1.97× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,891.1 | 3,503.1 | 1.97× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,883.9 | 95,463.2 | 1.97× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,100,573.6 | 1,066,551.0 | 1.97× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,921.5 | 3,512.3 | 1.97× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 305,490.4 | 155,018.4 | 1.97× faster |
| absolute | 1,024 elements | 606.6 | 307.7 | 1.97× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,355.0 | 2,208.2 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,653.0 | 2,357.1 | 1.97× faster |
| exp | 3 elements | 383.2 | 194.1 | 1.97× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 960.3 | 486.1 | 1.98× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,424.8 | 5,782.4 | 1.98× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,368.6 | 2,210.0 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,358.4 | 2,204.6 | 1.98× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,488.0 | 95,337.4 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,355.3 | 2,202.5 | 1.98× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,188.6 | 601.0 | 1.98× faster |
| Output reuse: concatenate **Below 2.0×** | 8 × 3, float64 | 746.2 | 377.2 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,508.0 | 761.8 | 1.98× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,840.8 | 1,939.1 | 1.98× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,719.1 | 1,877.7 | 1.98× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 3,603.0 | 1,818.9 | 1.98× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.5 | 165.3 | 1.98× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 168,885.9 | 85,247.0 | 1.98× faster |
| Output reuse: isinf **Below 2.0×** | 8 × 3, float64 | 337.0 | 170.1 | 1.98× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,562.6 | 1,797.7 | 1.98× faster |
| Output reuse: fabs **Below 2.0×** | 8 × 3, float64 | 340.9 | 172.0 | 1.98× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 3,824.5 | 1,929.2 | 1.98× faster |
| 2D logical and with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 935.4 | 471.7 | 1.98× faster |
| Output reuse: 2D minimum with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,828.6 | 3,947.4 | 1.98× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,308.7 | 659.9 | 1.98× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/int64, contiguous | 1,106.7 | 558.0 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,236.2 | 623.3 | 1.98× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 4,862.6 | 2,451.3 | 1.98× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 309,280.6 | 155,824.8 | 1.98× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,583.5 | 1,804.2 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 297.0 | 149.5 | 1.99× faster |
| log | 3 elements | 388.4 | 195.4 | 1.99× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,956.8 | 2,995.5 | 1.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,675.6 | 2,350.0 | 1.99× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 867,093.8 | 435,766.8 | 1.99× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 520.9 | 261.7 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,452.1 | 2,234.0 | 1.99× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,609.1 | 1,808.0 | 2.00× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 916.7 | 459.0 | 2.00× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,818.0 | 3,911.9 | 2.00× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,984.5 | 2,991.3 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,187.4 | 593.0 | 2.00× faster |
| integer mod | 3 elements, int64 | 383.4 | 191.4 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 438.5 | 218.9 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,441.7 | 1,717.8 | 2.00× faster |
| floor divide | 3 elements | 390.9 | 195.1 | 2.00× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,427,783.9 | 712,489.3 | 2.00× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,661.6 | 1,328.0 | 2.00× faster |
| integer remainder | 3 elements, int64 | 383.7 | 191.3 | 2.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,377.4 | 2,182.2 | 2.01× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.9 | 160.5 | 2.01× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,552.1 | 2,268.5 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,870.2 | 1,927.6 | 2.01× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,496.7 | 1,242.6 | 2.01× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,127,196.2 | 1,058,657.0 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 296,187.5 | 147,283.5 | 2.01× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 46,028.6 | 22,876.9 | 2.01× faster |
| copysign | 3 elements | 404.3 | 200.9 | 2.01× faster |
| Output reuse: assign int to bool | 576 elements | 461.9 | 229.3 | 2.01× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,675.1 | 1,327.7 | 2.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,035.6 | 3,491.8 | 2.01× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 295,441.0 | 146,600.7 | 2.02× faster |
| integer floor divide | 3 elements, int64 | 384.0 | 190.5 | 2.02× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,032.1 | 1,999.8 | 2.02× faster |
| Contour: fill rows | 40 × 2, float64 | 680.7 | 337.5 | 2.02× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 390.6 | 193.4 | 2.02× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.4 | 166.4 | 2.02× faster |
| mod | 3 elements | 388.9 | 192.3 | 2.02× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,038.3 | 1,995.8 | 2.02× faster |
| mean: empty rows | 10,000 elements | 13,865.7 | 6,850.1 | 2.02× faster |
| remainder | 3 elements | 389.1 | 192.2 | 2.02× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,237.2 | 1,597.3 | 2.03× faster |
| 2D vector unary plus | pre-existing rows | 354.3 | 174.8 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,368.3 | 2,648.6 | 2.03× faster |
| Output reuse: sign | 8 × 3, float64 | 347.1 | 171.2 | 2.03× faster |
| frombuffer | 1,024 elements | 252.8 | 124.7 | 2.03× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,901.0 | 86,232.3 | 2.03× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,905.1 | 86,229.9 | 2.03× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,181.8 | 86,330.5 | 2.03× faster |
| Output reuse: sqrt | 8 × 3, float64 | 333.7 | 164.4 | 2.03× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,063.0 | 86,260.1 | 2.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 917.6 | 451.9 | 2.03× faster |
| Array method: max | 3 elements | 516.6 | 254.3 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,875.0 | 1,907.5 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,210.9 | 2,072.3 | 2.03× faster |
| Output reuse: assign bool to bool | 576 elements | 459.9 | 226.2 | 2.03× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 918.1 | 451.4 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,688.5 | 1,813.3 | 2.03× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,881.7 | 1,908.3 | 2.03× faster |
| Array method: min | 3 elements | 517.1 | 254.2 | 2.03× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,278.6 | 1,611.0 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 910.9 | 447.6 | 2.04× faster |
| Output reuse: invert | 8 × 3, int64 | 319.3 | 156.8 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 920.4 | 451.9 | 2.04× faster |
| bitwise or | 1,024 elements | 701.3 | 344.3 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 907.2 | 445.3 | 2.04× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,309.7 | 1,624.3 | 2.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,738.8 | 233,486.2 | 2.04× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 475,632.8 | 233,415.9 | 2.04× faster |
| frombuffer | 3 elements | 254.5 | 124.7 | 2.04× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,015.4 | 1,967.5 | 2.04× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 136,103.6 | 66,676.3 | 2.04× faster |
| arange: fractional step | 576 elements | 817.4 | 400.3 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.2 | 2,070.9 | 2.04× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,834.5 | 1,875.4 | 2.04× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 136,924.0 | 66,933.4 | 2.05× faster |
| integer operator.invert | 1,024 elements, int64 | 606.3 | 296.3 | 2.05× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,353.5 | 1,638.8 | 2.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,932.4 | 944.2 | 2.05× faster |
| integer operator.positive | 3 elements, int64 | 348.3 | 170.1 | 2.05× faster |
| multiply | 1,024 elements | 715.0 | 349.1 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,433.4 | 2,652.8 | 2.05× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,058.2 | 1,980.9 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 926.6 | 452.2 | 2.05× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,275.3 | 622.3 | 2.05× faster |
| empty like | 3 elements | 286.3 | 139.6 | 2.05× faster |
| rint | 3 elements | 365.9 | 178.4 | 2.05× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,940.2 | 2,406.3 | 2.05× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,834.3 | 1,867.2 | 2.05× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.3 | 166.2 | 2.05× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 670.9 | 326.5 | 2.05× faster |
| Arguments: take clip | 8 × 3, float64 | 963.5 | 468.9 | 2.05× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 930.6 | 452.9 | 2.05× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,372.3 | 1,641.2 | 2.05× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,853.1 | 1,875.1 | 2.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 137,559.4 | 66,914.6 | 2.06× faster |
| prod | 1,024 elements | 2,349.2 | 1,142.7 | 2.06× faster |
| integer true divide | 1,024 elements, int64 | 2,372.7 | 1,153.6 | 2.06× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,311.9 | 1,610.2 | 2.06× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,935.4 | 1,913.3 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,935.9 | 1,913.5 | 2.06× faster |
| column stack | 3 elements | 1,599.5 | 777.3 | 2.06× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,954.0 | 1,921.4 | 2.06× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,134.1 | 1,522.6 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 931.9 | 452.6 | 2.06× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,885.5 | 1,886.8 | 2.06× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,648.9 | 1,771.7 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 928.5 | 450.8 | 2.06× faster |
| integer divide | 1,024 elements, int64 | 2,378.7 | 1,153.9 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 955.5 | 463.2 | 2.06× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 137,782.3 | 66,774.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,340.8 | 1,618.7 | 2.06× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.7 | 227.0 | 2.06× faster |
| arange: descending float | 576 elements | 825.4 | 399.8 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,732.9 | 1,807.3 | 2.07× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,013.6 | 1,942.7 | 2.07× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,981.9 | 2,410.4 | 2.07× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,378.4 | 666.5 | 2.07× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,815.2 | 1,844.7 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.1 | 162.0 | 2.07× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,407,154.2 | 1,162,147.0 | 2.07× faster |
| abs | 1,024 elements | 637.7 | 307.7 | 2.07× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,977.0 | 2,401.3 | 2.07× faster |
| cumprod | 1,024 elements | 5,176.7 | 2,495.9 | 2.07× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,053.8 | 507.5 | 2.08× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,029.7 | 1,940.3 | 2.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,292.1 | 622.2 | 2.08× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,130.3 | 222,972.7 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,186.8 | 2,493.4 | 2.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 978.4 | 470.3 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 461.2 | 221.4 | 2.08× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,516.2 | 1,687.8 | 2.08× faster |
| 3D vector unary plus | pre-existing rows | 354.8 | 170.3 | 2.08× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,067.1 | 3,390.6 | 2.08× faster |
| Array method: flatten | 3 elements | 247.7 | 118.8 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,184.4 | 2,486.1 | 2.09× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,499.2 | 1,677.8 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,520.0 | 728.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,148.0 | 2,464.5 | 2.09× faster |
| ndim | 3 elements | 181.0 | 86.6 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,177.6 | 2,474.5 | 2.09× faster |
| unravel index | 3 elements | 834.8 | 398.8 | 2.09× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,452.5 | 1,649.3 | 2.09× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 617.1 | 294.6 | 2.09× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,056.8 | 3,843.1 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,115.5 | 531.9 | 2.10× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 952.9 | 454.2 | 2.10× faster |
| Output reuse: remainder | 8 × 3, float64 | 719.9 | 343.0 | 2.10× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 966.9 | 460.4 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,034.6 | 1,444.7 | 2.10× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,301.7 | 2,999.1 | 2.10× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,314.6 | 625.5 | 2.10× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,304.0 | 3,475.0 | 2.10× faster |
| squared length | 128 values, packed bool | 255.5 | 121.5 | 2.10× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,857.7 | 1,828.7 | 2.11× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,126.4 | 2,901.5 | 2.11× faster |
| integer positive | 1,024 elements, int64 | 608.2 | 288.0 | 2.11× faster |
| sqrt out | 8 elements | 370.1 | 175.2 | 2.11× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 953.8 | 451.5 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,279.0 | 2,496.7 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,120.3 | 529.2 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,117.9 | 528.1 | 2.12× faster |
| Output reuse: negative | 8 × 3, float64 | 332.0 | 156.8 | 2.12× faster |
| ndim | 1,024 elements | 182.5 | 86.2 | 2.12× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 429,071.8 | 202,270.4 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,334.4 | 2,042.7 | 2.12× faster |
| add | 1,024 elements | 747.5 | 352.1 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 954.0 | 449.4 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.3 | 517.8 | 2.12× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 977.3 | 459.5 | 2.13× faster |
| Arguments: full array fill | 8 × 3, float64 | 644.2 | 302.7 | 2.13× faster |
| Array method: copy | 3 elements | 241.5 | 113.5 | 2.13× faster |
| Arguments: interp boundaries | 8 elements | 1,362.2 | 639.3 | 2.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 431,837.4 | 202,447.1 | 2.13× faster |
| signbit | 3 elements | 378.8 | 177.5 | 2.13× faster |
| isinf | 3 elements | 390.7 | 183.2 | 2.13× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,104.1 | 2,859.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,073.9 | 502.8 | 2.14× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,018.5 | 1,412.8 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 922.1 | 431.3 | 2.14× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 669.6 | 313.1 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 936.6 | 437.0 | 2.14× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,690.3 | 15,714.9 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,352.7 | 2,029.5 | 2.14× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,636.5 | 26,839.8 | 2.15× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,450.3 | 1,140.9 | 2.15× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 436.6 | 203.2 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,069.3 | 497.4 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,135.7 | 2,851.0 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 456.3 | 211.9 | 2.15× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,462.2 | 1,606.5 | 2.16× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,270.5 | 1,516.9 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 904.3 | 419.3 | 2.16× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,120.6 | 982.8 | 2.16× faster |
| vstack | 1,024 elements | 2,403.3 | 1,113.4 | 2.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 920.1 | 426.1 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,042.1 | 482.5 | 2.16× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,455.4 | 1,599.6 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,130.9 | 523.4 | 2.16× faster |
| Array protocol: unpickle | 3 int64 elements | 2,709.3 | 1,251.1 | 2.17× faster |
| cos | 3 elements | 341.9 | 157.7 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,086.6 | 500.3 | 2.17× faster |
| fmin | 3 elements | 446.4 | 205.5 | 2.17× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,805.4 | 830.7 | 2.17× faster |
| Output reuse: positive | 512 × 3, float64 | 955.7 | 439.2 | 2.18× faster |
| trunc | 3 elements | 381.1 | 174.9 | 2.18× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 913.9 | 419.2 | 2.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,682.9 | 2,146.8 | 2.18× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,025.7 | 927.1 | 2.18× faster |
| isnan | 3 elements | 386.5 | 176.8 | 2.19× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,432.2 | 16,660.1 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 907.3 | 414.7 | 2.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,610.5 | 1,650.1 | 2.19× faster |
| operator.xor | 1,024 elements | 723.5 | 330.3 | 2.19× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,138.4 | 3,714.0 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 920.7 | 420.1 | 2.19× faster |
| copysign | 1,024 elements | 1,296.1 | 591.2 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 589.2 | 268.5 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 902.1 | 411.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 589.1 | 268.3 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 945.0 | 430.4 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,015.7 | 461.8 | 2.20× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,837.3 | 5,382.1 | 2.20× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,682.1 | 1,672.8 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 924.4 | 419.6 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 947.5 | 429.4 | 2.21× faster |
| fromiter | 3 elements | 540.0 | 244.7 | 2.21× faster |
| dot | 1,024 elements | 640.4 | 289.6 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,021.5 | 461.7 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 916.8 | 413.9 | 2.21× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,679.7 | 3,467.1 | 2.21× faster |
| integer positive | 3 elements, int64 | 329.1 | 148.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,442.8 | 651.2 | 2.22× faster |
| Output reuse: add | 512 × 3, float64 | 904.7 | 408.2 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,083.9 | 489.1 | 2.22× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,826.5 | 824.0 | 2.22× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,919.1 | 6,730.4 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,149.6 | 518.4 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 933.1 | 420.7 | 2.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,629.1 | 3,437.1 | 2.22× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 665.5 | 299.8 | 2.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,581.0 | 3,414.3 | 2.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,856.5 | 2,187.0 | 2.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,639.0 | 3,439.6 | 2.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,594.3 | 3,415.9 | 2.22× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,112,341.0 | 949,610.8 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,163.5 | 522.9 | 2.23× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,722.7 | 10,210.4 | 2.23× faster |
| Output reuse: subtract | 512 × 3, float64 | 910.0 | 408.8 | 2.23× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,988.0 | 8,080.8 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,830.9 | 2,170.1 | 2.23× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,591.3 | 84,661.4 | 2.23× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 188,479.5 | 84,576.3 | 2.23× faster |
| sin | 3 elements | 349.7 | 156.9 | 2.23× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,586.2 | 1,607.7 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 918.6 | 411.6 | 2.23× faster |
| arccos | 3 elements | 337.5 | 151.1 | 2.23× faster |
| Array method: flatten | 1,024 elements | 422.9 | 189.3 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,148.5 | 513.6 | 2.24× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,631.1 | 1,622.5 | 2.24× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,865.2 | 10,200.8 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,558.0 | 694.5 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,034.6 | 461.2 | 2.24× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,125.2 | 1,392.8 | 2.24× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 947.2 | 422.0 | 2.24× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,515.5 | 10,026.7 | 2.25× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,109.2 | 939.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 920.9 | 409.9 | 2.25× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,537.2 | 9,131.9 | 2.25× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,548.0 | 9,136.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 919.6 | 408.4 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 922.1 | 409.2 | 2.25× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 782,239.2 | 347,103.2 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 406.8 | 180.4 | 2.25× faster |
| positive | 3 elements | 335.5 | 148.8 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,024.3 | 454.2 | 2.26× faster |
| reshape | 1,024 elements | 623.9 | 276.6 | 2.26× faster |
| random.uniform | 1,024 elements | 7,962.0 | 3,530.1 | 2.26× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,351.4 | 598.9 | 2.26× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,082.6 | 922.9 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 924.6 | 409.5 | 2.26× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,789.3 | 64,559.0 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,904.8 | 2,171.1 | 2.26× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 27,895.3 | 12,345.7 | 2.26× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 809.8 | 358.1 | 2.26× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 2,030.0 | 897.1 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 933.6 | 412.5 | 2.26× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,458.8 | 1,528.2 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 915.3 | 404.1 | 2.27× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,494.0 | 23,172.0 | 2.27× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 929.9 | 410.4 | 2.27× faster |
| all | 1,024 elements | 1,967.1 | 868.0 | 2.27× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,538.0 | 9,058.8 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 947.7 | 417.5 | 2.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,034.1 | 455.4 | 2.27× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,641.9 | 9,966.4 | 2.27× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,677.9 | 23,184.0 | 2.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 146,045.0 | 64,256.7 | 2.27× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,840.7 | 68,094.0 | 2.27× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,193.9 | 6,679.4 | 2.27× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,625.9 | 9,067.0 | 2.27× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,346.0 | 1,030.9 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 355.9 | 156.4 | 2.28× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,676.7 | 67,923.0 | 2.28× faster |
| count nonzero | 128 values, packed bool | 253.4 | 111.3 | 2.28× faster |
| arange: float dtype | 576 elements | 766.4 | 336.5 | 2.28× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,572.1 | 67,862.1 | 2.28× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,606.0 | 23,083.0 | 2.28× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,651.0 | 23,073.7 | 2.28× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 669.5 | 293.3 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 957.8 | 419.1 | 2.29× faster |
| Output reuse: add | 1,024 elements, packed float64 | 785.9 | 343.8 | 2.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 154,842.0 | 67,706.3 | 2.29× faster |
| flatnonzero | 3 elements | 888.1 | 388.2 | 2.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,795.1 | 784.3 | 2.29× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,052.1 | 896.6 | 2.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 154,668.6 | 67,547.7 | 2.29× faster |
| tan | 3 elements | 372.0 | 162.3 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 949.4 | 414.1 | 2.29× faster |
| Arguments: fromiter count | 8 Python integers | 682.9 | 297.8 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,465.8 | 2,382.2 | 2.29× faster |
| fmax | 3 elements | 468.6 | 204.2 | 2.29× faster |
| array | 3 elements | 319.3 | 139.1 | 2.30× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 187,387.5 | 81,621.7 | 2.30× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,051.3 | 34,375.4 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,156.2 | 502.7 | 2.30× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 189,110.7 | 81,978.5 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,546.0 | 670.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.6 | 2,040.4 | 2.31× faster |
| arange | 1,024 elements | 658.1 | 285.0 | 2.31× faster |
| subtract | 1,024 elements | 808.2 | 349.9 | 2.31× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,812.7 | 2,945.2 | 2.31× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,544.9 | 6,718.0 | 2.31× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,800.6 | 2,936.1 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 644.0 | 277.8 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 959.3 | 413.5 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 644.2 | 277.6 | 2.32× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,995.4 | 1,290.7 | 2.32× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,938,778.4 | 2,125,333.4 | 2.32× faster |
| operator.floordiv | 3 elements | 415.9 | 178.7 | 2.33× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,658.7 | 2,859.1 | 2.33× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,623.4 | 6,696.6 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 582.5 | 249.4 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,139.7 | 487.6 | 2.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 952.2 | 407.4 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,162.3 | 496.7 | 2.34× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,969.3 | 3,404.3 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,374.9 | 1,441.0 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 150,238.6 | 64,136.6 | 2.34× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,118.5 | 904.1 | 2.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,092.7 | 465.6 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,113.2 | 474.3 | 2.35× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 957.3 | 407.9 | 2.35× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,293.4 | 3,529.0 | 2.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,025.3 | 11,073.1 | 2.35× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 2,678.6 | 1,139.3 | 2.35× faster |
| diag | 3 elements | 1,000.1 | 425.2 | 2.35× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,644.1 | 698.9 | 2.35× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,083.4 | 460.3 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,152.7 | 489.4 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,136.2 | 482.2 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,712.5 | 1,575.0 | 2.36× faster |
| repeat | 3 elements | 869.7 | 368.9 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,180.9 | 500.4 | 2.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,623.7 | 687.7 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,014.7 | 429.4 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,844.6 | 2,049.7 | 2.36× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,073.6 | 2,569.3 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,163.1 | 491.9 | 2.36× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,153.7 | 910.6 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,407.1 | 2,285.3 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,020.1 | 430.4 | 2.37× faster |
| transpose | 1 × 3 | 365.2 | 154.1 | 2.37× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,368.1 | 2,686.0 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,092.2 | 460.7 | 2.37× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,107.1 | 886.5 | 2.38× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,952.0 | 3,341.2 | 2.38× faster |
| atleast 1d | 1,024 elements | 244.3 | 102.6 | 2.38× faster |
| atleast 1d | 3 elements | 244.3 | 102.5 | 2.38× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,037.1 | 1,274.2 | 2.38× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,974.0 | 1,247.3 | 2.38× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,247,438.8 | 4,296,280.4 | 2.39× faster |
| true divide | 3 elements | 357.7 | 149.9 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,280.9 | 2,212.9 | 2.39× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 904.3 | 378.9 | 2.39× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,940.7 | 3,743.9 | 2.39× faster |
| divide | 3 elements | 357.3 | 149.6 | 2.39× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 628,393.6 | 263,063.3 | 2.39× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,531.8 | 8,594.7 | 2.39× faster |
| fmin.different | 3 elements | 405.2 | 169.6 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,101.8 | 461.1 | 2.39× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,984.8 | 3,758.2 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,344.2 | 1,398.8 | 2.39× faster |
| Arguments: diag offset | 512 × 3, float64 | 867.2 | 362.4 | 2.39× faster |
| Array method: copy | 1,024 elements | 419.3 | 175.0 | 2.40× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,935.4 | 3,728.4 | 2.40× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,893.2 | 3,710.4 | 2.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,511.7 | 1,047.1 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,094.4 | 455.8 | 2.40× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 535,206.9 | 222,799.7 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,192.2 | 496.3 | 2.40× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 628,839.8 | 261,719.8 | 2.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,483.4 | 1,033.3 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 931.1 | 387.4 | 2.40× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 2,749.8 | 1,143.8 | 2.40× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 535,415.6 | 222,649.1 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,143.3 | 474.9 | 2.41× faster |
| empty like | 1,024 elements | 345.5 | 143.5 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,033.6 | 429.1 | 2.41× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,965.6 | 3,718.8 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,132.9 | 469.8 | 2.41× faster |
| where(condition): 1d | 512 elements | 1,469.1 | 609.2 | 2.41× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,035.6 | 1,258.2 | 2.41× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,488.4 | 3,514.7 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,270.0 | 2,181.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,026.7 | 424.8 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 912.1 | 377.1 | 2.42× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,084.1 | 448.2 | 2.42× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,080.5 | 446.6 | 2.42× faster |
| transpose | 16 × 64 | 368.7 | 152.4 | 2.42× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,048.6 | 846.5 | 2.42× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 634,420.3 | 262,075.0 | 2.42× faster |
| Arguments: searchsorted right | 512 elements | 950.3 | 391.9 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 933.5 | 384.9 | 2.43× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 536,444.0 | 221,154.7 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 918.5 | 378.5 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,101.6 | 453.8 | 2.43× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 624,572.1 | 257,229.9 | 2.43× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 536,079.1 | 220,783.5 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 940.9 | 387.4 | 2.43× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,187.1 | 900.4 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 723.5 | 297.8 | 2.43× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,774.4 | 5,256.5 | 2.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,550.8 | 10,512.6 | 2.43× faster |
| result type | 3 elements | 183.4 | 75.4 | 2.43× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,211.3 | 498.1 | 2.43× faster |
| operator.divmod | 3 elements | 954.4 | 392.5 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.5 | 491.1 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 926.6 | 380.3 | 2.44× faster |
| Arguments: diag offset | 8 × 3, float64 | 843.7 | 346.3 | 2.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 919.3 | 377.3 | 2.44× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,566.6 | 642.7 | 2.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,720.5 | 10,549.1 | 2.44× faster |
| result type | 1,024 elements | 183.4 | 75.2 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,109.2 | 454.6 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,162.6 | 476.3 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,035.7 | 424.1 | 2.44× faster |
| atleast 2d | 3 elements | 472.7 | 193.5 | 2.44× faster |
| squared length | 1,024 elements | 665.1 | 272.2 | 2.44× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,565.9 | 8,414.4 | 2.44× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 627,359.9 | 256,676.9 | 2.44× faster |
| integer minimum | 3 elements, int64 | 370.8 | 151.6 | 2.45× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,033.2 | 422.2 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,115.3 | 864.0 | 2.45× faster |
| integer maximum | 3 elements, int64 | 372.1 | 151.8 | 2.45× faster |
| isneginf | 1,024 elements | 1,741.9 | 710.4 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,188.5 | 484.5 | 2.45× faster |
| atleast 2d | 1,024 elements | 474.6 | 193.5 | 2.45× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,021.3 | 416.3 | 2.45× faster |
| add | 3 elements | 369.7 | 150.5 | 2.46× faster |
| subtract | 3 elements | 367.9 | 149.7 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.9 | 462.7 | 2.46× faster |
| logical or | 3 elements | 373.9 | 152.0 | 2.46× faster |
| shape | 3 elements | 205.8 | 83.6 | 2.46× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,331.9 | 2,568.9 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,074.6 | 435.8 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,115.2 | 452.3 | 2.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,579.7 | 1,046.1 | 2.47× faster |
| normalize | 1,024 elements | 2,659.6 | 1,078.2 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,169.3 | 1,690.2 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.9 | 462.3 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,128.7 | 457.3 | 2.47× faster |
| shape | 1,024 elements | 205.0 | 83.0 | 2.47× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,767.2 | 8,816.9 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 949.4 | 384.3 | 2.47× faster |
| integer abs | 3 elements, int64 | 330.8 | 133.8 | 2.47× faster |
| integer absolute | 3 elements, int64 | 331.0 | 133.8 | 2.47× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,038.8 | 419.9 | 2.47× faster |
| argwhere | 1,024 elements | 5,137.3 | 2,076.2 | 2.47× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,340.1 | 2,561.8 | 2.47× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,555.5 | 8,304.5 | 2.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,576.8 | 8,310.6 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,589.7 | 1,045.6 | 2.48× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,042.4 | 420.8 | 2.48× faster |
| sqrt | 3 elements | 327.6 | 132.2 | 2.48× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,633.0 | 3,078.3 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,768.7 | 1,116.5 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 573.1 | 231.0 | 2.48× faster |
| vstack | 3 elements | 1,816.2 | 731.8 | 2.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,149.5 | 462.9 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,211.1 | 1,693.5 | 2.49× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,459.2 | 1,391.0 | 2.49× faster |
| multiply | 3 elements | 372.0 | 149.6 | 2.49× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,581.0 | 4,253.0 | 2.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.1 | 493.0 | 2.49× faster |
| isscalar | 3 elements | 683.3 | 274.3 | 2.49× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 955.4 | 383.5 | 2.49× faster |
| Output reuse: argmin | 8 × 3, float64 | 835.2 | 335.1 | 2.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,927.6 | 1,576.0 | 2.49× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,398,362.6 | 560,807.8 | 2.49× faster |
| logical and | 3 elements | 373.3 | 149.7 | 2.49× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,773.0 | 6,323.0 | 2.49× faster |
| left shift | 3 elements | 368.2 | 147.6 | 2.50× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,498.5 | 1,000.8 | 2.50× faster |
| logical not | 3 elements | 336.0 | 134.5 | 2.50× faster |
| maximum | 3 elements | 381.0 | 152.5 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,181.8 | 472.7 | 2.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,626.3 | 1,050.4 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,037.2 | 414.8 | 2.50× faster |
| isscalar | 1,024 elements | 682.4 | 272.8 | 2.50× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,390.3 | 555.7 | 2.50× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,066.7 | 3,224.3 | 2.50× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 574,235.7 | 229,495.9 | 2.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,803.5 | 1,120.0 | 2.50× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 749,204.2 | 299,299.4 | 2.50× faster |
| invert | 3 elements | 333.6 | 133.2 | 2.50× faster |
| diagonal | 32 × 32 | 605.1 | 241.7 | 2.50× faster |
| diagonal | 1 × 3 | 606.4 | 242.2 | 2.50× faster |
| bitwise invert | 3 elements | 333.6 | 133.2 | 2.50× faster |
| bitwise not | 3 elements | 333.7 | 133.2 | 2.50× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 617.1 | 246.3 | 2.51× faster |
| interp | 3 elements | 822.3 | 327.8 | 2.51× faster |
| divmod | 3 elements | 946.5 | 377.1 | 2.51× faster |
| minimum | 3 elements | 381.0 | 151.7 | 2.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,040.3 | 414.1 | 2.51× faster |
| reshape | 3 elements | 645.9 | 256.5 | 2.52× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,490.2 | 988.7 | 2.52× faster |
| integer negative | 3 elements, int64 | 334.6 | 132.8 | 2.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.5 | 1,803.2 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,072.2 | 425.4 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.7 | 481.5 | 2.52× faster |
| integer add | 3 elements, int64 | 363.4 | 143.9 | 2.53× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,376.3 | 196,053.8 | 2.53× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,933.6 | 1,556.4 | 2.53× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,058.6 | 3,187.8 | 2.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 839.0 | 331.8 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,164.1 | 460.3 | 2.53× faster |
| 2D vector absolute value | pre-existing rows | 343.1 | 135.6 | 2.53× faster |
| integer subtract | 3 elements, int64 | 362.4 | 143.3 | 2.53× faster |
| Arguments: searchsorted right | 8 elements | 903.1 | 356.9 | 2.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,645.7 | 1,045.5 | 2.53× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 573,544.8 | 226,617.0 | 2.53× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,133.3 | 3,213.3 | 2.53× faster |
| sign | 3 elements | 341.6 | 135.0 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,049.8 | 414.6 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,368.4 | 1,330.2 | 2.53× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,969.3 | 1,962.0 | 2.53× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 243,754.1 | 96,209.2 | 2.53× faster |
| interp.unordered | 3 elements | 835.3 | 329.6 | 2.53× faster |
| bitwise and | 3 elements | 363.7 | 143.5 | 2.53× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,335.7 | 526.8 | 2.54× faster |
| bitwise xor | 3 elements | 363.4 | 143.3 | 2.54× faster |
| integer multiply | 3 elements, int64 | 363.6 | 143.2 | 2.54× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,364.2 | 1,324.7 | 2.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,038.3 | 408.8 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,228.7 | 483.7 | 2.54× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,514.4 | 42,708.7 | 2.54× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,979.1 | 1,564.9 | 2.54× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,212.0 | 42,527.4 | 2.54× faster |
| bitwise or | 3 elements | 363.7 | 142.9 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,170.1 | 459.1 | 2.55× faster |
| right shift | 3 elements | 362.7 | 142.3 | 2.55× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,752.6 | 8,533.3 | 2.55× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 935.6 | 366.9 | 2.55× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 575,674.5 | 225,685.4 | 2.55× faster |
| 3D vector absolute value | pre-existing rows | 343.6 | 134.5 | 2.56× faster |
| absolute | 3 elements | 342.7 | 134.1 | 2.56× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,062.2 | 3,153.3 | 2.56× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,392.5 | 544.6 | 2.56× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 241,744.2 | 94,543.3 | 2.56× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,649.9 | 644.9 | 2.56× faster |
| abs | 3 elements | 343.1 | 134.1 | 2.56× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,425.7 | 557.0 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,230.9 | 480.9 | 2.56× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,905.8 | 1,134.5 | 2.56× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 850.6 | 332.0 | 2.56× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,669.5 | 1,432.2 | 2.56× faster |
| integer divmod | 3 elements, int64 | 942.0 | 367.4 | 2.56× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 241,703.4 | 94,192.4 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 645.0 | 251.3 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,353.1 | 1,305.1 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.8 | 427.7 | 2.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,153.0 | 448.0 | 2.57× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 577,625.2 | 224,411.7 | 2.57× faster |
| isposinf | 1,024 elements | 2,184.6 | 847.6 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,954.1 | 1,533.9 | 2.58× faster |
| in-place multiply | 1,024 elements | 1,391.2 | 539.5 | 2.58× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,409.7 | 546.6 | 2.58× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 206,367.2 | 79,870.1 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,326.9 | 1,287.0 | 2.58× faster |
| negative | 3 elements | 344.7 | 133.3 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,091.9 | 422.2 | 2.59× faster |
| Array method: sum | 1,024 elements | 759.6 | 293.7 | 2.59× faster |
| frombuffer.offset | 3 elements | 493.3 | 190.7 | 2.59× faster |
| squared distance | 1,024 elements | 1,501.9 | 580.4 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,531.9 | 1,751.0 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.6 | 450.8 | 2.59× faster |
| squeeze | 1 × 3 | 290.1 | 111.9 | 2.59× faster |
| ptp | 3 elements | 2,061.4 | 794.8 | 2.59× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 807,693.6 | 311,284.8 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,581.5 | 1,765.0 | 2.60× faster |
| arange | 3 elements | 367.2 | 141.4 | 2.60× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 12,816.8 | 4,932.8 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,109.3 | 426.9 | 2.60× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 166,473.6 | 64,041.6 | 2.60× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,391.8 | 535.3 | 2.60× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,444.4 | 64,397.6 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,049.9 | 403.6 | 2.60× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,031,832.8 | 1,164,399.4 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,190.5 | 457.2 | 2.60× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 206,549.4 | 79,286.3 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,373.0 | 1,294.4 | 2.61× faster |
| floor | 3 elements | 365.9 | 140.4 | 2.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,190.9 | 1,991.2 | 2.61× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 12,888.1 | 4,943.1 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,112.1 | 426.5 | 2.61× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 252,858,501.5 | 96,929,564.3 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 681.6 | 261.2 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 680.8 | 260.8 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,592.8 | 1,758.6 | 2.61× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,457.7 | 940.2 | 2.61× faster |
| frombuffer.offset | 1,024 elements | 498.1 | 190.4 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,604.6 | 1,759.0 | 2.62× faster |
| logical xor | 3 elements | 370.1 | 141.4 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,591.4 | 1,371.6 | 2.62× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,825.4 | 5,274.5 | 2.62× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,404.5 | 535.8 | 2.62× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,419.9 | 923.0 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,030.5 | 392.9 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,186.9 | 452.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,176.6 | 3,493.4 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,547.9 | 1,731.1 | 2.63× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,502.8 | 1,332.8 | 2.63× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,999.3 | 1,521.3 | 2.63× faster |
| around.decimals | 3 elements | 2,253.9 | 856.7 | 2.63× faster |
| round.decimals | 3 elements | 2,280.8 | 866.4 | 2.63× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,823.6 | 8,286.1 | 2.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,181.7 | 448.5 | 2.63× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,859.8 | 5,259.3 | 2.64× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,456.1 | 931.7 | 2.64× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 924.3 | 350.5 | 2.64× faster |
| linalg.norm | 1,024 elements | 1,120.1 | 424.6 | 2.64× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,886.2 | 5,264.6 | 2.64× faster |
| logical and: int64 / int scalar | 10,000 elements | 13,944.5 | 5,286.2 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,085.3 | 411.4 | 2.64× faster |
| Output reuse: logical and: int64 / float scalar first | 10,000 elements | 13,813.9 | 5,234.2 | 2.64× faster |
| inner | 1,024 elements | 885.1 | 335.3 | 2.64× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,863.3 | 182,150.4 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,455.2 | 1,308.5 | 2.64× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,786.8 | 8,250.2 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,611.6 | 1,366.8 | 2.64× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,884.1 | 5,251.4 | 2.64× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,397,044.4 | 528,375.6 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,344.4 | 3,527.0 | 2.65× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 485,724.8 | 183,260.4 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,140.9 | 430.3 | 2.65× faster |
| diag | 32 elements | 1,380.4 | 520.6 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,141.0 | 430.2 | 2.65× faster |
| Output reuse: logical and: int64 / float scalar | 10,000 elements | 13,903.1 | 5,240.3 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,037.5 | 390.5 | 2.66× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,977.9 | 2,998.2 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.8 | 445.9 | 2.66× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,977.1 | 5,241.9 | 2.67× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,590.8 | 77,455.4 | 2.67× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,006.6 | 1,502.1 | 2.67× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,609.9 | 77,457.2 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,107.3 | 415.1 | 2.67× faster |
| Contour: multiply row | 32 × 3, float64 | 1,050.7 | 393.2 | 2.67× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,434.9 | 77,203.9 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,719.4 | 1,389.5 | 2.68× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,549.1 | 77,138.9 | 2.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.7 | 448.0 | 2.68× faster |
| flip | 3 elements | 411.2 | 153.4 | 2.68× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 207,446.7 | 77,416.2 | 2.68× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,458.1 | 3,529.3 | 2.68× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,429.8 | 533.4 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,033.2 | 385.2 | 2.68× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,016.4 | 1,497.1 | 2.68× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,109.0 | 413.4 | 2.68× faster |
| Contour: multiply row | 31 × 3, float64 | 1,050.9 | 391.6 | 2.68× faster |
| flip | 1,024 elements | 412.5 | 153.7 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,165.0 | 434.0 | 2.68× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,669.5 | 6,564.5 | 2.69× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,452.8 | 2,766.1 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,119.7 | 415.5 | 2.69× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,303.7 | 14,954.1 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,118.6 | 414.8 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,431.7 | 1,272.0 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,124.2 | 416.7 | 2.70× faster |
| integer less equal | 3 elements, int64 | 364.7 | 135.1 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,124.1 | 416.2 | 2.70× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,992.6 | 1,107.1 | 2.70× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 784.4 | 290.1 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,142.2 | 422.3 | 2.70× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,022.5 | 1,117.2 | 2.71× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,694.7 | 625.9 | 2.71× faster |
| integer less | 3 elements, int64 | 364.7 | 134.7 | 2.71× faster |
| Array protocol: pickle | 3 int64 elements | 4,087.3 | 1,508.9 | 2.71× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,505.2 | 6,456.2 | 2.71× faster |
| integer not equal | 3 elements, int64 | 364.6 | 134.4 | 2.71× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,575.0 | 14,947.5 | 2.71× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,653.0 | 608.9 | 2.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 720.4 | 265.4 | 2.71× faster |
| integer greater | 3 elements, int64 | 366.4 | 134.9 | 2.72× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 46,580.5 | 17,139.6 | 2.72× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,612.0 | 14,936.0 | 2.72× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,726.9 | 635.0 | 2.72× faster |
| Contour: multiply row | 36 × 2, float64 | 1,049.9 | 385.7 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,147.3 | 421.2 | 2.72× faster |
| integer equal | 3 elements, int64 | 365.6 | 134.2 | 2.72× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,022.1 | 375.0 | 2.73× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,191.7 | 1,536.0 | 2.73× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,723.2 | 631.4 | 2.73× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,008.2 | 735.6 | 2.73× faster |
| integer greater equal | 3 elements, int64 | 366.6 | 134.3 | 2.73× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,375.7 | 14,775.6 | 2.73× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,003.0 | 4,757.5 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,503.5 | 1,281.1 | 2.73× faster |
| Contour: multiply row | 48 × 2, float64 | 1,083.7 | 396.2 | 2.74× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,475.2 | 155,102.6 | 2.74× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,277.7 | 3,389.6 | 2.74× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,120.6 | 409.2 | 2.74× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,195.2 | 2,261.6 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,194.6 | 436.0 | 2.74× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,956.1 | 1,078.5 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,051.8 | 383.6 | 2.74× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,121.6 | 408.6 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.7 | 382.8 | 2.74× faster |
| amax | 1,024 elements | 1,390.6 | 506.6 | 2.74× faster |
| amin | 1,024 elements | 1,392.0 | 507.0 | 2.75× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,924.2 | 154,831.2 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,133.3 | 411.8 | 2.75× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 63,259,253.7 | 22,969,988.5 | 2.75× faster |
| ceil | 3 elements | 369.0 | 133.8 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,508.3 | 1,272.2 | 2.76× faster |
| Contour: multiply row | 40 × 2, float64 | 1,073.8 | 388.5 | 2.76× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 664.7 | 240.5 | 2.76× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,545.5 | 559.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,872.5 | 2,123.1 | 2.77× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,043.9 | 1,099.5 | 2.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,163.2 | 420.1 | 2.77× faster |
| trace | 32 × 32 | 999.4 | 360.9 | 2.77× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 505,376.5 | 182,449.4 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,922.5 | 2,137.5 | 2.77× faster |
| broadcast arrays | 1,024 elements | 1,045.7 | 377.3 | 2.77× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,155.2 | 1,138.3 | 2.77× faster |
| Contour: multiply row | 47 × 2, float64 | 1,097.5 | 395.9 | 2.77× faster |
| fliplr | 3 elements | 352.2 | 127.0 | 2.77× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,336.0 | 481.7 | 2.77× faster |
| not equal | 3 elements | 377.0 | 135.9 | 2.77× faster |
| hstack | 1,024 elements | 1,862.2 | 671.1 | 2.77× faster |
| trace | 1 × 3 | 988.1 | 356.0 | 2.78× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,701.1 | 612.8 | 2.78× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,223.2 | 2,240.8 | 2.78× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,038.4 | 733.9 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,128.8 | 406.3 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,522.5 | 1,267.5 | 2.78× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,720.2 | 618.8 | 2.78× faster |
| fliplr | 1,024 elements | 353.3 | 127.1 | 2.78× faster |
| less equal | 3 elements | 377.0 | 135.5 | 2.78× faster |
| operator.matmul | 1,024 elements | 854.7 | 306.5 | 2.79× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,459.3 | 523.2 | 2.79× faster |
| Arguments: array dtype | 512 × 3, int64 | 123,292.7 | 44,154.8 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,005.0 | 1,792.4 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,072.5 | 384.0 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,093.1 | 391.3 | 2.79× faster |
| equal | 3 elements | 379.1 | 135.6 | 2.80× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 512,918.4 | 183,319.8 | 2.80× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,972.1 | 1,058.3 | 2.81× faster |
| greater | 3 elements | 379.0 | 134.8 | 2.81× faster |
| greater equal | 3 elements | 378.5 | 134.7 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 691.6 | 246.0 | 2.81× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,605.2 | 3,059.7 | 2.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,053.9 | 1,794.5 | 2.82× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,765.6 | 981.8 | 2.82× faster |
| less | 3 elements | 379.5 | 134.6 | 2.82× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 991.2 | 351.4 | 2.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,568.8 | 556.1 | 2.82× faster |
| where | 3 elements | 775.1 | 274.5 | 2.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 44,769.6 | 15,831.1 | 2.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,023.1 | 361.4 | 2.83× faster |
| 3D vector component-wise division | pre-existing rows | 386.4 | 136.4 | 2.83× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,614.2 | 14,684.2 | 2.83× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,060.5 | 1,078.8 | 2.84× faster |
| Contour: bound column add | 40 × 2, float64 | 549.8 | 193.7 | 2.84× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,005.6 | 1,762.5 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,614.2 | 1,271.4 | 2.84× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 75,951.8 | 26,716.6 | 2.84× faster |
| 2D vector component-wise division | pre-existing rows | 386.0 | 135.6 | 2.85× faster |
| in-place subtract | 1,024 elements | 1,125.5 | 394.4 | 2.85× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,718.0 | 26,528.5 | 2.85× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 204,706.2 | 71,705.8 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,164.5 | 407.2 | 2.86× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 423.6 | 148.1 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 350.4 | 122.3 | 2.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,031.4 | 360.0 | 2.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,678.1 | 1,631.1 | 2.87× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 3,293.5 | 1,147.5 | 2.87× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 205,055.0 | 71,433.8 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,194.3 | 1,459.6 | 2.87× faster |
| searchsorted | 3 elements | 883.2 | 307.1 | 2.88× faster |
| broadcast arrays | 3 elements | 1,046.5 | 363.2 | 2.88× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,469.6 | 509.7 | 2.88× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,785.5 | 26,601.5 | 2.89× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,902.3 | 26,641.4 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,110.5 | 384.7 | 2.89× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,929,646.0 | 668,379.8 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,181.2 | 408.8 | 2.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,021.0 | 353.1 | 2.89× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,849.9 | 2,018.1 | 2.90× faster |
| 2D vector negation | pre-existing rows | 363.4 | 125.3 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,126.2 | 388.2 | 2.90× faster |
| integer operator.invert | 3 elements, int64 | 353.2 | 121.7 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 353.8 | 121.9 | 2.90× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,932,382.6 | 665,721.2 | 2.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,163.8 | 400.7 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,716.9 | 2,311.6 | 2.91× faster |
| 2D vector subtraction | pre-existing rows | 396.2 | 136.2 | 2.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,754.6 | 2,321.8 | 2.91× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,078.2 | 1,057.8 | 2.91× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 23,703.2 | 8,133.2 | 2.91× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,026.7 | 352.2 | 2.91× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,012.3 | 347.3 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,182.9 | 405.7 | 2.92× faster |
| Array method: prod | 3 elements | 683.6 | 234.4 | 2.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,006.6 | 345.1 | 2.92× faster |
| in-place add | 1,024 elements | 1,180.0 | 404.0 | 2.92× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,788.0 | 953.7 | 2.92× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 181,546.9 | 62,079.3 | 2.92× faster |
| 3D vector addition | pre-existing rows | 399.3 | 136.5 | 2.93× faster |
| 3D vector subtraction | pre-existing rows | 398.7 | 136.2 | 2.93× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,863.9 | 2,003.3 | 2.93× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,632.1 | 898.8 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,172.2 | 399.9 | 2.93× faster |
| 2D vector addition | pre-existing rows | 399.9 | 136.3 | 2.93× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 791.0 | 269.5 | 2.94× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,545.8 | 1,208.0 | 2.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.6 | 136.0 | 2.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 400.2 | 136.2 | 2.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,013.8 | 345.0 | 2.94× faster |
| positive | 1,024 elements | 842.7 | 286.7 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,139.1 | 386.9 | 2.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,466.0 | 1,177.1 | 2.94× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 353,926.1 | 120,169.9 | 2.95× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,705.0 | 918.2 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,888.9 | 1,998.0 | 2.95× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,550.0 | 864.7 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,865.5 | 1,988.8 | 2.95× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,690.4 | 2,946.1 | 2.95× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,258.6 | 1,103.0 | 2.95× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,518.8 | 1,191.1 | 2.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 354,765.2 | 120,081.6 | 2.95× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,543.9 | 859.9 | 2.96× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 183,541.1 | 62,028.1 | 2.96× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,403.8 | 1,825.3 | 2.96× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,570.5 | 868.2 | 2.96× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,332.5 | 8,867.3 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,282.1 | 1,441.7 | 2.97× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,242.9 | 1,091.4 | 2.97× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,093.7 | 21,907.0 | 2.97× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,549.7 | 858.0 | 2.97× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,911.4 | 1,315.5 | 2.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,161.5 | 390.6 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,274.6 | 1,435.7 | 2.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,045.2 | 351.0 | 2.98× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,900.2 | 1,978.9 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,569.5 | 1,530.9 | 2.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,048.1 | 350.8 | 2.99× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,550.5 | 1,187.2 | 2.99× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,305.5 | 1,105.0 | 2.99× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 520.6 | 174.0 | 2.99× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,741.2 | 916.0 | 2.99× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,973.4 | 1,994.7 | 2.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,024.9 | 342.0 | 3.00× faster |
| operator.right shift | 3 elements | 392.5 | 131.0 | 3.00× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 59,486.7 | 19,828.4 | 3.00× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,532.0 | 2,510.4 | 3.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,853.3 | 1,284.0 | 3.00× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,289.5 | 428.5 | 3.01× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 406,343.1 | 135,024.6 | 3.01× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 734.3 | 243.8 | 3.01× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,443.7 | 811.4 | 3.01× faster |
| unique: return index | 512 elements | 14,793.5 | 4,910.9 | 3.01× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 634,283.4 | 210,501.6 | 3.01× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,982.2 | 1,650.4 | 3.02× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,198,871.6 | 1,058,584.6 | 3.02× faster |
| in-place floor divide | 3 elements | 921.0 | 304.5 | 3.02× faster |
| diff | 1,024 elements | 2,153.1 | 711.9 | 3.02× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,085,629.2 | 1,350,273.0 | 3.03× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,311.0 | 1,094.0 | 3.03× faster |
| integer operator.subtract | 3 elements, int64 | 390.5 | 128.9 | 3.03× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,968.7 | 1,639.0 | 3.03× faster |
| sort | 3 elements, non-monotonic | 842.3 | 277.8 | 3.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,061.8 | 350.2 | 3.03× faster |
| in-place bitwise xor | 1,024 elements | 1,175.0 | 387.1 | 3.04× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,618.2 | 2,506.5 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,988.0 | 1,312.0 | 3.04× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,468.1 | 811.9 | 3.04× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 327,586.1 | 107,584.9 | 3.04× faster |
| operator.left shift | 3 elements | 399.7 | 131.2 | 3.05× faster |
| integer operator.add | 3 elements, int64 | 393.4 | 129.0 | 3.05× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,598.6 | 1,180.2 | 3.05× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,283.4 | 420.9 | 3.05× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,181.8 | 2,026.0 | 3.05× faster |
| integer operator.bitwise and | 3 elements, int64 | 396.8 | 130.0 | 3.05× faster |
| matmul | 1,024 elements | 893.1 | 292.5 | 3.05× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,850.9 | 1,915.5 | 3.05× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,479.0 | 811.5 | 3.05× faster |
| integer operator.multiply | 3 elements, int64 | 392.6 | 128.5 | 3.06× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,182.5 | 2,017.9 | 3.06× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,939.8 | 1,285.4 | 3.07× faster |
| operator.xor | 3 elements | 397.1 | 129.5 | 3.07× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.9 | 128.8 | 3.07× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,160.2 | 8,855.7 | 3.07× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,923.4 | 1,278.9 | 3.07× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,465.8 | 803.7 | 3.07× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,551.5 | 505.5 | 3.07× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,722.9 | 1,863.0 | 3.07× faster |
| Arguments: full like array fill | 8 × 3, float64 | 808.4 | 263.1 | 3.07× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,466.0 | 802.3 | 3.07× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,665.4 | 866.3 | 3.08× faster |
| in-place bitwise or | 1,024 elements | 1,179.5 | 382.5 | 3.08× faster |
| bool | scalar 1,024 | 258.0 | 83.7 | 3.08× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,461.0 | 473.6 | 3.08× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,327.7 | 1,726.6 | 3.09× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,122.6 | 1,659.3 | 3.09× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 332,227.5 | 107,588.6 | 3.09× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,094.2 | 1,325.7 | 3.09× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,972.0 | 138,175.8 | 3.09× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 655,863.2 | 212,236.6 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,764.0 | 1,217.8 | 3.09× faster |
| eye | 2 × 2 | 1,035.5 | 334.8 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,364.4 | 1,087.5 | 3.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,124.9 | 363.0 | 3.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,704.0 | 549.5 | 3.10× faster |
| bool | scalar 3 | 257.7 | 83.1 | 3.10× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,170.1 | 1,664.3 | 3.11× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,424.3 | 1,102.2 | 3.11× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,561.3 | 824.0 | 3.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,143.1 | 367.5 | 3.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,143.5 | 367.3 | 3.11× faster |
| 3D vector negation | pre-existing rows | 397.3 | 127.6 | 3.11× faster |
| copy | 3 elements | 440.6 | 141.5 | 3.11× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,669.9 | 19,800.6 | 3.11× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,119.9 | 1,642.7 | 3.12× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,909.4 | 1,575.1 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,301.1 | 417.4 | 3.12× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,318.5 | 1,705.8 | 3.12× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,789.5 | 2,497.3 | 3.12× faster |
| ix | 1,024 elements | 1,900.7 | 606.1 | 3.14× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,033.3 | 1,604.4 | 3.14× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,511.9 | 800.6 | 3.14× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,003.8 | 4,144.2 | 3.14× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 40,156.4 | 12,796.3 | 3.14× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,357.4 | 750.1 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,916.9 | 1,245.2 | 3.15× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 188,222.7 | 59,818.4 | 3.15× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,763.5 | 2,465.3 | 3.15× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,611.9 | 829.1 | 3.15× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 333,581.0 | 105,851.4 | 3.15× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,144.4 | 362.8 | 3.15× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,648.4 | 20,145.9 | 3.16× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 334,716.2 | 105,873.5 | 3.16× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,834.1 | 2,477.7 | 3.16× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,231.3 | 2,919.4 | 3.16× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 40,099.4 | 12,680.4 | 3.16× faster |
| in-place mod | 3 elements | 899.9 | 284.5 | 3.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,692.6 | 6,225.9 | 3.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,121.0 | 1,302.5 | 3.16× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 5,005.6 | 1,582.0 | 3.16× faster |
| integer operator.less | 3 elements, int64 | 394.7 | 124.7 | 3.17× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,185.3 | 690.3 | 3.17× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,818.9 | 1,206.1 | 3.17× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,761.7 | 43,154.3 | 3.17× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,846.2 | 898.0 | 3.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,203.3 | 6,372.6 | 3.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,046.6 | 1,275.9 | 3.17× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,749.9 | 867.0 | 3.17× faster |
| in-place bitwise and | 1,024 elements | 1,227.0 | 386.6 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,947.4 | 1,243.7 | 3.17× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,826.1 | 575.2 | 3.17× faster |
| interp.unordered | 1,024 elements | 61,460.1 | 19,352.6 | 3.18× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,193.4 | 1,635.3 | 3.18× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 63,829.2 | 20,096.6 | 3.18× faster |
| integer operator.less equal | 3 elements, int64 | 394.4 | 124.2 | 3.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,297.6 | 2,296.6 | 3.18× faster |
| integer operator.greater equal | 3 elements, int64 | 395.6 | 124.5 | 3.18× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,831.1 | 890.8 | 3.18× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,261.6 | 1,655.4 | 3.18× faster |
| integer operator.equal | 3 elements, int64 | 394.9 | 124.1 | 3.18× faster |
| random.rand | 3 elements | 571.7 | 179.6 | 3.18× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,462.7 | 772.9 | 3.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,391.0 | 1,377.4 | 3.19× faster |
| integer operator.not equal | 3 elements, int64 | 394.5 | 123.7 | 3.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,696.4 | 1,471.5 | 3.19× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,839.9 | 1,202.5 | 3.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,829.0 | 42,849.4 | 3.19× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,651.4 | 517.2 | 3.19× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,869.3 | 6,221.1 | 3.19× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 188,691.5 | 59,069.5 | 3.19× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,614.7 | 42,728.3 | 3.20× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,532.9 | 8,295.9 | 3.20× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,025.8 | 943.8 | 3.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,656.0 | 2,386.9 | 3.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,040.5 | 1,259.0 | 3.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,019.6 | 1,251.9 | 3.21× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,450.3 | 42,445.3 | 3.21× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 463,296.4 | 143,893.0 | 3.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,144.9 | 1,286.1 | 3.22× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,129.3 | 1,590.9 | 3.22× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,156.0 | 1,598.4 | 3.23× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,359.6 | 1,661.4 | 3.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,810.0 | 1,181.0 | 3.23× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,214.3 | 996.3 | 3.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,354.6 | 2,279.4 | 3.23× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,720.7 | 843.2 | 3.23× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,143.2 | 1,593.8 | 3.23× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,488.0 | 1,390.1 | 3.23× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 19,975.0 | 6,184.7 | 3.23× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 590,824.6 | 182,888.2 | 3.23× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 187,739.9 | 58,087.5 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,751.5 | 1,160.4 | 3.23× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,485.2 | 2,312.5 | 3.24× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 145,677.3 | 45,002.3 | 3.24× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,716.1 | 2,382.3 | 3.24× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,606.9 | 1,730.9 | 3.24× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,607.8 | 12,227.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,732.6 | 1,151.6 | 3.24× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,534.9 | 10,033.3 | 3.24× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,162.1 | 1,591.8 | 3.24× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,273.6 | 1,009.4 | 3.24× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,688.1 | 12,232.5 | 3.24× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 600,025.8 | 184,933.4 | 3.24× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,032.4 | 626.2 | 3.25× faster |
| ix | 3 elements | 1,903.4 | 586.4 | 3.25× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,738.9 | 842.8 | 3.25× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,630.5 | 809.2 | 3.25× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 364,021.4 | 111,927.2 | 3.25× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,354.6 | 1,029.6 | 3.26× faster |
| stack | 1,024 elements | 2,651.6 | 813.5 | 3.26× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,479.1 | 2,292.8 | 3.26× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,760.9 | 846.1 | 3.26× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,831,076.2 | 560,946.8 | 3.26× faster |
| full | 1,024 elements | 1,026.6 | 314.4 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,827.0 | 1,171.5 | 3.27× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,610.9 | 1,717.2 | 3.27× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 624,668.2 | 191,076.2 | 3.27× faster |
| copy | 1,024 elements | 716.6 | 219.2 | 3.27× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,738.6 | 837.4 | 3.27× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,650.9 | 809.7 | 3.27× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,320.9 | 1,014.3 | 3.27× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,802.3 | 2,382.4 | 3.27× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,393.5 | 2,562.5 | 3.28× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,720.9 | 2,356.5 | 3.28× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,826.4 | 862.4 | 3.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,416.1 | 736.9 | 3.28× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,605.0 | 12,075.3 | 3.28× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,756.2 | 839.5 | 3.28× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,693.9 | 6,607.3 | 3.28× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,443.9 | 2,569.9 | 3.29× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,773.9 | 6,624.7 | 3.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 145,762.0 | 44,331.3 | 3.29× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,239.9 | 61,498.8 | 3.29× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,603.6 | 61,270.2 | 3.29× faster |
| cumsum | 1,024 elements | 3,866.8 | 1,174.5 | 3.29× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,678.6 | 811.4 | 3.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,693.2 | 1,724.6 | 3.30× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 199,828.4 | 60,518.3 | 3.30× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 637,297.2 | 192,644.0 | 3.31× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 376.2 | 113.7 | 3.31× faster |
| Array method: any | 3 elements | 1,142.1 | 344.9 | 3.31× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,443.2 | 2,247.2 | 3.31× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,678.6 | 506.7 | 3.31× faster |
| diff | 3 elements | 1,669.7 | 503.9 | 3.31× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 21,051.1 | 6,352.4 | 3.31× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 33,184.7 | 10,012.9 | 3.31× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 779,943.8 | 235,174.8 | 3.32× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,756.6 | 830.8 | 3.32× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,416.1 | 9,764.8 | 3.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,530.0 | 1,364.5 | 3.32× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,857,076.6 | 559,315.8 | 3.32× faster |
| Output reuse: any | 512 × 3, float64 | 7,455.9 | 2,245.3 | 3.32× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,667.9 | 803.0 | 3.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,799.0 | 1,444.4 | 3.32× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,462.5 | 9,761.8 | 3.33× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,685.5 | 807.4 | 3.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 648.6 | 194.9 | 3.33× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,943,281.4 | 1,184,663.2 | 3.33× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,351.5 | 11,818.3 | 3.33× faster |
| Output reuse: round | 8 × 3, float64 | 845.5 | 253.9 | 3.33× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,839.0 | 9,560.9 | 3.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,516.2 | 1,055.7 | 3.33× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,467.1 | 2,241.3 | 3.33× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,645.0 | 1,694.3 | 3.33× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,449.9 | 60,694.6 | 3.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,517.6 | 9,446.9 | 3.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,879.4 | 1,462.1 | 3.34× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,123.6 | 60,553.6 | 3.34× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,745.6 | 60,421.2 | 3.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,937.5 | 2,676.1 | 3.34× faster |
| full like | 1,024 elements | 1,213.3 | 363.2 | 3.34× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,614.6 | 1,680.4 | 3.34× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,412.8 | 1,020.7 | 3.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,411.6 | 9,382.5 | 3.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,620.9 | 3,769.6 | 3.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,906.2 | 2,660.0 | 3.35× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,712.7 | 60,243.4 | 3.35× faster |
| in-place true divide | 3 elements | 954.5 | 285.0 | 3.35× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,726.7 | 813.5 | 3.35× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,690.4 | 6,470.8 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,913.9 | 1,465.4 | 3.35× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,737.6 | 60,139.8 | 3.35× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,498.2 | 1,042.5 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,580.0 | 9,404.4 | 3.36× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,451.7 | 729.7 | 3.36× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,354.4 | 14,980.6 | 3.36× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,948.7 | 2,662.2 | 3.36× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,982,693.6 | 1,183,752.0 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.9 | 1,073.0 | 3.37× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,378.1 | 11,998.0 | 3.37× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,716.7 | 6,452.1 | 3.37× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,103.0 | 26,753.3 | 3.37× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,876.3 | 1,743.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,601.0 | 1,364.6 | 3.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,792.6 | 9,426.1 | 3.37× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,655.1 | 1,082.4 | 3.38× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,101.7 | 14,836.7 | 3.38× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 788.1 | 233.4 | 3.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,349.1 | 9,278.2 | 3.38× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,024.7 | 18,646.7 | 3.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 49,860.0 | 14,743.3 | 3.38× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 49,983.3 | 14,776.7 | 3.38× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,440.8 | 11,943.3 | 3.39× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,481.6 | 14,891.0 | 3.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,570.1 | 9,307.6 | 3.39× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,040.0 | 14,723.0 | 3.40× faster |
| rollaxis | 16 × 64 | 617.9 | 181.6 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,610.2 | 1,353.4 | 3.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 49,826.7 | 14,623.4 | 3.41× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,763.7 | 1,691.0 | 3.41× faster |
| integer operator.greater | 3 elements, int64 | 423.7 | 124.3 | 3.41× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 659.3 | 193.3 | 3.41× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,106.0 | 14,686.3 | 3.41× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,548.3 | 3,677.7 | 3.41× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 355,178.5 | 104,061.0 | 3.41× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,824,948.8 | 1,413,503.0 | 3.41× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,909.8 | 3,781.7 | 3.41× faster |
| take | 3 elements | 880.5 | 257.9 | 3.41× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 146,130.6 | 42,703.3 | 3.42× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 90,641.4 | 26,483.6 | 3.42× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,331,924.4 | 681,157.0 | 3.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,694.4 | 9,257.1 | 3.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,719.5 | 3,713.6 | 3.43× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 45,372.5 | 13,240.9 | 3.43× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,645.7 | 3,687.1 | 3.43× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,770.7 | 26,462.0 | 3.43× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 145,790.0 | 42,494.3 | 3.43× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,233.5 | 11,725.7 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,241.3 | 944.5 | 3.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,483.5 | 3,637.1 | 3.43× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 30,806.1 | 8,970.8 | 3.43× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,828.6 | 2,569.4 | 3.44× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,364.8 | 1,560.7 | 3.44× faster |
| eye | 32 × 32 | 1,473.0 | 428.5 | 3.44× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,347,633.6 | 682,885.8 | 3.44× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,391.7 | 26,287.0 | 3.44× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,309.7 | 26,247.6 | 3.44× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 354,426.9 | 102,944.8 | 3.44× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,593.3 | 8,302.0 | 3.44× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,513.6 | 3,625.3 | 3.45× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,536.7 | 26,226.4 | 3.45× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,278.2 | 11,662.4 | 3.45× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,532.0 | 26,209.4 | 3.45× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 145,667.7 | 42,150.3 | 3.46× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 375,203.0 | 108,553.8 | 3.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,904.4 | 3,732.1 | 3.46× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,665.0 | 26,218.7 | 3.46× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,471.1 | 425.3 | 3.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,686.6 | 3,667.6 | 3.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,752.2 | 3,685.3 | 3.46× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 145,842.6 | 42,128.3 | 3.46× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,972.1 | 1,146.5 | 3.46× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,961.8 | 1,143.4 | 3.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,240.8 | 95,278.1 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,971.8 | 857.1 | 3.47× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,491.2 | 3,600.0 | 3.47× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,698,158.4 | 1,353,798.8 | 3.47× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,473.2 | 2,441.4 | 3.47× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,047.6 | 95,096.6 | 3.47× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,760.3 | 3,674.2 | 3.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,500.0 | 1,007.6 | 3.47× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,597.3 | 41,904.6 | 3.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,076.7 | 2,323.8 | 3.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,937.2 | 5,731.2 | 3.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,161.4 | 42,006.4 | 3.48× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 18,282.1 | 5,253.8 | 3.48× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 576,812.6 | 165,735.2 | 3.48× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,608.4 | 1,898.1 | 3.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 513,430.3 | 147,433.9 | 3.48× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,870.0 | 5,700.0 | 3.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,626.0 | 1,326.1 | 3.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,626.7 | 3,617.1 | 3.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,940.0 | 2,560.4 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,480.0 | 1,282.9 | 3.49× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,528.8 | 3,587.5 | 3.49× faster |
| rollaxis | 1 × 3 | 633.0 | 181.3 | 3.49× faster |
| Output reuse: all | 512 × 3, float64 | 8,223.8 | 2,354.6 | 3.49× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,437.8 | 7,568.3 | 3.49× faster |
| Arguments: isclose atol | 512 × 3, float64 | 18,312.4 | 5,241.3 | 3.49× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,498.1 | 428.7 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,420.5 | 1,264.0 | 3.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,363.7 | 5,820.4 | 3.50× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,668.6 | 6,479.1 | 3.50× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 377,412.8 | 107,859.6 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,482.1 | 1,566.6 | 3.50× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 55,830.0 | 15,948.0 | 3.50× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,106.7 | 148,274.8 | 3.50× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,490.8 | 425.5 | 3.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,458.5 | 3,550.2 | 3.51× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,692.8 | 1,906.1 | 3.51× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,409.4 | 686.0 | 3.51× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,887.7 | 537.4 | 3.51× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 56,000.0 | 15,937.4 | 3.51× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,604.3 | 6,432.1 | 3.51× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,016.8 | 5,695.6 | 3.51× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,778,405.2 | 1,359,398.2 | 3.52× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,001.6 | 147,898.7 | 3.52× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 819.4 | 233.1 | 3.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 521,083.7 | 148,186.2 | 3.52× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,654.8 | 148,012.0 | 3.52× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,642.1 | 3,590.8 | 3.52× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 521,358.6 | 147,954.4 | 3.52× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 609,213.2 | 172,848.4 | 3.52× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,673.5 | 1,325.8 | 3.52× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,745.9 | 6,442.3 | 3.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,875.9 | 2,230.2 | 3.53× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,665.7 | 1,320.2 | 3.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,941.5 | 7,045.0 | 3.54× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,627.6 | 1,023.1 | 3.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,676.7 | 1,318.5 | 3.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,623.4 | 8,913.3 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 843.1 | 237.4 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,216.1 | 1,187.0 | 3.55× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 971,405.4 | 273,474.8 | 3.55× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 358,651.0 | 100,904.0 | 3.55× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,672.0 | 1,876.5 | 3.56× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 70,639.1 | 19,859.4 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 844.2 | 237.1 | 3.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,174.5 | 8,754.6 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,488.6 | 978.9 | 3.56× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,654.0 | 8,872.4 | 3.57× faster |
| intp | scalar 1,024 | 291.7 | 81.7 | 3.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,377.2 | 8,790.5 | 3.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,455.6 | 967.5 | 3.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,298.9 | 8,753.1 | 3.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,834.5 | 6,945.0 | 3.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,566.8 | 997.2 | 3.58× faster |
| int64 | scalar 3 | 294.2 | 82.2 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,503.6 | 1,538.1 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,407.6 | 8,777.5 | 3.58× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,677.0 | 1,865.9 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,294.0 | 8,737.5 | 3.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,462.5 | 8,767.5 | 3.59× faster |
| array equiv | 3 elements | 1,530.3 | 426.1 | 3.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,625.3 | 1,565.3 | 3.59× faster |
| repeat | 1,024 elements | 2,822.8 | 785.4 | 3.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 151,189.0 | 41,999.0 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 860.4 | 239.0 | 3.60× faster |
| intp | scalar 3 | 292.0 | 81.1 | 3.60× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 294,843.6 | 81,853.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as left operand | 861.1 | 239.0 | 3.60× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 23,526.5 | 6,528.8 | 3.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,464.5 | 3,457.0 | 3.61× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 302,283.8 | 83,810.0 | 3.61× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,043.1 | 87,053.2 | 3.61× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 58,150.3 | 16,110.0 | 3.61× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 58,080.4 | 16,084.0 | 3.61× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 315,545.5 | 87,277.5 | 3.62× faster |
| Arguments: full dtype | 8 × 3, int64 | 952.2 | 262.9 | 3.62× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 766.5 | 211.5 | 3.62× faster |
| argmin | 3 elements | 909.0 | 250.7 | 3.63× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,823,109.4 | 502,640.2 | 3.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,909.0 | 525.3 | 3.63× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,370.0 | 6,429.6 | 3.63× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,823,655.2 | 501,528.2 | 3.64× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,559.8 | 1,253.6 | 3.64× faster |
| int64 | scalar 1,024 | 294.3 | 80.9 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 861.2 | 236.7 | 3.64× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 765.0 | 210.0 | 3.64× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,964.0 | 2,186.1 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,652.0 | 24,880.7 | 3.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,712.0 | 24,880.7 | 3.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,210.0 | 24,735.0 | 3.65× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 303,582.2 | 83,148.4 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 868.6 | 237.8 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 879.0 | 240.4 | 3.66× faster |
| 2D vector addition | indexed row, tuple as right operand | 865.9 | 236.8 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 879.5 | 240.4 | 3.66× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,566.0 | 24,738.3 | 3.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,431.0 | 24,668.4 | 3.67× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,552.3 | 24,698.7 | 3.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,586.0 | 6,978.5 | 3.67× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,571.9 | 19,785.7 | 3.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,327.7 | 24,626.0 | 3.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,149.0 | 24,576.3 | 3.67× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,131.7 | 2,215.9 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,599.2 | 980.4 | 3.67× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,254.0 | 53,975.9 | 3.67× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,541.1 | 963.6 | 3.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,503.0 | 2,313.5 | 3.68× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,787.7 | 43,201.8 | 3.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,337.1 | 907.0 | 3.68× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 518,391.7 | 140,775.1 | 3.68× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,736.9 | 743.2 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 887.0 | 240.7 | 3.69× faster |
| vecdot | 3 elements | 700.0 | 189.8 | 3.69× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,344.0 | 1,177.6 | 3.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 519,912.2 | 140,936.6 | 3.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,710.2 | 1,547.9 | 3.69× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,749.0 | 744.7 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 895.6 | 242.2 | 3.70× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,798.3 | 2,378.2 | 3.70× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,113.1 | 85,175.7 | 3.70× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,287.4 | 2,509.9 | 3.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,622.0 | 1,248.9 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,186.8 | 320.7 | 3.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,996.0 | 7,021.5 | 3.70× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,597.4 | 43,096.0 | 3.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,264.3 | 880.5 | 3.71× faster |
| argmax | 3 elements | 929.6 | 250.7 | 3.71× faster |
| array equal | 3 elements | 1,296.1 | 349.2 | 3.71× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,665.3 | 85,029.4 | 3.71× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,564.6 | 420.8 | 3.72× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 782.0 | 210.0 | 3.72× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,117.5 | 300.0 | 3.73× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,190.4 | 1,660.3 | 3.73× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 30,112.1 | 8,072.3 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 898.7 | 240.7 | 3.73× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,648.8 | 977.2 | 3.73× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 613,539.8 | 164,275.6 | 3.73× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 20,328.6 | 5,440.6 | 3.74× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,636.6 | 1,507.5 | 3.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,212.2 | 2,195.8 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,731.7 | 1,531.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 908.5 | 242.7 | 3.74× faster |
| Arguments: allclose atol | 512 × 3, float64 | 20,397.0 | 5,446.7 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 912.8 | 243.7 | 3.75× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,788.2 | 1,010.5 | 3.75× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,874.1 | 2,366.4 | 3.75× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,275.0 | 8,064.4 | 3.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,789.0 | 1,009.0 | 3.76× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,166.5 | 1,640.0 | 3.76× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 315,227.0 | 83,794.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 906.9 | 241.0 | 3.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,962.5 | 1,053.0 | 3.76× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 203,896.6 | 54,149.2 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 912.5 | 242.2 | 3.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,023.0 | 537.0 | 3.77× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,427.4 | 3,025.6 | 3.78× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,180.0 | 841.8 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,167.3 | 2,426.1 | 3.78× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,191.5 | 844.3 | 3.78× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,170.8 | 309.7 | 3.78× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,985.1 | 2,112.0 | 3.78× faster |
| Output reuse: fmin | 8 × 3, float64 | 570.2 | 150.7 | 3.78× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,193.9 | 843.3 | 3.79× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 37,905.6 | 10,004.0 | 3.79× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,195.2 | 843.2 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,248.9 | 593.2 | 3.79× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,493.6 | 12,760.4 | 3.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 568.3 | 149.5 | 3.80× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,501.6 | 3,024.4 | 3.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 567.6 | 149.2 | 3.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,361.4 | 881.1 | 3.81× faster |
| Output reuse: fmax | 8 × 3, float64 | 568.7 | 148.9 | 3.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,155.3 | 564.0 | 3.82× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,018.7 | 1,050.4 | 3.83× faster |
| distance | 1,024 elements | 2,403.3 | 627.7 | 3.83× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,048.0 | 1,056.8 | 3.83× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,150.4 | 561.1 | 3.83× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,711.7 | 3,575.1 | 3.84× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 822.0 | 214.0 | 3.84× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,894.0 | 493.0 | 3.84× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 197,499.4 | 51,277.8 | 3.85× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 179,136.8 | 46,503.4 | 3.85× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,582.3 | 410.6 | 3.85× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 178,981.3 | 46,418.8 | 3.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,482.6 | 5,309.1 | 3.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,719.0 | 5,365.1 | 3.86× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 38,826.0 | 10,013.7 | 3.88× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,170.5 | 1,591.3 | 3.88× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 375,242.8 | 96,562.5 | 3.89× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,910.9 | 3,578.6 | 3.89× faster |
| Array protocol: iter | 1,024 int64 elements | 28,639.8 | 7,362.5 | 3.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,311.4 | 850.9 | 3.89× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,604.2 | 5,551.1 | 3.89× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,208.8 | 1,594.7 | 3.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,040.9 | 2,321.1 | 3.90× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,190.8 | 1,587.5 | 3.90× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,510.3 | 643.7 | 3.90× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,605.5 | 668.0 | 3.90× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,434.9 | 367.5 | 3.90× faster |
| Arguments: ones dtype | 8 × 3, int64 | 850.2 | 217.7 | 3.91× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,943.9 | 3,568.4 | 3.91× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,315.3 | 7,499.7 | 3.91× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,114.2 | 540.8 | 3.91× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,500.1 | 639.0 | 3.91× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,965.4 | 3,568.7 | 3.91× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 375,918.7 | 95,977.3 | 3.92× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,541.3 | 648.5 | 3.92× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 821.4 | 209.5 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,235.2 | 825.2 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,108.5 | 1,300.6 | 3.93× faster |
| ones | 1,024 elements | 1,095.0 | 278.6 | 3.93× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,347.8 | 4,664.3 | 3.93× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,938.8 | 1,001.1 | 3.93× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 580,838.6 | 147,446.4 | 3.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,040.9 | 2,040.1 | 3.94× faster |
| Arguments: index range | 8 × 3, float64 | 2,191.9 | 555.7 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,074.1 | 1,285.0 | 3.95× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,952.5 | 1,000.3 | 3.95× faster |
| Output reuse: divide | 8 × 3, float64 | 546.8 | 138.4 | 3.95× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 10,960.1 | 2,772.6 | 3.95× faster |
| Output reuse: copysign | 8 × 3, float64 | 545.3 | 137.8 | 3.96× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,515.9 | 635.3 | 3.96× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,633.4 | 2,934.2 | 3.96× faster |
| Output reuse: add | 8 × 3, float64 | 551.3 | 139.0 | 3.97× faster |
| Array method: sum | 3 elements | 544.0 | 137.1 | 3.97× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,408.0 | 8,166.5 | 3.97× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,376.4 | 8,158.3 | 3.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,235.9 | 2,074.6 | 3.97× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,834.3 | 965.8 | 3.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,266.7 | 83,147.8 | 3.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,118.0 | 281.5 | 3.97× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,264.7 | 96,151.7 | 3.98× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,623.0 | 1,413.9 | 3.98× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,113.7 | 280.0 | 3.98× faster |
| Output reuse: multiply | 8 × 3, float64 | 550.0 | 138.3 | 3.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,160.5 | 1,799.4 | 3.98× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,978.0 | 998.2 | 3.99× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,089.3 | 82,824.9 | 3.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,521.9 | 5,398.6 | 3.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,894.6 | 976.5 | 3.99× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,464.2 | 1,369.6 | 3.99× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,502.0 | 1,377.6 | 3.99× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,506.5 | 1,377.5 | 4.00× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,268.9 | 3,565.9 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,062.4 | 3,263.5 | 4.00× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,534.7 | 95,514.6 | 4.00× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,449.2 | 1,360.6 | 4.01× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,313.9 | 577.6 | 4.01× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,746.0 | 934.6 | 4.01× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,280.4 | 3,561.3 | 4.01× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,669.2 | 1,912.5 | 4.01× faster |
| linspace: dtype=int64 | 512 samples | 7,179.5 | 1,787.6 | 4.02× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,413.5 | 351.5 | 4.02× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,614.2 | 1,395.7 | 4.02× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,132.5 | 281.2 | 4.03× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,795.1 | 941.6 | 4.03× faster |
| identity | 2 × 2 | 1,437.5 | 356.3 | 4.03× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,905.0 | 1,958.9 | 4.04× faster |
| full like | 3 elements | 914.8 | 225.9 | 4.05× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,445.3 | 603.5 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,964.9 | 975.9 | 4.06× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 311,641.8 | 76,668.6 | 4.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,992.1 | 1,227.9 | 4.07× faster |
| Array method: all | 3 elements | 981.4 | 241.3 | 4.07× faster |
| 2D vector cross product | pre-existing rows | 458.3 | 112.3 | 4.08× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 309,204.0 | 75,750.4 | 4.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,186.5 | 535.6 | 4.08× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,872.2 | 1,923.8 | 4.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,848.4 | 451.4 | 4.09× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,963.8 | 1,944.2 | 4.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,877,462.0 | 946,476.6 | 4.10× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 462,287.4 | 112,734.6 | 4.10× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,876.2 | 1,919.6 | 4.10× faster |
| Contour: assign row | 40 × 2, float64 | 281.3 | 68.5 | 4.10× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,772.5 | 1,649.9 | 4.10× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,731.4 | 1,881.0 | 4.11× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,056.0 | 743.4 | 4.11× faster |
| logical and: int64 / float scalar first | 576 elements | 1,797.0 | 436.7 | 4.12× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,669.0 | 1,863.4 | 4.12× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 632,474.4 | 153,641.6 | 4.12× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 490,256.2 | 119,044.7 | 4.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,367.5 | 3,002.0 | 4.12× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,230.6 | 541.1 | 4.12× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,705.7 | 1,869.0 | 4.12× faster |
| full | 3 elements | 728.8 | 176.6 | 4.13× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,231.5 | 540.1 | 4.13× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,464.1 | 595.8 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 684.8 | 165.6 | 4.14× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 320,840.2 | 77,553.6 | 4.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,106.3 | 750.9 | 4.14× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 170,735.2 | 41,229.6 | 4.14× faster |
| Output reuse: subtract | 8 × 3, float64 | 573.8 | 138.3 | 4.15× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,451.8 | 591.0 | 4.15× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 171,091.7 | 41,233.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,983.9 | 1,200.5 | 4.15× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 320,479.4 | 77,186.0 | 4.15× faster |
| unique: return counts | 512 elements | 11,959.3 | 2,880.0 | 4.15× faster |
| logical and: int64 / float scalar | 576 elements | 1,806.7 | 434.3 | 4.16× faster |
| hstack | 3 elements | 1,209.3 | 290.5 | 4.16× faster |
| identity | 32 × 32 | 1,896.3 | 454.9 | 4.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,677.1 | 402.3 | 4.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,889.1 | 2,370.8 | 4.17× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,204.9 | 3,163.7 | 4.17× faster |
| Array method: any | 1,024 elements | 1,456.8 | 348.9 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,604.6 | 1,819.6 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,128.1 | 1,939.9 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,187.1 | 521.8 | 4.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 650.7 | 155.2 | 4.19× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,093.3 | 3,118.4 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,617.5 | 5,385.0 | 4.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,121.0 | 504.7 | 4.20× faster |
| 2D vector addition | existing row, tuple as left operand | 702.8 | 167.2 | 4.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,206.3 | 524.5 | 4.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,196.6 | 521.4 | 4.21× faster |
| around | 3 elements | 953.4 | 226.2 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as left operand | 703.1 | 166.8 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 687.3 | 163.0 | 4.22× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,267.9 | 2,907.6 | 4.22× faster |
| Output reuse: equal | 8 × 3, float64 | 550.6 | 130.5 | 4.22× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,827.8 | 1,853.7 | 4.22× faster |
| Array protocol: iter | 3 int64 elements | 574.0 | 135.6 | 4.23× faster |
| stack | 3 elements | 1,802.0 | 425.5 | 4.24× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,805.2 | 1,842.3 | 4.24× faster |
| Output reuse: greater | 8 × 3, float64 | 552.5 | 130.3 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 706.2 | 166.5 | 4.24× faster |
| Output reuse: less | 8 × 3, float64 | 552.3 | 130.2 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 718.4 | 169.3 | 4.24× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 4,036.8 | 950.9 | 4.25× faster |
| argsort | 3 elements, non-monotonic | 1,149.7 | 270.8 | 4.25× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,889,574.4 | 444,952.4 | 4.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,662.2 | 1,804.0 | 4.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,771.5 | 2,769.5 | 4.25× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,663.0 | 3,684.9 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,330.1 | 548.0 | 4.25× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 688.1 | 161.8 | 4.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,671.2 | 1,803.0 | 4.25× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,865.0 | 906.8 | 4.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,698.0 | 631.9 | 4.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,817.8 | 112,812.4 | 4.27× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,789.1 | 885.4 | 4.28× faster |
| logical and: int64 / int scalar first | 576 elements | 1,882.8 | 439.9 | 4.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,398.1 | 1,958.9 | 4.29× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,902.6 | 3,007.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.5 | 559.5 | 4.29× faster |
| unique: return index | 8 elements | 4,726.3 | 1,100.8 | 4.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 656.0 | 152.8 | 4.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,721.2 | 400.6 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 698.1 | 162.4 | 4.30× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 488,091.9 | 113,564.3 | 4.30× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 510,944.6 | 118,873.4 | 4.30× faster |
| Output reuse: greater equal | 8 × 3, float64 | 547.8 | 127.4 | 4.30× faster |
| Output reuse: stack | 512 × 3, float64 | 7,152.4 | 1,662.8 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 703.6 | 163.5 | 4.30× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 486,381.2 | 113,004.2 | 4.30× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,498.9 | 580.1 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 735.2 | 170.4 | 4.31× faster |
| Output reuse: not equal | 8 × 3, float64 | 562.6 | 130.4 | 4.32× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,746.4 | 1,792.4 | 4.32× faster |
| 2D vector addition | existing row, tuple as right operand | 704.3 | 163.0 | 4.32× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,853.7 | 428.5 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 719.5 | 166.1 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 739.3 | 170.3 | 4.34× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,566.0 | 591.1 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 735.2 | 169.3 | 4.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 548.3 | 126.1 | 4.35× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,859.6 | 427.5 | 4.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.0 | 557.4 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,586.5 | 593.3 | 4.36× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 160,858.4 | 36,856.6 | 4.36× faster |
| logical and: int64 / int scalar | 576 elements | 1,918.8 | 439.4 | 4.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,842.5 | 650.9 | 4.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,539.9 | 581.0 | 4.37× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 210,453.1 | 48,065.2 | 4.38× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,991.3 | 1,595.7 | 4.38× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,852.3 | 1,334.9 | 4.38× faster |
| unravel index | 1,024 elements | 15,568.3 | 3,549.6 | 4.39× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,642.5 | 2,652.5 | 4.39× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 210,367.1 | 47,874.5 | 4.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,245.9 | 1,193.6 | 4.39× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,493.4 | 567.1 | 4.40× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,893.6 | 1,339.0 | 4.40× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,684.4 | 2,654.2 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,338.0 | 985.2 | 4.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 499,184.4 | 113,362.1 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 735.5 | 167.0 | 4.40× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,797.2 | 2,678.0 | 4.41× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,138.0 | 1,165.3 | 4.41× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,813.3 | 1,544.4 | 4.41× faster |
| 3D vector addition | existing row, tuple as right operand | 734.8 | 166.5 | 4.41× faster |
| in-place right shift | 3 elements | 869.5 | 197.0 | 4.41× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,749.4 | 1,753.5 | 4.42× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,267.3 | 1,191.4 | 4.42× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 649.4 | 146.8 | 4.42× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,890.3 | 1,331.9 | 4.42× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,556.6 | 72,189.4 | 4.43× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,931.5 | 1,339.5 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 733.8 | 165.7 | 4.43× faster |
| radians | 1,024 elements | 1,731.6 | 390.9 | 4.43× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,861.8 | 2,672.9 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,750.5 | 78,807.1 | 4.44× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,687.4 | 1,281.4 | 4.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 652.9 | 147.1 | 4.44× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,506.6 | 78,711.3 | 4.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,912.2 | 1,556.7 | 4.44× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,476,227.8 | 1,007,974.6 | 4.44× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 899,327.4 | 202,195.2 | 4.45× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 653.7 | 146.8 | 4.45× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,941.8 | 1,332.6 | 4.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,468.1 | 553.0 | 4.46× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,434.5 | 2,782.5 | 4.47× faster |
| in-place multiply | 3 elements | 883.6 | 197.7 | 4.47× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,503.4 | 1,006.1 | 4.48× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,497.4 | 71,350.6 | 4.48× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,504,168.4 | 1,005,007.0 | 4.48× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,951.9 | 435.5 | 4.48× faster |
| broadcast shapes | 3 elements | 1,124.7 | 250.7 | 4.49× faster |
| Arguments: index range | 512 × 3, float64 | 27,006.1 | 6,018.6 | 4.49× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,059.9 | 2,909.4 | 4.49× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,083.1 | 1,355.1 | 4.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,961.7 | 1,104.8 | 4.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,927.4 | 1,096.9 | 4.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,573.1 | 1,018.1 | 4.49× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 600,273.0 | 133,566.2 | 4.49× faster |
| broadcast shapes | 1,024 elements | 1,124.3 | 250.1 | 4.49× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,709.9 | 77,978.1 | 4.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,299.6 | 70,767.7 | 4.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,091.1 | 1,131.9 | 4.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 506,405.5 | 112,550.7 | 4.50× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,284.7 | 77,813.2 | 4.50× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,954.5 | 1,322.0 | 4.50× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 616,472.0 | 136,827.4 | 4.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,498.4 | 554.5 | 4.51× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,664.1 | 1,256.4 | 4.51× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,872.2 | 70,459.5 | 4.51× faster |
| rad2deg | 1,024 elements | 1,758.0 | 389.6 | 4.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,366.4 | 524.5 | 4.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,276.0 | 2,053.1 | 4.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,055.4 | 2,885.9 | 4.52× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 744,501.8 | 164,503.8 | 4.53× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,663.0 | 6,104.6 | 4.53× faster |
| deg2rad | 1,024 elements | 1,770.6 | 390.3 | 4.54× faster |
| moveaxis | 16 × 64 | 2,080.2 | 458.5 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,048.6 | 671.6 | 4.54× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,451.0 | 539.9 | 4.54× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,204.5 | 705.2 | 4.54× faster |
| moveaxis | 1 × 3 | 2,079.2 | 457.5 | 4.54× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,969.7 | 433.2 | 4.55× faster |
| 2D vector dot product | pre-existing rows | 534.7 | 117.6 | 4.55× faster |
| degrees | 1,024 elements | 1,774.1 | 389.8 | 4.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,079.2 | 1,115.7 | 4.55× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,253.9 | 1,813.0 | 4.55× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,386.6 | 304.5 | 4.55× faster |
| coplanar: integer points | 10,000 elements | 123,601.3 | 27,136.1 | 4.55× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,143.3 | 470.4 | 4.56× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,495,639.0 | 546,176.8 | 4.57× faster |
| 3D vector dot product | pre-existing rows | 539.0 | 117.9 | 4.57× faster |
| dot | 3 elements | 539.2 | 117.8 | 4.58× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,154.1 | 688.8 | 4.58× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,314.3 | 1,814.3 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,399.0 | 523.4 | 4.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,151.4 | 1,123.6 | 4.58× faster |
| ones like | 1,024 elements | 1,458.2 | 317.9 | 4.59× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,558.6 | 775.0 | 4.59× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,333.6 | 1,594.7 | 4.60× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,754.9 | 2,990.9 | 4.60× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,165.6 | 470.8 | 4.60× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 37,438.2 | 8,137.5 | 4.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,138.4 | 1,116.8 | 4.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,491.6 | 2,062.4 | 4.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,545.5 | 770.2 | 4.60× faster |
| isposinf | 3 elements | 1,568.6 | 339.6 | 4.62× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,599.0 | 2,938.6 | 4.63× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,472.9 | 318.0 | 4.63× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,767.1 | 1,243.8 | 4.64× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,954.0 | 1,283.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,460.0 | 744.5 | 4.65× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,641.6 | 782.5 | 4.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,047.5 | 654.5 | 4.66× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,349.0 | 718.3 | 4.66× faster |
| inner | 3 elements | 754.8 | 161.6 | 4.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 925,970.2 | 198,237.8 | 4.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 821.6 | 175.9 | 4.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 940,456.2 | 201,175.2 | 4.67× faster |
| array | 1,024 elements | 30,522.0 | 6,527.5 | 4.68× faster |
| meshgrid | two 32-element vectors | 11,947.8 | 2,553.4 | 4.68× faster |
| isclose | 1,024 elements | 17,289.6 | 3,689.9 | 4.69× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,345.0 | 711.8 | 4.70× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,544.6 | 6,707.9 | 4.70× faster |
| Arguments: fromiter count | 512 Python integers | 10,404.2 | 2,206.2 | 4.72× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,635.5 | 768.5 | 4.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,441.4 | 304.6 | 4.73× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,821,890.6 | 596,268.2 | 4.73× faster |
| Output reuse: radians | 512 × 3, float64 | 2,361.3 | 498.9 | 4.73× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,465.1 | 1,365.7 | 4.73× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 945,413.4 | 199,628.2 | 4.74× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,493.2 | 1,368.0 | 4.75× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,708,136.8 | 1,201,304.0 | 4.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,362.7 | 497.2 | 4.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,547.8 | 1,377.9 | 4.75× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,182.3 | 2,984.0 | 4.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,843.4 | 597.5 | 4.76× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,131.6 | 1,708.3 | 4.76× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,002.9 | 1,261.0 | 4.76× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,366.9 | 287.1 | 4.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,867.2 | 602.0 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,846.3 | 1,227.0 | 4.76× faster |
| in-place bitwise or | 3 elements | 862.4 | 180.9 | 4.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,967.0 | 1,041.0 | 4.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,513.5 | 1,364.0 | 4.78× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,605.2 | 1,382.6 | 4.78× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,590.5 | 1,797.1 | 4.78× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,568.9 | 64,093.4 | 4.78× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,592.5 | 64,097.9 | 4.78× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,618.3 | 1,381.8 | 4.79× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,170.3 | 1,705.7 | 4.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.4 | 487.1 | 4.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,486.2 | 1,353.8 | 4.79× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,678.0 | 350.2 | 4.79× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,874.5 | 1,642.7 | 4.79× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,394.2 | 7,383.0 | 4.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,867.9 | 1,222.7 | 4.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,124.6 | 651.0 | 4.80× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,571.2 | 1,368.3 | 4.80× faster |
| tile | 1,024 elements | 2,862.9 | 596.1 | 4.80× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,383.5 | 288.0 | 4.80× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,373.5 | 285.9 | 4.80× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,292.0 | 9,002.5 | 4.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,060.9 | 1,052.4 | 4.81× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 929,003.0 | 193,114.8 | 4.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,722.5 | 3,885.0 | 4.82× faster |
| fabs | 1,024 elements | 1,808.3 | 374.9 | 4.82× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,664,960.2 | 1,173,588.0 | 4.83× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,529.0 | 1,352.5 | 4.83× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,519.3 | 728.7 | 4.83× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,521.2 | 729.0 | 4.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,635.5 | 752.5 | 4.83× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,563.5 | 63,647.8 | 4.83× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,239.5 | 8,940.0 | 4.84× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,680.5 | 1,381.0 | 4.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,910.0 | 1,218.7 | 4.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,661.5 | 3,848.0 | 4.85× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,195.2 | 63,314.5 | 4.85× faster |
| Output reuse: clip | 8 × 3, float64 | 1,742.0 | 358.9 | 4.85× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,378.0 | 283.5 | 4.86× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,712.8 | 7,550.8 | 4.86× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,380.8 | 489.2 | 4.87× faster |
| in-place bitwise xor | 3 elements | 878.4 | 180.4 | 4.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,615.5 | 742.5 | 4.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,632.5 | 1,362.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,391.6 | 491.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,382.6 | 489.1 | 4.87× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,286.7 | 8,467.3 | 4.88× faster |
| in-place add | 3 elements | 888.9 | 182.1 | 4.88× faster |
| Output reuse: stack | 8 × 3, float64 | 2,218.9 | 454.0 | 4.89× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,394.0 | 285.0 | 4.89× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,324.1 | 474.6 | 4.90× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,248.0 | 8,825.9 | 4.90× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,059.8 | 8,784.3 | 4.90× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,661.2 | 1,358.1 | 4.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,506.1 | 510.5 | 4.91× faster |
| round | 3 elements | 902.6 | 183.7 | 4.91× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,185.4 | 1,664.2 | 4.92× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,116,138.8 | 429,992.6 | 4.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,897.9 | 385.5 | 4.92× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 29,416.5 | 5,971.9 | 4.93× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,074.5 | 1,637.5 | 4.93× faster |
| allclose | 1,024 elements | 19,262.2 | 3,905.8 | 4.93× faster |
| fromiter | 1,024 elements | 19,902.4 | 4,030.0 | 4.94× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 706,066.6 | 142,942.2 | 4.94× faster |
| in-place subtract | 3 elements | 894.9 | 181.0 | 4.94× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,544.3 | 36,289.4 | 4.95× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 29,329.8 | 5,924.7 | 4.95× faster |
| in-place bitwise and | 3 elements | 900.5 | 181.8 | 4.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,573.0 | 721.1 | 4.96× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,507.5 | 36,215.6 | 4.96× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,894.8 | 1,189.1 | 4.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,396.5 | 3,911.9 | 4.96× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 73,589.9 | 14,832.7 | 4.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,415.5 | 486.6 | 4.96× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,482.8 | 1,708.8 | 4.96× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 61,844.8 | 12,454.2 | 4.97× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 59,706.4 | 12,020.8 | 4.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,550.4 | 3,935.0 | 4.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,816,379.8 | 566,084.0 | 4.98× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 73,769.7 | 14,825.3 | 4.98× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,653.9 | 1,538.0 | 4.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,299.6 | 462.1 | 4.98× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,406.0 | 482.9 | 4.98× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,750.6 | 551.8 | 4.99× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,781.0 | 557.2 | 4.99× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,680.4 | 1,538.7 | 4.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,909.7 | 1,182.8 | 5.00× faster |
| broadcast to | 3 elements | 2,064.4 | 412.8 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,529.9 | 505.5 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,428.1 | 484.5 | 5.01× faster |
| in-place left shift | 3 elements | 914.0 | 182.1 | 5.02× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,615.7 | 6,895.1 | 5.02× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,314,133.6 | 460,819.2 | 5.02× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,467.0 | 490.9 | 5.03× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,397.5 | 477.1 | 5.03× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 29,661.9 | 5,902.1 | 5.03× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,481.0 | 493.5 | 5.03× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,409.0 | 479.0 | 5.03× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,453.0 | 487.5 | 5.03× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,433.4 | 483.5 | 5.03× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,633.6 | 11,826.0 | 5.04× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 29,735.8 | 5,894.9 | 5.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,760.8 | 547.2 | 5.05× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,316,939.2 | 459,008.8 | 5.05× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 83,817.6 | 16,580.6 | 5.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,589.7 | 1,302.1 | 5.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,425.0 | 479.2 | 5.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,144.1 | 4,569.0 | 5.07× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,784.3 | 549.5 | 5.07× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,165.0 | 8,498.9 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,475.1 | 487.1 | 5.08× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 42,970.1 | 8,451.8 | 5.08× faster |
| broadcast to | 1,024 elements | 2,084.7 | 409.8 | 5.09× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,075.4 | 8,850.1 | 5.09× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,346.6 | 8,900.1 | 5.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,170.0 | 4,547.5 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,383.8 | 466.5 | 5.11× faster |
| clip | 3 elements | 1,690.9 | 330.7 | 5.11× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,992.7 | 2,735.5 | 5.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,188.1 | 62,189.4 | 5.12× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,084.4 | 1,188.5 | 5.12× faster |
| amax | 3 elements | 1,204.6 | 235.3 | 5.12× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,220.7 | 62,035.1 | 5.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 85,973.0 | 16,737.3 | 5.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 85,102.7 | 16,556.7 | 5.14× faster |
| amin | 3 elements | 1,214.3 | 236.1 | 5.14× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 14,519.7 | 2,816.3 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,982.8 | 1,548.0 | 5.16× faster |
| Array protocol: repr | 1,024 int64 elements | 29,533.1 | 5,716.0 | 5.17× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,615.4 | 1,279.5 | 5.17× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,068.8 | 206.5 | 5.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,783.5 | 4,591.5 | 5.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,544.5 | 491.0 | 5.18× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,077.3 | 1,364.3 | 5.19× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,953.8 | 37,752.8 | 5.19× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,449.5 | 471.6 | 5.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,376.3 | 1,227.3 | 5.20× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,778.9 | 1,112.2 | 5.20× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 370,774.0 | 71,332.2 | 5.20× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,295.8 | 71,551.2 | 5.20× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,503.1 | 37,561.4 | 5.20× faster |
| indices | 32 × 32 | 3,212.7 | 617.1 | 5.21× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,409.9 | 1,230.6 | 5.21× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,104.8 | 1,362.0 | 5.22× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,120.3 | 1,364.2 | 5.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,124.0 | 597.9 | 5.23× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,138.4 | 1,365.9 | 5.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,070.2 | 1,352.0 | 5.23× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,928.2 | 71,492.0 | 5.23× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,280.7 | 37,311.3 | 5.23× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,441.8 | 1,230.6 | 5.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,100.6 | 1,356.1 | 5.24× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 373,253.0 | 71,262.2 | 5.24× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,818.0 | 1,110.2 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,944.5 | 752.5 | 5.24× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,243.7 | 1,189.6 | 5.25× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,260.4 | 1,192.1 | 5.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 87,912.3 | 16,688.4 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,442.5 | 463.6 | 5.27× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 198,669.5 | 37,674.3 | 5.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,344.5 | 4,614.9 | 5.28× faster |
| zeros like: dtype=bool | 512 elements | 1,096.0 | 207.6 | 5.28× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,828.4 | 2,429.5 | 5.28× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,329.7 | 5,161.0 | 5.30× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 33,905.8 | 6,397.0 | 5.30× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,752.9 | 2,403.7 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 1,060.2 | 199.8 | 5.31× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,824.5 | 1,284.5 | 5.31× faster |
| Output reuse: sum | 512 × 3, float64 | 8,825.4 | 1,660.5 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,799.1 | 714.6 | 5.32× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,451.7 | 2,341.1 | 5.32× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,139.2 | 1,715.9 | 5.33× faster |
| Output reuse: std | 512 × 3, float64 | 29,816.7 | 5,595.0 | 5.33× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,543.9 | 2,352.3 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 449.0 | 5.33× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,309.1 | 7,551.3 | 5.34× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,265.2 | 7,536.2 | 5.34× faster |
| cross | 1,024 × 3 | 22,787.7 | 4,258.0 | 5.35× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,557.1 | 1,037.0 | 5.36× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,568.4 | 1,037.5 | 5.37× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,965.3 | 2,783.2 | 5.38× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,656.3 | 2,346.4 | 5.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,792.3 | 1,072.5 | 5.40× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,578.0 | 2,328.5 | 5.40× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,125.9 | 1,132.3 | 5.41× faster |
| sum | 1,024 elements | 1,484.6 | 273.9 | 5.42× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,304.4 | 425.1 | 5.42× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,218.6 | 1,331.5 | 5.42× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,611.5 | 2,324.9 | 5.42× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,516.9 | 1,754.3 | 5.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,731.0 | 1,055.3 | 5.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,698.6 | 4,353.5 | 5.44× faster |
| zeros like: dtype=int | 8 elements | 1,053.6 | 193.4 | 5.45× faster |
| expand dims | 3 elements | 1,269.5 | 232.8 | 5.45× faster |
| zeros like: dtype=float | 8 elements | 1,054.7 | 193.3 | 5.46× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 341,384.0 | 62,499.7 | 5.46× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,054,799.0 | 925,151.6 | 5.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,686.5 | 674.5 | 5.47× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,058,384.0 | 924,825.8 | 5.47× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 16,050.1 | 2,933.4 | 5.47× faster |
| Arguments: std correction | 512 × 3, float64 | 29,467.0 | 5,382.1 | 5.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,434.6 | 1,175.0 | 5.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,490.0 | 2,280.1 | 5.48× faster |
| expand dims | 1,024 elements | 1,275.5 | 232.8 | 5.48× faster |
| integer operator.matmul | 3 elements, int64 | 754.7 | 137.4 | 5.49× faster |
| Arguments: split axis | 8 × 3, float64 | 5,579.9 | 1,015.6 | 5.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,030.6 | 4,372.0 | 5.50× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,557.0 | 1,737.0 | 5.50× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,274.0 | 413.0 | 5.51× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,085.2 | 560.1 | 5.51× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,775.7 | 5,405.0 | 5.51× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,284.4 | 232.8 | 5.52× faster |
| Output reuse: var | 512 × 3, float64 | 28,817.7 | 5,222.4 | 5.52× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,049.5 | 1,275.8 | 5.53× faster |
| Output reuse: amin | 512 × 3, float64 | 18,747.2 | 3,387.2 | 5.53× faster |
| Output reuse: amax | 512 × 3, float64 | 18,763.2 | 3,388.6 | 5.54× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,882.1 | 5,386.9 | 5.55× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,722.0 | 310.4 | 5.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,426.2 | 4,566.5 | 5.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,454.6 | 4,383.0 | 5.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,419.4 | 4,555.0 | 5.58× faster |
| integer true divide | 3 elements, int64 | 838.7 | 149.8 | 5.60× faster |
| integer divide | 3 elements, int64 | 841.1 | 149.8 | 5.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,742.4 | 487.7 | 5.62× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 89,728.7 | 15,951.2 | 5.63× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,955.1 | 1,236.1 | 5.63× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,103.2 | 4,458.6 | 5.63× faster |
| Arguments: split axis | 512 × 3, float64 | 5,591.2 | 992.4 | 5.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,830.4 | 1,034.6 | 5.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,788.0 | 672.1 | 5.64× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,730.5 | 1,015.8 | 5.64× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,728.1 | 58,591.0 | 5.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,704.0 | 1,187.6 | 5.65× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,700.0 | 58,745.6 | 5.65× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,249.5 | 5,530.8 | 5.65× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,223.1 | 58,440.7 | 5.65× faster |
| outer | 3 elements | 1,701.6 | 300.9 | 5.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,679.6 | 4,354.4 | 5.67× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,950.6 | 58,556.7 | 5.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,786.2 | 5,067.8 | 5.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,655.1 | 5,569.3 | 5.68× faster |
| Arguments: var correction | 512 × 3, float64 | 28,529.0 | 5,012.3 | 5.69× faster |
| zeros like: dtype=float | 512 elements | 1,274.3 | 223.7 | 5.70× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 90,893.3 | 15,941.2 | 5.70× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,985.5 | 1,224.7 | 5.70× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,894.6 | 1,383.3 | 5.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,279.5 | 4,600.5 | 5.71× faster |
| operator.matmul | 3 elements | 779.0 | 135.9 | 5.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,867.5 | 674.4 | 5.73× faster |
| zeros like: dtype=int | 512 elements | 1,288.6 | 224.7 | 5.74× faster |
| linspace: dtype=bool | 512 samples | 6,350.9 | 1,105.7 | 5.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,305.3 | 5,449.9 | 5.74× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,243.0 | 216.1 | 5.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,844.8 | 494.3 | 5.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,748.5 | 303.6 | 5.76× faster |
| Output reuse: all | 8 × 3, float64 | 1,756.4 | 304.6 | 5.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,485.9 | 5,454.5 | 5.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,554.5 | 4,592.9 | 5.78× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,666.5 | 806.7 | 5.78× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,009.1 | 1,384.0 | 5.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,190.9 | 378.6 | 5.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,866.3 | 1,358.9 | 5.79× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,235.3 | 2,111.6 | 5.79× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,788.8 | 308.7 | 5.79× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,960.8 | 4,995.6 | 5.80× faster |
| 3D vector squared length | pre-existing rows | 597.0 | 102.7 | 5.81× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,731.0 | 3,393.3 | 5.81× faster |
| Array method: mean | 1,024 elements | 2,368.1 | 407.2 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,849.4 | 317.2 | 5.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,644.3 | 796.5 | 5.83× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,113.9 | 1,390.0 | 5.84× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,694.0 | 289.9 | 5.84× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,012.0 | 5,133.5 | 5.85× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,902.1 | 1,351.1 | 5.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,181.5 | 5,323.6 | 5.86× faster |
| squared length | 3 elements | 599.9 | 102.4 | 5.86× faster |
| 2D vector squared length | pre-existing rows | 600.9 | 102.2 | 5.88× faster |
| random.randint | 1,024 elements | 11,622.5 | 1,974.6 | 5.89× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,946.4 | 1,348.2 | 5.89× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,479.5 | 2,115.9 | 5.90× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,906.9 | 323.2 | 5.90× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 47,848.5 | 8,078.4 | 5.92× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 47,932.8 | 8,088.4 | 5.93× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,666.1 | 5,340.8 | 5.93× faster |
| ones like | 3 elements | 1,077.7 | 181.2 | 5.95× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,646.0 | 15,219.4 | 5.96× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,710.8 | 2,133.4 | 5.96× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,277.1 | 5,245.0 | 5.96× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,109.3 | 4,035.2 | 5.97× faster |
| array split | 1,024 elements | 5,737.8 | 959.5 | 5.98× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,191.2 | 5,209.2 | 5.99× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,345.4 | 15,080.7 | 5.99× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,363.5 | 5,230.4 | 6.00× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,804.6 | 2,135.1 | 6.00× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,850.3 | 474.8 | 6.00× faster |
| argwhere | 3 elements | 1,876.3 | 312.4 | 6.01× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,520.0 | 15,062.4 | 6.01× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,816.4 | 468.5 | 6.01× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,881.6 | 312.5 | 6.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,691.0 | 15,053.4 | 6.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,212.3 | 14,968.0 | 6.03× faster |
| split | 1,024 elements | 6,225.6 | 1,031.5 | 6.04× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,201.5 | 364.5 | 6.04× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,905.5 | 481.0 | 6.04× faster |
| Output reuse: amin | 8 × 3, float64 | 1,999.1 | 330.9 | 6.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,417.3 | 14,954.7 | 6.05× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,829.1 | 3,274.7 | 6.06× faster |
| Output reuse: amax | 8 × 3, float64 | 2,009.7 | 331.8 | 6.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,228.0 | 14,890.1 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,870.4 | 308.2 | 6.07× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,670.1 | 9,996.0 | 6.07× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,253.0 | 14,864.3 | 6.07× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 18,125.3 | 2,983.6 | 6.08× faster |
| Output reuse: mean | 512 × 3, float64 | 11,580.9 | 1,904.4 | 6.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,929.2 | 810.3 | 6.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,209.6 | 362.9 | 6.09× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,859.2 | 304.6 | 6.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 59,667.5 | 9,726.2 | 6.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 379,508.4 | 61,744.5 | 6.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,487.1 | 404.3 | 6.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,542.2 | 9,659.7 | 6.16× faster |
| Arguments: unique options | 512 elements | 31,137.5 | 5,046.8 | 6.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 385,477.4 | 62,476.2 | 6.17× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,237.8 | 3,278.9 | 6.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,487.6 | 402.9 | 6.17× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,680.7 | 60,519.9 | 6.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 385,616.5 | 62,449.1 | 6.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,946.9 | 60,505.5 | 6.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,057.8 | 60,475.1 | 6.19× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,706.6 | 60,374.0 | 6.19× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,769.3 | 60,334.1 | 6.19× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,325.6 | 60,332.9 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,212.0 | 356.5 | 6.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,490.0 | 400.6 | 6.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,845.3 | 295.8 | 6.24× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,182.1 | 349.6 | 6.24× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,108.9 | 817.6 | 6.25× faster |
| ones | 3 elements | 790.9 | 126.3 | 6.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,790.0 | 445.5 | 6.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,199.4 | 350.5 | 6.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,473.3 | 9,632.6 | 6.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,834.7 | 292.2 | 6.28× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,283.0 | 522.7 | 6.28× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 260,326.5 | 41,278.3 | 6.31× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,802.9 | 442.5 | 6.33× faster |
| meshgrid | two 3-element vectors | 10,614.8 | 1,673.3 | 6.34× faster |
| split | 3 elements | 5,566.0 | 875.4 | 6.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,267.5 | 356.6 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,076.7 | 326.3 | 6.36× faster |
| integer operator.true divide | 3 elements, int64 | 867.6 | 136.2 | 6.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,463.0 | 386.5 | 6.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,208.5 | 346.0 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,119.5 | 331.9 | 6.39× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,208.9 | 53,423.0 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,601.5 | 1,342.4 | 6.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,129.5 | 4,076.0 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,132.0 | 332.0 | 6.42× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,407.3 | 9,717.4 | 6.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,295.3 | 9,682.5 | 6.43× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,334.6 | 3,159.6 | 6.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,373.5 | 368.5 | 6.44× faster |
| array split | 3 elements | 5,013.9 | 775.9 | 6.46× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,183.9 | 53,413.7 | 6.46× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,382.0 | 368.6 | 6.46× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,145.9 | 332.0 | 6.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,363.6 | 53,417.1 | 6.47× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,331.4 | 360.5 | 6.47× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,441.5 | 377.5 | 6.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 340,990.9 | 52,687.7 | 6.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 377,919.1 | 58,392.5 | 6.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,132.5 | 3,263.0 | 6.48× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,054.5 | 317.1 | 6.48× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,154.4 | 332.5 | 6.48× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,425.5 | 682.0 | 6.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,368.6 | 365.0 | 6.49× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,620.1 | 1,173.0 | 6.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,199.6 | 3,263.5 | 6.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,410.0 | 370.4 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,781.0 | 1,349.0 | 6.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,621.0 | 709.6 | 6.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,548.1 | 698.0 | 6.52× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,396.4 | 366.9 | 6.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,460.0 | 2,823.0 | 6.54× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,576.1 | 1,158.1 | 6.54× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,314.0 | 353.0 | 6.56× faster |
| Arguments: interp period | 8 elements | 8,852.0 | 1,348.4 | 6.56× faster |
| matmul | 3 elements | 792.9 | 120.7 | 6.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,256.5 | 343.4 | 6.57× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,295.8 | 52,702.9 | 6.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,375.0 | 361.1 | 6.58× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,197.5 | 52,613.9 | 6.58× faster |
| zeros like | 1,024 elements | 1,181.9 | 179.5 | 6.59× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,289.5 | 347.5 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,899.0 | 591.5 | 6.59× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,873.3 | 1,194.2 | 6.59× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,407.0 | 365.1 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,401.5 | 363.9 | 6.60× faster |
| any | 3 elements | 1,744.8 | 264.4 | 6.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,525.0 | 1,289.0 | 6.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,570.0 | 690.9 | 6.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,476.0 | 2,791.4 | 6.62× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,918.8 | 440.8 | 6.62× faster |
| outer | 1,024 elements | 12,298.5 | 1,856.5 | 6.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,395.6 | 361.6 | 6.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,329.5 | 502.4 | 6.63× faster |
| isneginf | 3 elements | 1,232.4 | 185.6 | 6.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,441.5 | 367.5 | 6.64× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 388,135.9 | 58,424.6 | 6.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,164.1 | 626.7 | 6.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,273.0 | 342.0 | 6.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,600.7 | 9,719.3 | 6.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,887.6 | 2,841.5 | 6.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,353.9 | 353.9 | 6.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,251.9 | 338.5 | 6.65× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,751.3 | 9,732.9 | 6.65× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 387,929.6 | 58,295.7 | 6.65× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 381,787.5 | 57,268.0 | 6.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,449.0 | 366.9 | 6.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,314.0 | 943.5 | 6.69× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,460.4 | 367.5 | 6.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,935.0 | 2,824.5 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,309.0 | 344.0 | 6.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,327.1 | 3,175.5 | 6.72× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,147.8 | 170.8 | 6.72× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,443.0 | 363.0 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,835.4 | 569.4 | 6.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,644.7 | 51,125.5 | 6.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,358.5 | 349.6 | 6.75× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,601.6 | 385.5 | 6.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,418.1 | 358.0 | 6.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,667.4 | 3,059.5 | 6.76× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,062.8 | 453.3 | 6.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,819.0 | 3,079.5 | 6.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,354.4 | 347.5 | 6.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,314.6 | 341.6 | 6.78× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,526.7 | 372.8 | 6.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,377.1 | 350.1 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,252.5 | 331.6 | 6.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,259.6 | 332.5 | 6.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,515.9 | 370.1 | 6.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,312.6 | 339.6 | 6.81× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,208.5 | 471.0 | 6.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,566.5 | 963.5 | 6.82× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,123.2 | 457.9 | 6.82× faster |
| determinant | 3 × 3 | 2,333.0 | 341.8 | 6.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,303.0 | 337.4 | 6.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,458.5 | 3,289.4 | 6.83× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,283.8 | 1,212.5 | 6.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,128.4 | 311.5 | 6.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,336.9 | 3,122.0 | 6.83× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,096.5 | 599.4 | 6.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,899.8 | 60,533.3 | 6.84× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,314.8 | 60,585.3 | 6.84× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,229.2 | 60,553.2 | 6.84× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,722.6 | 398.0 | 6.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,496.4 | 60,560.7 | 6.84× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,861.5 | 271.8 | 6.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,488.0 | 363.1 | 6.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,667.5 | 3,304.6 | 6.86× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,741.1 | 60,451.9 | 6.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,340.4 | 341.1 | 6.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 415,129.8 | 60,477.6 | 6.86× faster |
| linalg.det | 3 × 3 | 2,345.6 | 341.4 | 6.87× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 345,923.0 | 50,296.5 | 6.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,284.5 | 332.0 | 6.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,354.0 | 342.0 | 6.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,385.0 | 346.5 | 6.88× faster |
| Output reuse: prod | 512 × 3, float64 | 8,549.0 | 1,241.3 | 6.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,154.7 | 3,205.6 | 6.91× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 168,260.7 | 24,335.8 | 6.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,395.5 | 346.5 | 6.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,404.1 | 347.6 | 6.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,404.6 | 347.6 | 6.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.9 | 346.6 | 6.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,284.5 | 329.6 | 6.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,293.1 | 330.5 | 6.94× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 168,221.7 | 24,235.1 | 6.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,910.0 | 1,283.5 | 6.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,402.0 | 346.0 | 6.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,391.1 | 3,213.5 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,363.0 | 338.5 | 6.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,353.5 | 337.1 | 6.98× faster |
| nanmin | 1,024 elements, finite/NaN | 2,784.9 | 398.8 | 6.98× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,088.7 | 298.6 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,393.6 | 342.0 | 7.00× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,298.9 | 328.4 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,362.5 | 337.5 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,454.0 | 350.2 | 7.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,341.5 | 334.0 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,289.4 | 326.4 | 7.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,607.9 | 371.6 | 7.02× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,743.1 | 1,672.7 | 7.02× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,771.9 | 1,676.2 | 7.02× faster |
| nanmax | 1,024 elements, finite/NaN | 2,830.1 | 402.4 | 7.03× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,510.5 | 356.9 | 7.03× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,846.0 | 404.2 | 7.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,354.5 | 333.9 | 7.05× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,726.2 | 9,601.0 | 7.05× faster |
| diagflat | 32 elements | 4,190.0 | 589.9 | 7.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,617.5 | 368.5 | 7.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,463.0 | 346.6 | 7.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,420.4 | 340.5 | 7.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,715.6 | 381.0 | 7.13× faster |
| mean: empty rows | 576 elements | 7,234.3 | 1,014.0 | 7.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,468.5 | 346.0 | 7.13× faster |
| indices | 2 × 2 | 2,251.7 | 315.6 | 7.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,817.5 | 1,656.1 | 7.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,295.0 | 321.4 | 7.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,473.1 | 346.0 | 7.15× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,719.1 | 240.1 | 7.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,395.6 | 334.5 | 7.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,324.6 | 324.4 | 7.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,306.4 | 321.1 | 7.18× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,357.4 | 328.1 | 7.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,774.4 | 385.9 | 7.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,572.4 | 1,191.0 | 7.20× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,796.2 | 1,638.6 | 7.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,517.4 | 349.5 | 7.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,338.0 | 324.1 | 7.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,453.7 | 9,623.4 | 7.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,686.6 | 3,140.9 | 7.22× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,862.4 | 1,642.2 | 7.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,068.9 | 3,193.6 | 7.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,315.5 | 320.5 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,325.0 | 321.5 | 7.23× faster |
| cumsum | 3 elements | 1,299.3 | 179.6 | 7.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 387.0 | 7.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,397.5 | 330.5 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,352.1 | 324.0 | 7.26× faster |
| all | 3 elements | 1,621.6 | 223.0 | 7.27× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,365.9 | 325.0 | 7.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,526.0 | 346.6 | 7.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,505.5 | 343.0 | 7.31× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,914.7 | 1,630.4 | 7.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,588.0 | 353.6 | 7.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,553.6 | 348.5 | 7.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,430.1 | 331.6 | 7.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,572.9 | 350.9 | 7.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,530.6 | 344.9 | 7.34× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,433.5 | 330.0 | 7.37× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,727.3 | 369.3 | 7.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,430.1 | 329.0 | 7.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,598.4 | 1,164.0 | 7.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,322.5 | 314.1 | 7.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,556.4 | 345.5 | 7.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,427.0 | 327.9 | 7.40× faster |
| linspace: dtype=int64 | 8 samples | 5,817.0 | 783.6 | 7.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,464.0 | 331.7 | 7.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,916.0 | 660.0 | 7.45× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,853.0 | 383.0 | 7.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,054.5 | 678.5 | 7.45× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,526.6 | 339.0 | 7.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,950.4 | 528.5 | 7.47× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,551.9 | 341.0 | 7.48× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,897.0 | 520.1 | 7.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,311.5 | 307.5 | 7.52× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 3,618.4 | 480.8 | 7.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,350.4 | 312.0 | 7.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,929.1 | 388.0 | 7.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,362.5 | 312.6 | 7.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,540.5 | 336.0 | 7.56× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,981.1 | 262.0 | 7.56× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 182,047.6 | 24,020.7 | 7.58× faster |
| diagflat | 3 elements | 3,624.5 | 477.8 | 7.59× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,461.0 | 323.1 | 7.62× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,383.5 | 312.6 | 7.63× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 182,155.9 | 23,880.8 | 7.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,956.0 | 649.1 | 7.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,817.5 | 499.4 | 7.64× faster |
| interp.periodic | 3 elements | 8,916.0 | 1,164.9 | 7.65× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 24,861.0 | 3,240.8 | 7.67× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,505.3 | 717.3 | 7.68× faster |
| nansum | 1,024 elements, finite/NaN | 6,938.2 | 902.0 | 7.69× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,578.2 | 724.8 | 7.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,633.5 | 342.0 | 7.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,555.7 | 60,575.8 | 7.70× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,370.4 | 60,630.0 | 7.71× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,367.6 | 7,960.4 | 7.71× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,262.5 | 60,581.5 | 7.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,580.9 | 334.6 | 7.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,487.6 | 322.5 | 7.71× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,915.5 | 60,464.2 | 7.72× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,043.4 | 60,439.9 | 7.73× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,462.3 | 60,404.7 | 7.74× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,459.1 | 8,069.0 | 7.74× faster |
| any | 1,024 elements | 2,046.6 | 264.0 | 7.75× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,727.0 | 1,383.1 | 7.76× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,736.3 | 1,384.2 | 7.76× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,751.4 | 1,385.2 | 7.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,717.3 | 1,377.4 | 7.78× faster |
| tile | 3 elements | 2,339.7 | 300.3 | 7.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.5 | 331.6 | 7.79× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,682.7 | 1,369.1 | 7.80× faster |
| random.uniform | 3 elements | 1,742.3 | 222.7 | 7.82× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,710.2 | 1,357.8 | 7.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,457.1 | 310.5 | 7.91× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 314,396.2 | 39,623.6 | 7.93× faster |
| Array method: mean | 3 elements | 2,002.6 | 250.2 | 8.00× faster |
| mean | 1,024 elements | 2,579.2 | 319.6 | 8.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,491.4 | 804.0 | 8.07× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,634.4 | 324.3 | 8.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,117.1 | 382.5 | 8.15× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 325,845.2 | 39,816.7 | 8.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,656.5 | 811.9 | 8.20× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,313.1 | 279.7 | 8.27× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,007.0 | 603.1 | 8.30× faster |
| prod | 3 elements | 1,270.7 | 152.9 | 8.31× faster |
| zeros like | 3 elements | 929.8 | 111.8 | 8.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,021.9 | 363.4 | 8.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,432.5 | 2,085.9 | 8.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,298.0 | 39,880.8 | 8.36× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,026.4 | 7,530.9 | 8.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,851.0 | 459.5 | 8.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,381.3 | 39,749.6 | 8.39× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,366.6 | 39,718.3 | 8.39× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 10,984.8 | 1,306.6 | 8.41× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,553.4 | 2,442.7 | 8.41× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,541.5 | 39,589.5 | 8.42× faster |
| linspace: endpoint=False | 512 samples | 4,830.4 | 573.3 | 8.43× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,703.4 | 7,557.3 | 8.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,343.6 | 39,283.2 | 8.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,303.5 | 389.5 | 8.48× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,545.3 | 2,414.1 | 8.51× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,548.2 | 39,041.4 | 8.52× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,657.1 | 9,578.0 | 8.53× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,655.1 | 307.8 | 8.63× faster |
| nanmax | 3 elements, finite/NaN | 2,430.7 | 280.7 | 8.66× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,114.3 | 705.8 | 8.66× faster |
| linspace: dtype=bool | 8 samples | 5,458.8 | 629.1 | 8.68× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,351.6 | 385.9 | 8.68× faster |
| nanmin | 3 elements, finite/NaN | 2,428.5 | 279.0 | 8.70× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 157,986.8 | 18,140.1 | 8.71× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,495.8 | 171.7 | 8.71× faster |
| linspace | 1,024 elements | 5,462.4 | 624.2 | 8.75× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,333.0 | 723.3 | 8.76× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,509.1 | 5,980.3 | 8.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,762.5 | 314.1 | 8.80× faster |
| cumprod | 3 elements | 1,244.1 | 140.7 | 8.84× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,599.5 | 1,422.0 | 8.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,616.9 | 2,099.0 | 8.87× faster |
| Output reuse: sum | 8 × 3, float64 | 1,738.5 | 195.8 | 8.88× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,787.1 | 2,111.5 | 8.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,470.0 | 499.4 | 8.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,254.2 | 2,256.5 | 8.98× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,714.9 | 1,416.1 | 8.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,858.0 | 2,095.9 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,835.1 | 315.0 | 9.00× faster |
| roll | 1,024 elements | 6,166.3 | 682.0 | 9.04× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,133,221.4 | 560,777.2 | 9.15× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 89,623.5 | 9,766.9 | 9.18× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,873.6 | 1,293.2 | 9.18× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 39,815.1 | 4,330.0 | 9.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,986.1 | 324.1 | 9.21× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,888.9 | 1,282.7 | 9.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,939.6 | 316.1 | 9.30× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,416.2 | 7,327.6 | 9.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,030.0 | 1,814.0 | 9.39× faster |
| linspace: endpoint=False | 8 samples | 4,051.1 | 430.0 | 9.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 743,382.1 | 78,854.6 | 9.43× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 743,235.7 | 78,833.7 | 9.43× faster |
| linspace: retstep=True | 512 samples | 5,541.7 | 587.3 | 9.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 744,066.6 | 78,813.4 | 9.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,971.4 | 314.6 | 9.45× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 743,823.7 | 78,622.1 | 9.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,031.0 | 320.1 | 9.47× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 744,306.0 | 78,530.6 | 9.48× faster |
| linspace: subnormal scalar endpoints | 8 samples | 5,779.1 | 609.5 | 9.48× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 744,870.5 | 78,520.9 | 9.49× faster |
| Output reuse: prod | 8 × 3, float64 | 1,710.6 | 179.8 | 9.51× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,931.1 | 7,346.9 | 9.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,327.6 | 453.4 | 9.54× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 173,796.9 | 18,157.7 | 9.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,435.7 | 149.9 | 9.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,643.0 | 484.6 | 9.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,480.8 | 885.1 | 9.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,795.4 | 2,062.7 | 9.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,964.9 | 410.0 | 9.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,877.1 | 297.4 | 9.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,826.6 | 395.0 | 9.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,109.4 | 2,068.3 | 9.72× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,972.9 | 202.9 | 9.72× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,859,701.4 | 1,114,890.8 | 9.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,686.5 | 1,812.0 | 9.76× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,540.7 | 564.2 | 9.82× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,517,236.8 | 561,681.2 | 9.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,173.9 | 1,748.0 | 9.83× faster |
| Arguments: unique equal nan | 8 elements | 8,075.2 | 819.4 | 9.85× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,493.7 | 5,318.6 | 9.87× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,646.0 | 772.9 | 9.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,903.5 | 1,403.0 | 9.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,427.6 | 143.9 | 9.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,167.5 | 319.0 | 9.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,175.6 | 519.9 | 9.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,015.5 | 503.6 | 9.96× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,190.7 | 6,125.7 | 9.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,855.1 | 384.1 | 10.04× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,372.2 | 1,431.4 | 10.04× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,752.9 | 6,048.5 | 10.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,652.5 | 461.6 | 10.08× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,677.7 | 265.3 | 10.09× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,032.8 | 498.5 | 10.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,910.5 | 485.0 | 10.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,503.5 | 441.0 | 10.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,405,873.6 | 1,115,201.2 | 10.23× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,578.6 | 6,112.5 | 10.24× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,632.3 | 15,070.4 | 10.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,035.5 | 1,855.1 | 10.26× faster |
| linspace: dtype=float64 | 512 samples | 5,880.6 | 571.9 | 10.28× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,350.8 | 6,044.2 | 10.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,721.6 | 454.0 | 10.40× faster |
| sum | 3 elements | 1,232.9 | 118.4 | 10.41× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 4,982.8 | 477.5 | 10.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 154,411.7 | 14,797.6 | 10.43× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,720.4 | 259.8 | 10.47× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 4,697.6 | 448.0 | 10.49× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,194.7 | 208.9 | 10.51× faster |
| linspace: retstep=True | 8 samples | 4,725.2 | 447.3 | 10.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.5 | 454.0 | 10.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,615.1 | 529.6 | 10.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,277.0 | 5,390.3 | 10.63× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,884.5 | 2,620.0 | 10.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.6 | 441.6 | 10.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,959.4 | 5,322.5 | 10.70× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,278.6 | 5,418.1 | 10.76× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,758.0 | 721.2 | 10.76× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,859.9 | 5,317.9 | 10.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,957.5 | 453.8 | 10.93× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 667,449.3 | 61,083.8 | 10.93× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 668,849.7 | 61,144.5 | 10.94× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,373.2 | 399.6 | 10.94× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 664,796.5 | 60,696.3 | 10.95× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,428.6 | 769.4 | 10.95× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,803.1 | 438.2 | 10.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 668,631.5 | 60,963.0 | 10.97× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 666,902.1 | 60,723.2 | 10.98× faster |
| in-place mod | 1,024 elements | 9,027.4 | 821.0 | 11.00× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 667,240.0 | 60,663.7 | 11.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,536.5 | 500.0 | 11.07× faster |
| Arguments: size axis | 512 × 3, float64 | 1,753.8 | 156.3 | 11.22× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,623.6 | 768.6 | 11.22× faster |
| roll | 3 elements | 5,566.2 | 492.9 | 11.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,983.0 | 351.9 | 11.32× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,368.9 | 562.5 | 11.32× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,420.5 | 125.0 | 11.36× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,968.0 | 170.6 | 11.54× faster |
| sum | 16,384 values, packed bool | 9,482.9 | 816.8 | 11.61× faster |
| Arguments: size axis | 8 × 3, float64 | 1,699.2 | 145.9 | 11.64× faster |
| linspace: dtype=float64 | 8 samples | 5,009.7 | 429.1 | 11.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,736.3 | 145.1 | 11.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,553.5 | 379.5 | 12.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,652.1 | 385.0 | 12.08× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,240.7 | 1,012.9 | 12.08× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,775.2 | 146.8 | 12.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,796.0 | 477.5 | 12.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 28,878.6 | 2,371.3 | 12.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,753.5 | 472.1 | 12.19× faster |
| Arguments: unique options | 8 elements | 16,835.6 | 1,380.3 | 12.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,557.3 | 1,432.7 | 12.25× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,632.2 | 377.3 | 12.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,663.6 | 455.2 | 12.44× faster |
| nansum | 3 elements, finite/NaN | 3,463.7 | 278.3 | 12.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,592.8 | 1,009.4 | 12.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 29,471.5 | 2,355.9 | 12.51× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,643.3 | 1,010.4 | 12.51× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,551.4 | 442.0 | 12.56× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,016.5 | 396.2 | 12.66× faster |
| Output reuse: var | 8 × 3, float64 | 9,684.5 | 763.7 | 12.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,662.9 | 1,226.4 | 12.77× faster |
| distance | 3 elements | 1,542.7 | 120.0 | 12.86× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,390.6 | 1,577.1 | 12.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,191.0 | 399.0 | 13.01× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,976.2 | 381.4 | 13.05× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,135.1 | 20,832.1 | 13.11× faster |
| linspace | 3 elements | 4,301.5 | 328.0 | 13.11× faster |
| 2D vector distance | pre-existing rows | 1,569.2 | 118.1 | 13.29× faster |
| 3D vector length (norm) | pre-existing rows | 1,024.9 | 77.1 | 13.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,921.3 | 368.6 | 13.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,109.0 | 382.4 | 13.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,528.3 | 1,008.8 | 13.41× faster |
| Output reuse: std | 8 × 3, float64 | 10,197.1 | 760.0 | 13.42× faster |
| 3D vector distance | pre-existing rows | 1,612.7 | 119.7 | 13.47× faster |
| mean | 3 elements | 2,291.6 | 170.0 | 13.48× faster |
| 3D vector squared distance | pre-existing rows | 1,016.9 | 75.3 | 13.50× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 32,599.5 | 2,403.7 | 13.56× faster |
| squared distance | 3 elements | 1,024.9 | 75.2 | 13.63× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,954.8 | 730.3 | 13.63× faster |
| 2D vector squared distance | pre-existing rows | 1,019.7 | 74.7 | 13.65× faster |
| linalg.norm | 3 elements | 1,008.8 | 73.9 | 13.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,028.1 | 366.0 | 13.74× faster |
| unique: axis=0, return counts | 512 × 2 | 194,849.4 | 14,164.2 | 13.76× faster |
| Arguments: var correction | 8 × 3, float64 | 9,718.6 | 703.2 | 13.82× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,271.3 | 1,392.1 | 13.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,456.7 | 321.3 | 13.87× faster |
| 2D vector length (norm) | pre-existing rows | 1,026.3 | 73.3 | 14.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,116.1 | 362.4 | 14.12× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 176,939.6 | 12,509.1 | 14.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,791.1 | 338.0 | 14.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,925.5 | 347.0 | 14.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,947.4 | 348.4 | 14.20× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 84,447.4 | 5,903.7 | 14.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,050.0 | 352.9 | 14.31× faster |
| var | 1,024 elements | 10,514.9 | 734.2 | 14.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,735.4 | 397.9 | 14.41× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,651.6 | 321.8 | 14.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,600.6 | 731.2 | 14.50× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,602.2 | 1,487.6 | 14.52× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,583.0 | 382.5 | 14.59× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 895,678.2 | 61,302.2 | 14.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,309.5 | 773.9 | 14.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,806.0 | 328.6 | 14.62× faster |
| unique: axis=0, return index | 512 × 2 | 208,902.6 | 14,186.6 | 14.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,608.0 | 379.5 | 14.78× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 88,910.3 | 6,011.7 | 14.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,852.5 | 393.4 | 14.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,524.5 | 370.4 | 14.91× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,726.9 | 650.4 | 14.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,481.1 | 366.0 | 14.98× faster |
| random.randint | 3 elements | 4,090.7 | 272.8 | 15.00× faster |
| normalize | 3 elements | 1,741.2 | 116.0 | 15.01× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 861,484.2 | 57,151.2 | 15.07× faster |
| std | 1,024 elements | 11,158.2 | 736.0 | 15.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,249.4 | 412.1 | 15.16× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,406.4 | 356.0 | 15.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,351.6 | 352.0 | 15.20× faster |
| Arguments: std correction | 8 × 3, float64 | 10,216.9 | 672.0 | 15.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,840.5 | 778.5 | 15.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,415.5 | 355.4 | 15.24× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,633.0 | 366.5 | 15.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,067.0 | 780.9 | 15.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,065.0 | 716.0 | 15.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,476.1 | 353.9 | 15.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,006.5 | 709.3 | 15.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,174.5 | 717.0 | 15.58× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,054.2 | 322.4 | 15.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,731.6 | 365.4 | 15.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,742.0 | 747.4 | 15.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,369.0 | 14,597.8 | 15.71× faster |
| 3D vector normalization | pre-existing rows | 1,811.6 | 115.3 | 15.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,337.5 | 338.5 | 15.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,262.5 | 714.1 | 15.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,495.0 | 726.1 | 15.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,211.5 | 392.1 | 15.84× faster |
| sum | 128 values, packed bool | 1,898.0 | 119.6 | 15.87× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,300.9 | 647.4 | 15.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,628.6 | 349.5 | 16.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,751.0 | 791.2 | 16.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,830.1 | 734.0 | 16.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,997.5 | 679.6 | 16.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,798.1 | 664.5 | 16.25× faster |
| 2D vector normalization | pre-existing rows | 1,862.3 | 114.6 | 16.26× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 963,224.6 | 59,140.8 | 16.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,162.5 | 744.8 | 16.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,526.9 | 338.4 | 16.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,691.9 | 769.5 | 16.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,403.5 | 750.5 | 16.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,712.4 | 705.0 | 16.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,740.0 | 345.1 | 16.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,124.5 | 663.0 | 16.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,999.2 | 769.5 | 16.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,882.5 | 812.6 | 17.08× faster |
| unique: return counts | 8 elements | 8,428.8 | 492.8 | 17.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,458.5 | 785.9 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,210.5 | 712.6 | 17.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,033.4 | 751.5 | 17.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,947.9 | 746.1 | 17.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,902.0 | 683.9 | 17.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,214.1 | 700.9 | 17.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,422.0 | 655.1 | 17.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,944.5 | 738.0 | 17.54× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 967,728.6 | 55,131.0 | 17.55× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,846.0 | 1,979.2 | 17.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,125.0 | 688.5 | 17.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,889.5 | 390.0 | 17.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,067.0 | 678.0 | 17.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,843.5 | 720.5 | 17.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,596.1 | 762.2 | 17.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,478.0 | 698.5 | 17.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,851.0 | 661.9 | 17.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,705.5 | 708.5 | 17.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,593.5 | 646.5 | 17.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,803.1 | 378.5 | 17.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,102.1 | 708.5 | 18.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,695.1 | 740.1 | 18.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,540.0 | 676.5 | 18.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,741.4 | 687.1 | 18.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,940.5 | 693.0 | 18.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,576.5 | 723.9 | 18.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,651.6 | 674.5 | 18.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,195.6 | 702.5 | 18.79× faster |
| Output reuse: mean | 8 × 3, float64 | 3,874.1 | 204.5 | 18.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,488.1 | 711.4 | 18.96× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,445.4 | 1,178.5 | 19.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,548.4 | 709.9 | 19.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,322.5 | 698.0 | 19.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,687.1 | 709.4 | 19.29× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,414.3 | 730.8 | 19.72× faster |
| Array protocol: contains | 3 int64 elements | 1,360.3 | 68.5 | 19.87× faster |
| coplanar: integer points | 576 elements | 33,432.5 | 1,625.2 | 20.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,810.5 | 130.3 | 21.58× faster |
| var | 3 elements | 8,771.0 | 364.9 | 24.04× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 16,883.6 | 680.2 | 24.82× faster |
| std | 3 elements | 9,321.3 | 368.5 | 25.29× faster |
| unique: axis=0, return index | 8 × 2 | 32,225.7 | 1,257.5 | 25.63× faster |
| allclose | 3 elements | 15,257.4 | 573.6 | 26.60× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 15,186.0 | 540.0 | 28.12× faster |
| unique: axis=0, return counts | 8 × 2 | 38,884.3 | 1,322.7 | 29.40× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 15,210.8 | 514.3 | 29.58× faster |
| Arguments: allclose atol | 8 × 3, float64 | 15,211.3 | 513.6 | 29.62× faster |
| isclose | 3 elements | 13,409.6 | 451.2 | 29.72× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,490.9 | 1,366.6 | 30.36× faster |
| unique | 3 elements | 7,232.0 | 219.8 | 32.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,965.6 | 1,485.9 | 34.30× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 13,262.1 | 377.9 | 35.10× faster |
| Arguments: isclose atol | 8 × 3, float64 | 13,296.0 | 378.1 | 35.16× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 117,580.5 | 2,794.2 | 42.08× faster |
| 3D vector cross product | pre-existing rows | 14,750.9 | 173.3 | 85.12× faster |
| cross | 3 elements | 14,618.0 | 170.6 | 85.69× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,493.2 | 333.4 | 91.45× faster |
| Array protocol: repr | 3 int64 elements | 19,195.3 | 102.0 | 188.12× faster |
| coplanar | 4 points | 20,379.0 | 102.9 | 198.08× faster |
| coplanar | 1,024 points | 1,177,390.1 | 2,370.1 | 496.77× faster |
| get vector math | Python setting | — | 57.3 | — |
| set vector math | Python setting | — | 57.3 | — |
| vector math | Python setting | — | 1,063.1 | — |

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

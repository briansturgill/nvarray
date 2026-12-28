# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-28 15:42 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4766/5042**
Output reuse at or above 2.0× NumPy: **763/1372**
Median nvarray vs NumPy: **2.73× faster** · Average nvarray vs NumPy: **3.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,170.5 | 3,112.0 | 2.66× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,175.7 | 3,124.0 | 2.66× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,192.5 | 3,132.7 | 2.63× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,186.5 | 3,114.8 | 2.63× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,142.3 | 13,461.6 | 2.62× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,064.7 | 34,040.0 | 2.61× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,199.8 | 3,118.0 | 2.60× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,195.2 | 13,486.6 | 2.60× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,202.5 | 3,117.5 | 2.59× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,144.7 | 12,467.3 | 2.42× slower |
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 25,532.5 | 59,919.5 | 2.35× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,220.0 | 25,700.0 | 2.10× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,260.0 | 25,640.0 | 2.09× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,196.6 | 10,630.1 | 2.05× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,180.0 | 28,660.0 | 2.02× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,200.0 | 28,620.0 | 2.02× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,940.0 | 29,100.0 | 1.95× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,020.0 | 28,980.0 | 1.93× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,760.0 | 27,280.0 | 1.85× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 311.5 | 566.0 | 1.82× slower |
| interp **NumPy wins** | 1,024 elements | 4,828.3 | 8,769.7 | 1.82× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,760.0 | 26,180.0 | 1.77× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 330.0 | 580.0 | 1.76× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,461.2 | 2,410.5 | 1.65× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,736.8 | 5,797.1 | 1.55× slower |
| integer power **NumPy wins** | 1,024 elements, int64 | 1,314.8 | 1,971.8 | 1.50× slower |
| integer pow **NumPy wins** | 1,024 elements, int64 | 1,316.6 | 1,971.5 | 1.50× slower |
| integer operator.power **NumPy wins** | 1,024 elements, int64 | 1,328.6 | 1,964.7 | 1.48× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,780.0 | 17,900.0 | 1.40× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,480.0 | 20,220.0 | 1.40× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,000.0 | 18,040.0 | 1.39× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,860.0 | 17,840.0 | 1.39× slower |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,498.3 | 7,625.5 | 1.39× slower |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,305.3 | 11,453.7 | 1.38× slower |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,311.7 | 11,440.9 | 1.38× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,556.5 | 7,629.6 | 1.37× slower |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,323.2 | 11,426.0 | 1.37× slower |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,320.8 | 11,417.6 | 1.37× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,338.2 | 11,417.0 | 1.37× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,980.0 | 17,760.0 | 1.37× slower |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,353.2 | 11,423.3 | 1.37× slower |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,347.3 | 11,391.4 | 1.36× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,307.4 | 11,287.2 | 1.36× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,520.0 | 19,700.0 | 1.36× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,333.0 | 11,270.3 | 1.35× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,351.9 | 11,273.5 | 1.35× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,335.5 | 11,251.2 | 1.35× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,364.1 | 11,261.5 | 1.35× slower |
| Column-major output: equal **NumPy wins** | 99 × 331, float64, transposed | 8,548.7 | 11,475.9 | 1.34× slower |
| Column-major output: not equal **NumPy wins** | 99 × 331, float64, transposed | 8,558.6 | 11,451.7 | 1.34× slower |
| Column-major output: greater equal **NumPy wins** | 99 × 331, float64, transposed | 8,567.1 | 11,434.2 | 1.33× slower |
| Column-major output: greater **NumPy wins** | 99 × 331, float64, transposed | 8,559.4 | 11,419.8 | 1.33× slower |
| Column-major output: less equal **NumPy wins** | 99 × 331, float64, transposed | 8,613.4 | 11,487.4 | 1.33× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,571.2 | 11,408.9 | 1.33× slower |
| Column-major output: square **NumPy wins** | 99 × 331, float64, transposed | 5,802.3 | 7,719.3 | 1.33× slower |
| Column-major output: less **NumPy wins** | 99 × 331, float64, transposed | 8,612.2 | 11,448.3 | 1.33× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,410.5 | 3,198.4 | 1.33× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,584.9 | 11,362.3 | 1.32× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,529.3 | 11,268.7 | 1.32× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,596.8 | 11,355.7 | 1.32× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,564.3 | 11,308.1 | 1.32× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,680.0 | 19,360.0 | 1.32× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,640.0 | 19,280.0 | 1.32× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,581.7 | 11,284.1 | 1.31× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 19,340.0 | 1.31× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,956.2 | 7,765.8 | 1.30× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,680.0 | 19,060.0 | 1.30× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,660.0 | 17,720.0 | 1.30× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 20,020.0 | 25,955.0 | 1.30× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,360.0 | 18,480.0 | 1.29× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,240.0 | 18,300.0 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,800.0 | 16,400.0 | 1.28× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 16,285.0 | 20,745.0 | 1.27× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,860.0 | 18,840.0 | 1.27× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,740.0 | 18,660.0 | 1.27× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,820.0 | 16,200.0 | 1.26× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,260.0 | 21,740.0 | 1.26× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,140.0 | 20,280.0 | 1.26× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,260.0 | 21,660.0 | 1.25× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,060.0 | 20,060.0 | 1.25× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,360.0 | 21,680.0 | 1.25× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,720.0 | 20,860.0 | 1.25× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,780.0 | 18,420.0 | 1.25× slower |
| left shift **NumPy wins** | 1,024 elements | 513.6 | 638.8 | 1.24× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,220.0 | 20,160.0 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,420.0 | 20,400.0 | 1.24× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,133.3 | 25,000.0 | 1.24× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,200.0 | 17,600.0 | 1.24× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,133.3 | 24,933.4 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,800.0 | 18,300.0 | 1.24× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 16,800.0 | 1.24× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,100.0 | 18,580.0 | 1.23× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,160.0 | 18,600.0 | 1.23× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,600.0 | 21,500.0 | 1.22× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,080.0 | 19,620.0 | 1.22× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,380.0 | 19,960.0 | 1.22× slower |
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,292.3 | 4,004.0 | 1.22× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,020.0 | 18,220.0 | 1.21× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 15,160.0 | 18,380.0 | 1.21× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 37,620.0 | 45,340.0 | 1.21× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,200.0 | 19,520.0 | 1.20× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,633.4 | 70,633.4 | 1.20× slower |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,630.6 | 6,765.8 | 1.20× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,416.6 | 1,701.7 | 1.20× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,533.4 | 70,300.0 | 1.20× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,355.5 | 4,027.0 | 1.20× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 13,500.0 | 16,180.0 | 1.20× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,838.5 | 4,577.3 | 1.19× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,747.3 | 4,468.2 | 1.19× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 14,140.0 | 16,740.0 | 1.18× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 530.6 | 628.0 | 1.18× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 50,980.0 | 60,320.0 | 1.18× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,426.9 | 1,686.5 | 1.18× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 54,360.0 | 64,080.0 | 1.18× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 5,899.9 | 1.17× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 9,869.5 | 11,518.0 | 1.17× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 39,060.0 | 45,540.0 | 1.17× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 | 7,212.5 | 8,350.0 | 1.16× slower |
| right shift **NumPy wins** | 1,024 elements | 533.2 | 616.2 | 1.16× slower |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 | 7,225.0 | 8,350.0 | 1.16× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,299.9 | 1,499.9 | 1.15× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 20,333.3 | 23,400.0 | 1.15× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 43,380.0 | 49,900.0 | 1.15× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 20,300.0 | 23,333.4 | 1.15× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 51.8 | 59.5 | 1.15× slower |
| Typed indices: repeat **NumPy wins** | 1,024 indices, int64 vector, strided int64 counts | 2,859.0 | 3,263.8 | 1.14× slower |
| tan **NumPy wins** | 1,024 elements | 3,718.9 | 4,221.0 | 1.14× slower |
| norm: rank 1, int64, reversed, axis=None, ord=1 **NumPy wins** | 35,937 elements | 27,360.0 | 30,920.0 | 1.13× slower |
| inner **NumPy wins** | 4,096 values per vector, 8 × 8 Boolean inner products | 814.0 | 918.0 | 1.13× slower |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,259.5 | 9,272.7 | 1.12× slower |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,496.6 | 6,170.3 | 1.12× slower |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,253.8 | 9,258.9 | 1.12× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,263.3 | 9,263.0 | 1.12× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 51.8 | 58.1 | 1.12× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,494.1 | 6,158.3 | 1.12× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 47,900.0 | 53,360.0 | 1.11× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 37,920.0 | 42,120.0 | 1.11× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=1 **NumPy wins** | 35,937 elements | 27,800.0 | 30,860.0 | 1.11× slower |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,510.7 | 6,104.6 | 1.11× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 549.6 | 607.0 | 1.10× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,124.5 | 13,355.8 | 1.10× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,583.5 | 6,144.6 | 1.10× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,557.4 | 6,100.2 | 1.10× slower |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,563.4 | 6,095.6 | 1.10× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,580.7 | 6,106.6 | 1.09× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,935.3 | 2,108.5 | 1.09× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, reversed bool, variable counts | 877.0 | 955.2 | 1.09× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 45,360.0 | 49,380.0 | 1.09× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,267.0 | 8,961.8 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,328.6 | 9,014.3 | 1.08× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,999.9 | 5,400.0 | 1.08× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 60,792.0 | 65,602.0 | 1.08× slower |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,209.7 | 8,853.1 | 1.08× slower |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,203.0 | 8,836.5 | 1.08× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 4,199.9 | 1.08× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,170.6 | 8,796.0 | 1.08× slower |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,217.3 | 8,841.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,328.6 | 8,928.6 | 1.07× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,627.3 | 2,815.6 | 1.07× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 39,140.0 | 41,940.0 | 1.07× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,500.1 | 1.07× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,499.9 | 1.07× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,219.2 | 8,803.2 | 1.07× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,236.9 | 8,821.8 | 1.07× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,954.9 | 2,091.2 | 1.07× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,251.1 | 8,820.1 | 1.07× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,212.8 | 8,774.1 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.3 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.3 | 82.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.3 | 82.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 82.8 | 1.07× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,255.6 | 8,808.9 | 1.07× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,720.2 | 3,964.7 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.1 | 9,800.1 | 1.07× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,257.4 | 8,787.8 | 1.06× slower |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,308.3 | 8,835.4 | 1.06× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,297.9 | 8,820.1 | 1.06× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,166.7 | 3,361.9 | 1.06× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,166.7 | 3,361.9 | 1.06× slower |
| Column-major output: floor **NumPy wins** | 99 × 331, float64, transposed | 5,825.8 | 6,184.1 | 1.06× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,781.5 | 4,008.7 | 1.06× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,186.8 | 8,668.8 | 1.06× slower |
| Column-major output: absolute **NumPy wins** | 99 × 331, float64, transposed | 5,786.7 | 6,111.8 | 1.06× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,040.0 | 54,840.0 | 1.05× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,533.0 | 4,774.0 | 1.05× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,899.9 | 2,000.0 | 1.05× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,862.5 | 9,322.5 | 1.05× slower |
| 2D reflected remainder **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,900.1 | 4,100.1 | 1.05× slower |
| 2D reflected floor division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 4,400.0 | 1.05× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 77,050.0 | 80,680.0 | 1.05× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,961.3 | 6,238.7 | 1.05× slower |
| Column-major output: invert **NumPy wins** | 99 × 331, int64, transposed | 5,802.1 | 6,070.2 | 1.05× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 559.5 | 585.0 | 1.05× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,628.4 | 11,111.3 | 1.05× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 60,376.0 | 63,088.0 | 1.04× slower |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,643.7 | 11,114.0 | 1.04× slower |
| stack: rank 3, int64, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 27,233.3 | 28,433.4 | 1.04× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,410.2 | 1,470.7 | 1.04× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,911.2 | 6,163.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,500.0 | 9,900.0 | 1.04× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,518.5 | 8,868.0 | 1.04× slower |
| Column-major output: bitwise or **NumPy wins** | 99 × 331, int64, transposed | 8,503.3 | 8,851.0 | 1.04× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,378.0 | 1,434.0 | 1.04× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 61,196.0 | 63,598.0 | 1.04× slower |
| mean: empty rows **NumPy wins** | 10,000 elements | 7,095.2 | 7,367.0 | 1.04× slower |
| Column-major output: add **NumPy wins** | 99 × 331, int64, transposed | 8,536.3 | 8,861.4 | 1.04× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,549.4 | 8,874.9 | 1.04× slower |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 79,848.0 | 82,842.0 | 1.04× slower |
| Column-major output: add **NumPy wins** | 99 × 331, float64, transposed | 8,569.8 | 8,886.4 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,900.0 | 20,600.2 | 1.04× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,386.0 | 1,434.0 | 1.03× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 580.0 | 600.0 | 1.03× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 8,592.6 | 8,873.7 | 1.03× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 89,200.0 | 92,020.0 | 1.03× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 8,595.6 | 8,860.4 | 1.03× slower |
| Column-major output: bitwise and **NumPy wins** | 99 × 331, int64, transposed | 8,523.6 | 8,781.2 | 1.03× slower |
| Column-major output: negative **NumPy wins** | 99 × 331, float64, transposed | 5,898.7 | 6,076.9 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 13,900.0 | 1.03× slower |
| Column-major output: bitwise xor **NumPy wins** | 99 × 331, int64, transposed | 8,523.4 | 8,775.8 | 1.03× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,558.7 | 8,810.6 | 1.03× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,592.3 | 8,842.2 | 1.03× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 6,009.6 | 6,181.3 | 1.03× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,942.8 | 6,112.1 | 1.03× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 206,659.5 | 212,373.7 | 1.03× slower |
| Column-major output: subtract **NumPy wins** | 99 × 331, float64, transposed | 8,677.1 | 8,906.8 | 1.03× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 60,244.0 | 61,822.0 | 1.03× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,643.5 | 8,866.5 | 1.03× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,760.0 | 27,440.0 | 1.03× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,252.5 | 26,903.5 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 20,700.0 | 1.02× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,409.3 | 1,443.9 | 1.02× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 411.5 | 421.5 | 1.02× slower |
| Strided predicates: isneginf **NumPy wins** | 256 × 128, float64, fully reversed | 12,167.8 | 12,449.8 | 1.02× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,412.0 | 1,444.0 | 1.02× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 61,478.0 | 62,866.0 | 1.02× slower |
| Column-major output: divide **NumPy wins** | 99 × 331, float64, transposed | 8,639.3 | 8,829.3 | 1.02× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,811.7 | 6,958.0 | 1.02× slower |
| Column-major output: multiply **NumPy wins** | 99 × 331, float64, transposed | 8,668.0 | 8,852.8 | 1.02× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.5 | 420.0 | 1.02× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 412.5 | 421.0 | 1.02× slower |
| Column-major output: sqrt **NumPy wins** | 99 × 331, float64, transposed | 10,891.4 | 11,110.9 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 409.5 | 417.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.2 | 51.2 | 1.02× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 409.5 | 417.0 | 1.02× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 59,690.0 | 60,746.0 | 1.02× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 76,396.0 | 77,732.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.4 | 51.3 | 1.02× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,657.8 | 8,805.6 | 1.02× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 9,112.5 | 9,262.5 | 1.02× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 413.5 | 420.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 13,900.0 | 1.01× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,792.3 | 9,928.7 | 1.01× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 59,960.0 | 60,740.0 | 1.01× slower |
| stack: rank 3, float64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,066.6 | 41,600.0 | 1.01× slower |
| Temporary arrays: add **NumPy wins** | 35,937 × 3, float64, matrix/matrix | 26,438.0 | 26,777.5 | 1.01× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 76,798.0 | 77,768.0 | 1.01× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 76,478.0 | 77,436.0 | 1.01× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 77,200.0 | 78,060.0 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,986.7 | 11,105.2 | 1.01× slower |
| stack: rank 3, int64, reversed, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,666.7 | 42,100.0 | 1.01× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,160.0 | 26,420.0 | 1.01× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 77,448.0 | 77,928.0 | 1.01× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,426.2 | 1,434.0 | 1.01× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 60,616.0 | 60,934.0 | 1.01× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,835.5 | 15,912.5 | 1.00× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 25,880.0 | 26,000.0 | 1.00× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,810.0 | 15,881.5 | 1.00× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 60,626.0 | 60,866.0 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,726.5 | 6,748.7 | 1.00× slower |
| power **NumPy wins** | 1,024 elements | 6,852.7 | 6,873.6 | 1.00× slower |
| pow **NumPy wins** | 1,024 elements | 6,847.3 | 6,866.1 | 1.00× slower |
| log10 **NumPy wins** | 1,024 elements | 4,714.0 | 4,719.0 | 1.00× slower |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,733.3 | 41,766.6 | 1.00× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 408.5 | 408.5 | 1.00× slower |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,414.0 | 1,414.0 | same speed |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 51,000.0 | 50,840.0 | 1.00× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,250.0 | 9,190.0 | 1.01× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 96,766.7 | 96,066.7 | 1.01× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 412.0 | 409.0 | 1.01× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 414.0 | 410.5 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,124.5 | 10,034.2 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 11,000.1 | 1.01× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,440.0 | 25,200.0 | 1.01× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 31,280.0 | 30,980.0 | 1.01× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 77,928.0 | 77,132.0 | 1.01× faster |
| divide: rank 2, same shape, in-place | 100,000 × 3, float64 | 60,590.0 | 59,930.0 | 1.01× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,274.0 | 9,170.0 | 1.01× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 49,620.0 | 49,000.0 | 1.01× faster |
| integer operator.positive | 1,024 elements, int64 | 448.0 | 442.1 | 1.01× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 42,033.4 | 41,433.3 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,129.0 | 7,018.7 | 1.02× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 415.0 | 408.5 | 1.02× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 410.5 | 403.5 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 39,600.0 | 38,920.0 | 1.02× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 27,780.0 | 27,300.0 | 1.02× faster |
| divide: rank 1, same shape, in-place | 300,000, float64 | 62,542.0 | 61,444.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,684.9 | 8,531.8 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,266.6 | 37,533.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,999.9 | 14,700.0 | 1.02× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,720.0 | 15,400.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,999.9 | 13,700.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,206.0 | 9,002.0 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 27,480.0 | 26,860.0 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,740.0 | 22,220.0 | 1.02× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,982.0 | 6,819.5 | 1.02× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,028.7 | 16,630.0 | 1.02× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 78,580.0 | 76,702.0 | 1.02× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 81,488.0 | 79,536.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 8,099.9 | 1.02× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.5 | 401.5 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,035.7 | 6,863.0 | 1.03× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,224.2 | 3,144.5 | 1.03× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 412.0 | 401.5 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,280.0 | 9,036.0 | 1.03× faster |
| random.uniform | 1,024 elements | 4,754.5 | 4,622.7 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,134.7 | 5,964.7 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,650.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 3,171.4 | 3,080.9 | 1.03× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 88,180.0 | 85,640.0 | 1.03× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,220.0 | 8,952.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,344.0 | 11,010.2 | 1.03× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 3,176.2 | 3,080.9 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,321.0 | 7,100.5 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 27,740.0 | 26,900.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,149.9 | 1.03× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,456.0 | 9,168.0 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,157.0 | 4,996.5 | 1.03× faster |
| integer positive | 1,024 elements, int64 | 428.9 | 415.4 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 25,280.0 | 24,480.0 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,740.0 | 22,020.0 | 1.03× faster |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 63,084.0 | 61,074.0 | 1.03× faster |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,872.0 | 7,618.0 | 1.03× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 80,814.0 | 78,170.0 | 1.03× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 412.5 | 399.0 | 1.03× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,524.0 | 9,212.0 | 1.03× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 411.5 | 398.0 | 1.03× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,780.0 | 15,260.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,700.0 | 1.03× faster |
| sinh | 1,024 elements | 4,927.5 | 4,763.2 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.1 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,120.0 | 22,340.0 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,620.0 | 25,720.0 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,139.5 | 3,999.2 | 1.04× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,180.0 | 17,560.0 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,296.0 | 8,978.0 | 1.04× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,444.0 | 4,291.0 | 1.04× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, bool | 7,842.0 | 7,570.0 | 1.04× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 25,100.0 | 24,220.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.1 | 13,700.0 | 1.04× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,558.0 | 9,220.0 | 1.04× faster |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 7,854.0 | 7,576.0 | 1.04× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,760.0 | 15,200.0 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,325.8 | 4,170.0 | 1.04× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,480.5 | 4,318.8 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.1 | 7,899.9 | 1.04× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,514.5 | 5,308.5 | 1.04× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 26,000.0 | 25,000.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,496.5 | 4,323.0 | 1.04× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,866.0 | 7,562.0 | 1.04× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, bool | 7,836.0 | 7,530.0 | 1.04× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 9,546.0 | 9,172.0 | 1.04× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 30,620.0 | 29,420.0 | 1.04× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,842.0 | 7,534.0 | 1.04× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, bool | 7,826.0 | 7,518.0 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 7,890.0 | 7,576.0 | 1.04× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,548.0 | 9,164.0 | 1.04× faster |
| sin | 1,024 elements | 4,113.4 | 3,947.9 | 1.04× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 415.5 | 398.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 199.0 | 190.8 | 1.04× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,886.0 | 7,560.0 | 1.04× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 399,900.0 | 383,300.0 | 1.04× faster |
| ravel multi index | 3 elements | 670.0 | 641.8 | 1.04× faster |
| Contour: read-only buffer | 1,000 × 2, float64 | 343.5 | 329.0 | 1.04× faster |
| integer absolute | 1,024 elements, int64 | 437.2 | 418.6 | 1.04× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 24,140.0 | 23,100.0 | 1.05× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,360.0 | 18,520.0 | 1.05× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,622.0 | 9,202.0 | 1.05× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 83,840.0 | 80,180.0 | 1.05× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,608.0 | 9,186.0 | 1.05× faster |
| log1p | 1,024 elements | 4,861.5 | 4,647.0 | 1.05× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 9,606.0 | 9,176.0 | 1.05× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 25,180.0 | 24,040.0 | 1.05× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,180.0 | 22,120.0 | 1.05× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,012.0 | 965.5 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,499.9 | 6,200.0 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,840.0 | 7,476.0 | 1.05× faster |
| Arguments: unique equal nan | 512 elements | 7,735.0 | 7,375.0 | 1.05× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,189.2 | 3,040.8 | 1.05× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,900.0 | 23,740.0 | 1.05× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 9,610.0 | 9,162.0 | 1.05× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,140.0 | 22,060.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.1 | 8,000.1 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 7,846.0 | 7,472.0 | 1.05× faster |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,890.0 | 7,512.0 | 1.05× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,540.0 | 21,460.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.2 | 8,850.0 | 1.05× faster |
| arccos | 1,024 elements | 4,274.4 | 4,067.2 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,700.0 | 1.05× faster |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 7,948.0 | 7,560.0 | 1.05× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,440.0 | 18,480.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,242.0 | 4,030.0 | 1.05× faster |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,944.0 | 7,544.0 | 1.05× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 7,832.0 | 7,436.0 | 1.05× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,714.0 | 9,214.0 | 1.05× faster |
| Contour: read-only buffer | 100 × 2, float64 | 348.5 | 330.5 | 1.05× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,620.0 | 15,760.0 | 1.05× faster |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 7,968.0 | 7,554.0 | 1.05× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,500.0 | 9,006.0 | 1.05× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 22,980.0 | 21,780.0 | 1.06× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,460.0 | 8,956.0 | 1.06× faster |
| integer abs | 1,024 elements, int64 | 438.6 | 415.2 | 1.06× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 26,020.0 | 24,620.0 | 1.06× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,320.0 | 18,280.0 | 1.06× faster |
| log | 1,024 elements | 3,156.5 | 2,986.2 | 1.06× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 25,460.0 | 24,080.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.1 | 8,699.9 | 1.06× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,490.0 | 8,974.0 | 1.06× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 24,900.0 | 23,540.0 | 1.06× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, bool | 7,870.0 | 7,440.0 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 27,340.0 | 25,840.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.2 | 8,600.1 | 1.06× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,720.0 | 15,800.0 | 1.06× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,900.0 | 17,860.0 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,600.0 | 22,300.0 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.1 | 849.9 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,549.9 | 10,900.0 | 1.06× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 47,520.0 | 44,840.0 | 1.06× faster |
| arctan | 1,024 elements | 3,605.5 | 3,401.2 | 1.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,333.4 | 22,933.4 | 1.06× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 3,109.8 | 1.06× faster |
| Contour: bound column add | 10,000 × 2, float64 | 2,405.0 | 2,265.0 | 1.06× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 22,960.0 | 21,620.0 | 1.06× faster |
| sin out **Below 2.0×** | 512 elements | 2,730.0 | 2,570.0 | 1.06× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,810.0 | 9,228.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,399.9 | 7,900.2 | 1.06× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 7,952.0 | 7,470.0 | 1.06× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 45,940.0 | 43,140.0 | 1.06× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 39,233.4 | 36,833.3 | 1.07× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,220.0 | 18,040.0 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,020.0 | 17,840.0 | 1.07× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 9,558.0 | 8,962.0 | 1.07× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 83,430.0 | 78,200.0 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 24,380.0 | 22,840.0 | 1.07× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,280.0 | 18,060.0 | 1.07× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 9,552.0 | 8,946.0 | 1.07× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,000.0 | 43,966.7 | 1.07× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,627.0 | 2,456.0 | 1.07× faster |
| minimum | 35,937 × 1, float64 | 9,323.5 | 8,711.3 | 1.07× faster |
| log2 | 1,024 elements | 3,145.2 | 2,938.2 | 1.07× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,316.3 | 12,439.2 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,103.5 | 5,701.0 | 1.07× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,160.0 | 16,960.0 | 1.07× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,820.0 | 9,168.0 | 1.07× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,308.6 | 3,087.9 | 1.07× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 9,584.0 | 8,940.0 | 1.07× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,500.0 | 15,380.0 | 1.07× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,766.6 | 87,400.0 | 1.07× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,820.0 | 17,540.0 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,843.0 | 8,237.5 | 1.07× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,260.0 | 13,280.0 | 1.07× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,916.0 | 9,228.0 | 1.07× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,840.0 | 14,740.0 | 1.07× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 23,840.0 | 22,180.0 | 1.07× faster |
| cos | 1,024 elements | 2,848.9 | 2,649.2 | 1.08× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,200.0 | 15,060.0 | 1.08× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 25,566.7 | 23,766.7 | 1.08× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,689.0 | 2,497.5 | 1.08× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,700.0 | 18,280.0 | 1.08× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 55,833.3 | 51,800.0 | 1.08× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,600.0 | 18,180.0 | 1.08× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 94,333.4 | 87,466.7 | 1.08× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,114.0 | 4,734.0 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,500.0 | 17,120.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.2 | 6,200.0 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,460.0 | 17,080.0 | 1.08× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,677.5 | 7,102.5 | 1.08× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,480.0 | 15,220.0 | 1.08× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 23,966.7 | 22,133.3 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,500.0 | 15,220.0 | 1.08× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,730.0 | 8,972.0 | 1.08× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 23,820.0 | 21,960.0 | 1.08× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 16,560.0 | 15,260.0 | 1.09× faster |
| expm1 | 1,024 elements | 3,011.5 | 2,772.5 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 25,600.0 | 23,566.7 | 1.09× faster |
| squared length | 16,384 values, stepped bool | 5,087.2 | 4,674.7 | 1.09× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,048.4 | 8,309.8 | 1.09× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 348.0 | 319.5 | 1.09× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 58,733.3 | 53,900.1 | 1.09× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,720.0 | 13,500.0 | 1.09× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 19,500.0 | 17,880.0 | 1.09× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 60,200.0 | 55,166.7 | 1.09× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,260.0 | 14,900.0 | 1.09× faster |
| Array method: tolist | 3 elements | 95.7 | 87.7 | 1.09× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,760.0 | 13,500.0 | 1.09× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,640.0 | 1,500.0 | 1.09× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,772.0 | 8,936.0 | 1.09× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 383,533.3 | 350,666.7 | 1.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,782.0 | 2,538.3 | 1.10× faster |
| fmin | 1,024 elements | 545.0 | 496.7 | 1.10× faster |
| exp | 1,024 elements | 2,318.2 | 2,112.0 | 1.10× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 58,420.0 | 53,200.0 | 1.10× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 94,533.4 | 86,066.6 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,205.0 | 6,549.5 | 1.10× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,660.0 | 15,140.0 | 1.10× faster |
| Contour: read-only buffer | 36 × 2, float64 | 347.5 | 315.5 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,777.7 | 2,521.5 | 1.10× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,833.3 | 37,033.3 | 1.10× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,380.0 | 13,040.0 | 1.10× faster |
| integer operator.absolute | 1,024 elements, int64 | 451.5 | 409.4 | 1.10× faster |
| integer less equal | 1,024 elements, int64 | 447.5 | 405.5 | 1.10× faster |
| Contour: column slice add | 10,000 × 2, float64 | 2,705.0 | 2,450.0 | 1.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 94,300.0 | 85,366.7 | 1.10× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,280.0 | 14,720.0 | 1.11× faster |
| fmin.different | 1,024 elements | 519.8 | 469.5 | 1.11× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 15,272.5 | 13,758.5 | 1.11× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,540.0 | 14,900.0 | 1.11× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 443.5 | 399.5 | 1.11× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,880.0 | 11,600.0 | 1.11× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,240.0 | 12,820.0 | 1.11× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,011,500.0 | 909,966.7 | 1.11× faster |
| integer less | 1,024 elements, int64 | 449.1 | 404.0 | 1.11× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 442.5 | 398.0 | 1.11× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,100.0 | 15,380.0 | 1.11× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,860.0 | 13,360.0 | 1.11× faster |
| integer minimum | 1,024 elements, int64 | 529.1 | 475.6 | 1.11× faster |
| integer greater equal | 1,024 elements, int64 | 446.9 | 401.7 | 1.11× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,820.0 | 11,520.0 | 1.11× faster |
| integer equal | 1,024 elements, int64 | 449.6 | 403.9 | 1.11× faster |
| Contour: read-only buffer | 12 × 2, float64 | 347.5 | 312.0 | 1.11× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,020.0 | 15,280.0 | 1.11× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,000.0 | 15,260.0 | 1.11× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 16,780.0 | 15,060.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 82.4 | 73.8 | 1.12× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,233.4 | 43,166.6 | 1.12× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 14,840.0 | 13,280.0 | 1.12× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,384.5 | 5,713.0 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,339.5 | 6,556.0 | 1.12× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 448.0 | 400.0 | 1.12× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,240.0 | 12,680.0 | 1.12× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 448.0 | 398.5 | 1.12× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 324.2 | 288.2 | 1.12× faster |
| integer greater | 1,024 elements, int64 | 452.5 | 402.2 | 1.13× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,317.5 | 4,724.8 | 1.13× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 45,433.3 | 40,266.7 | 1.13× faster |
| Contour: minimum identical | 16,384 elements | 3,800.0 | 3,366.7 | 1.13× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,100.0 | 13,360.0 | 1.13× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,418.5 | 26,902.5 | 1.13× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 380.3 | 336.2 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 95.0 | 84.0 | 1.13× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,325.0 | 2,935.2 | 1.13× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,280.0 | 13,480.0 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 386.7 | 340.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 207.2 | 182.4 | 1.14× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 447.0 | 393.0 | 1.14× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,125.0 | 8,012.5 | 1.14× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 446.5 | 392.0 | 1.14× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 93,633.3 | 82,100.0 | 1.14× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 446.0 | 391.0 | 1.14× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,080.0 | 14,960.0 | 1.14× faster |
| in-place power | 1,024 elements | 800.0 | 700.0 | 1.14× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 447.5 | 391.5 | 1.14× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 449.0 | 392.0 | 1.15× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 389.0 | 339.5 | 1.15× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,025.0 | 7,862.5 | 1.15× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 379.3 | 330.0 | 1.15× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 450.0 | 391.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 96.0 | 83.5 | 1.15× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 448.5 | 390.0 | 1.15× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,745.5 | 4,993.7 | 1.15× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,920.0 | 14,700.0 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 48,196.7 | 41,871.8 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 47,716.0 | 41,396.3 | 1.15× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,200.0 | 13,180.0 | 1.15× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,260.0 | 14,960.0 | 1.15× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 380.7 | 330.0 | 1.15× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 749.9 | 649.9 | 1.15× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 451.5 | 391.0 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,832.0 | 1,586.0 | 1.16× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 16,940.0 | 14,640.0 | 1.16× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 15,460.0 | 13,360.0 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,547.7 | 8,235.5 | 1.16× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 446.0 | 384.5 | 1.16× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 456.0 | 393.0 | 1.16× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,327.3 | 6,309.1 | 1.16× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 449.0 | 386.5 | 1.16× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,440.0 | 13,260.0 | 1.16× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 699.9 | 600.0 | 1.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.1 | 600.0 | 1.17× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 393.5 | 336.7 | 1.17× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 457.5 | 391.5 | 1.17× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,603.5 | 8,204.5 | 1.17× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,500.0 | 13,240.0 | 1.17× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 449.0 | 383.0 | 1.17× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,372.7 | 6,281.8 | 1.17× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 302,500.0 | 257,720.0 | 1.17× faster |
| Contour: minimum identical | 4,096 elements | 1,064.6 | 906.2 | 1.17× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 450.5 | 383.0 | 1.18× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,620.5 | 8,177.0 | 1.18× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 334,933.3 | 284,600.0 | 1.18× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,125.0 | 7,750.0 | 1.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 464.0 | 394.0 | 1.18× faster |
| Array method: transpose | 3 elements | 182.0 | 154.5 | 1.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,245.7 | 9,532.8 | 1.18× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,812.0 | 3,230.0 | 1.18× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,117.6 | 7,723.8 | 1.18× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,580.0 | 11,500.0 | 1.18× faster |
| integer operator.less | 1,024 elements, int64 | 466.2 | 394.3 | 1.18× faster |
| Contour: minimum identical | 10,000 elements | 2,495.0 | 2,110.0 | 1.18× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 13,600.0 | 11,500.0 | 1.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 464.8 | 392.5 | 1.18× faster |
| integer operator.equal | 1,024 elements, int64 | 467.1 | 394.0 | 1.19× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,857.5 | 2,408.0 | 1.19× faster |
| integer operator.greater | 1,024 elements, int64 | 465.5 | 392.0 | 1.19× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,048.4 | 7,616.4 | 1.19× faster |
| Arguments: identity dtype | 512 × 512, int64 | 22,245.0 | 18,705.0 | 1.19× faster |
| Array method: tolist | 1,024 elements | 9,495.3 | 7,969.8 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 484.6 | 405.9 | 1.19× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 15,480.0 | 12,960.0 | 1.19× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,325.0 | 7,800.0 | 1.20× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 193.5 | 161.5 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 138.8 | 115.8 | 1.20× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,961.0 | 2,468.5 | 1.20× faster |
| searchsorted | 1,024 elements | 9,569.8 | 7,977.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.1 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 360.0 | 300.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 499.9 | 1.20× faster |
| Array method: reshape | 1,024 elements | 151.0 | 125.7 | 1.20× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 43,875.0 | 36,473.5 | 1.20× faster |
| Arguments: interp boundaries | 512 elements | 1,950.0 | 1,620.0 | 1.20× faster |
| Contour: bound column add | 1,000 × 2, float64 | 558.5 | 463.5 | 1.20× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 44,282.5 | 36,746.5 | 1.21× faster |
| hypot | 1,024 elements | 3,046.1 | 2,526.8 | 1.21× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,017.0 | 1,671.5 | 1.21× faster |
| Arguments: tobytes order | 8 × 3, float64 | 248.7 | 206.0 | 1.21× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,836.4 | 5,654.5 | 1.21× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,499.0 | 3,714.0 | 1.21× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,945.5 | 5,727.3 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 118.3 | 97.5 | 1.21× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 247,997.8 | 204,341.2 | 1.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 263,310.5 | 216,540.2 | 1.22× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 250,370.5 | 205,895.2 | 1.22× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,275.0 | 7,625.0 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,300.1 | 1.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,533.3 | 37,366.7 | 1.22× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,300.0 | 7,625.0 | 1.22× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 265,029.3 | 217,084.2 | 1.22× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 458.0 | 374.5 | 1.22× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 457.0 | 373.5 | 1.22× faster |
| unique | 1,024 elements | 12,469.5 | 10,184.5 | 1.22× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.8 | 239.1 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,986.7 | 1,611.7 | 1.23× faster |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 9,340.0 | 7,566.0 | 1.23× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, bool | 9,320.0 | 7,542.0 | 1.24× faster |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,340.0 | 7,556.0 | 1.24× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,487.5 | 7,675.0 | 1.24× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,051.0 | 2,467.0 | 1.24× faster |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,368.0 | 7,568.0 | 1.24× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,742.6 | 7,862.9 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,717.6 | 2,999.2 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 3,023.4 | 1.24× faster |
| Array method: transpose | 1,024 elements | 185.5 | 149.5 | 1.24× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, bool | 9,352.0 | 7,532.0 | 1.24× faster |
| where | 1,024 elements | 1,145.0 | 920.9 | 1.24× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,587.5 | 7,700.0 | 1.25× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 271,560.0 | 218,035.0 | 1.25× faster |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,464.0 | 7,592.0 | 1.25× faster |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 9,336.0 | 7,478.0 | 1.25× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,918.2 | 5,536.4 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 499.9 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.1 | 400.0 | 1.25× faster |
| integer maximum | 1,024 elements, int64 | 539.4 | 431.0 | 1.25× faster |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,352.0 | 7,472.0 | 1.25× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 255,405.8 | 203,974.5 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,987.9 | 1,585.9 | 1.25× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,887.5 | 7,875.0 | 1.26× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, bool | 9,340.0 | 7,438.0 | 1.26× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,637.5 | 7,662.5 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,336.1 | 1,059.8 | 1.26× faster |
| determinant | 32 × 32 | 6,423.6 | 5,091.9 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,722.3 | 1,363.7 | 1.26× faster |
| linalg.det | 32 × 32 | 6,420.7 | 5,082.5 | 1.26× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,625.0 | 7,612.5 | 1.26× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 24,165.0 | 19,105.0 | 1.26× faster |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,408.0 | 1,112.0 | 1.27× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 303.1 | 239.1 | 1.27× faster |
| Arguments: ravel multi index modes | 512 elements | 2,280.0 | 1,795.0 | 1.27× faster |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 12,249.0 | 9,643.0 | 1.27× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,515.4 | 1,192.3 | 1.27× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,338.5 | 8,128.5 | 1.27× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,253.2 | 9,630.7 | 1.27× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,343.0 | 8,129.0 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 699.9 | 549.9 | 1.27× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,509.2 | 1,184.6 | 1.27× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,087.5 | 7,912.5 | 1.27× faster |
| integer operator.not equal | 1,024 elements, int64 | 502.5 | 394.0 | 1.28× faster |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,416.0 | 1,110.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 303.1 | 237.5 | 1.28× faster |
| Array method: ravel | 1,024 elements | 97.1 | 76.1 | 1.28× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,733.3 | 37,333.3 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 59,533.4 | 46,466.7 | 1.28× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,221,266.7 | 952,300.0 | 1.28× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,843.5 | 2,989.2 | 1.29× faster |
| Array method: ravel | 3 elements | 97.9 | 76.0 | 1.29× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,118.2 | 5,527.3 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 61,300.0 | 47,500.0 | 1.29× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,016.0 | 1,552.0 | 1.30× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,018.0 | 1,552.0 | 1.30× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 2,034.0 | 1,562.0 | 1.30× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,591.3 | 1,221.2 | 1.30× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,866.7 | 3,733.4 | 1.30× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,136.4 | 5,472.7 | 1.30× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 435,744.5 | 334,016.0 | 1.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,599.9 | 47,866.6 | 1.31× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,022.0 | 1,546.0 | 1.31× faster |
| Arguments: ravel multi index modes | 8 elements | 652.0 | 498.5 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 59,566.6 | 45,533.3 | 1.31× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,653.0 | 7,373.0 | 1.31× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 47,933.3 | 36,600.0 | 1.31× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,825.0 | 8,250.0 | 1.31× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,541.5 | 4,978.3 | 1.31× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 63,400.0 | 48,233.4 | 1.31× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 48,000.1 | 36,466.6 | 1.32× faster |
| fmax | 1,024 elements | 557.2 | 422.0 | 1.32× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 67,800.1 | 51,333.3 | 1.32× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 729.7 | 551.0 | 1.32× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,328.5 | 2,512.5 | 1.32× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,433.3 | 35,800.0 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,705.1 | 1,286.7 | 1.33× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,615.5 | 4,979.5 | 1.33× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 20,600.0 | 15,466.6 | 1.33× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,705.0 | 2,030.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 899.9 | 1.33× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 443,591.7 | 332,650.8 | 1.33× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 44,766.7 | 33,533.3 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 105.5 | 79.0 | 1.34× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,737.5 | 8,037.5 | 1.34× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 13,614.0 | 10,189.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 291,077.8 | 217,720.8 | 1.34× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,427.3 | 5,554.6 | 1.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,002.0 | 1,496.9 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 471,363.3 | 352,398.5 | 1.34× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 293,320.0 | 219,220.0 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 474,393.3 | 354,490.7 | 1.34× faster |
| Contour: column slice add | 1,000 × 2, float64 | 786.0 | 587.0 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,507.3 | 3,364.5 | 1.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 60,833.3 | 45,400.0 | 1.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,768.0 | 1,318.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,527.5 | 3,367.0 | 1.34× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 11,137.5 | 8,275.0 | 1.35× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 444,236.8 | 329,438.8 | 1.35× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 489.0 | 362.0 | 1.35× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,762.0 | 10,183.0 | 1.35× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,900.0 | 8,062.5 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 59,133.3 | 43,700.0 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 55,000.0 | 40,600.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 59,400.0 | 43,799.9 | 1.36× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,500.0 | 5,527.3 | 1.36× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,466.7 | 37,133.3 | 1.36× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 49,200.0 | 36,200.0 | 1.36× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,579.5 | 148,310.0 | 1.36× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 875.5 | 644.0 | 1.36× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,250.0 | 2,390.0 | 1.36× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,225.0 | 4,575.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,003.9 | 1,472.7 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 44,866.6 | 32,966.6 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,054.7 | 1,509.0 | 1.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,575.8 | 3,359.7 | 1.36× faster |
| squared length | 16,384 values, packed bool | 786.0 | 577.0 | 1.36× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 20,933.3 | 15,366.7 | 1.36× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,237.5 | 4,575.0 | 1.36× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 482,086.0 | 353,517.8 | 1.36× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 494.5 | 362.0 | 1.37× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,333.3 | 39,733.4 | 1.37× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 395.3 | 288.8 | 1.37× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 358.8 | 262.0 | 1.37× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 21,133.3 | 15,433.3 | 1.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 21,133.3 | 15,433.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 58,900.0 | 43,000.0 | 1.37× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 55,066.7 | 40,100.0 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,408.0 | 1,025.0 | 1.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,633.3 | 32,466.6 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 59,133.3 | 43,000.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,044.1 | 1,485.9 | 1.38× faster |
| Array method: reshape | 3 elements | 151.1 | 109.7 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 59,233.3 | 43,000.0 | 1.38× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,666.7 | 39,666.7 | 1.38× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 49,470.5 | 35,852.0 | 1.38× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 48,100.0 | 34,833.3 | 1.38× faster |
| float64 | scalar 3 | 107.7 | 78.0 | 1.38× faster |
| count nonzero | 16,384 values, packed bool | 784.7 | 566.0 | 1.39× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 6,450.0 | 4,650.0 | 1.39× faster |
| Output reuse: positive **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,195.0 | 10,940.5 | 1.39× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,420.7 | 2,462.9 | 1.39× faster |
| float64 | scalar 1,024 | 108.0 | 77.7 | 1.39× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 402.2 | 289.5 | 1.39× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 490.0 | 352.5 | 1.39× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,533.3 | 14,766.7 | 1.39× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 6,475.0 | 4,650.0 | 1.39× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,352.8 | 5,280.0 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,931.3 | 4,251.5 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,934.7 | 4,251.3 | 1.40× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 16,487.9 | 11,808.1 | 1.40× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 20,533.3 | 14,700.0 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,375.5 | 5,278.5 | 1.40× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 492.5 | 352.0 | 1.40× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 20,666.7 | 14,766.7 | 1.40× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 404.0 | 288.5 | 1.40× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,633.0 | 51,137.0 | 1.40× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,475.0 | 4,612.5 | 1.40× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,041.7 | 2,870.8 | 1.41× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,605.5 | 6,111.5 | 1.41× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 497,460.0 | 352,920.0 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,449.0 | 5,282.5 | 1.41× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 43,033.3 | 30,500.0 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,600.0 | 14,600.0 | 1.41× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 16,693.2 | 11,813.8 | 1.41× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,335.0 | 1,650.0 | 1.42× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 48,000.1 | 33,900.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,727.3 | 5,454.5 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,527.4 | 1,077.8 | 1.42× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,662.5 | 6,107.0 | 1.42× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 399.8 | 281.5 | 1.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,699.9 | 1,900.1 | 1.42× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,933.3 | 35,833.3 | 1.42× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 256,940.0 | 180,740.0 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,492.2 | 5,270.0 | 1.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 503,219.7 | 353,792.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,766.6 | 14,600.0 | 1.42× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,503.7 | 32,678.0 | 1.42× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,045.8 | 2,841.7 | 1.42× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,550.0 | 4,600.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,700.0 | 14,533.4 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,733.3 | 14,533.3 | 1.43× faster |
| iterable | 3 elements | 106.0 | 74.2 | 1.43× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 348,633.3 | 244,166.6 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,800.0 | 14,566.7 | 1.43× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,066.0 | 1,446.7 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 699.9 | 1.43× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 238,791.0 | 167,117.0 | 1.43× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 20,433.4 | 14,300.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,833.4 | 14,566.7 | 1.43× faster |
| Arguments: bincount minlength | 512 elements | 980.0 | 685.0 | 1.43× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,785.7 | 11,729.2 | 1.43× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 215.8 | 150.8 | 1.43× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,327.3 | 5,818.2 | 1.43× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,236.4 | 5,754.5 | 1.43× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,227.3 | 5,745.5 | 1.43× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 42,300.1 | 29,533.3 | 1.43× faster |
| iterable | 1,024 elements | 106.0 | 74.0 | 1.43× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,527.3 | 5,254.5 | 1.43× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 415.0 | 289.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,966.6 | 14,600.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,500.0 | 14,266.7 | 1.44× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,526.5 | 9,409.5 | 1.44× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 230.0 | 160.0 | 1.44× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.0 | 250.0 | 1.44× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,900.0 | 5,481.8 | 1.44× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,750.0 | 6,762.5 | 1.44× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,074.3 | 11,834.1 | 1.44× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,193.5 | 25,768.0 | 1.44× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,410.5 | 2,360.9 | 1.44× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 534.2 | 369.3 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,900.0 | 33,100.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 96,866.6 | 66,933.3 | 1.45× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 47,366.6 | 32,700.0 | 1.45× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,390.9 | 5,790.9 | 1.45× faster |
| bincount | 1,024 elements | 1,560.7 | 1,076.5 | 1.45× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 310.0 | 1.45× faster |
| Contour: isfinite all | 16,384 elements | 3,000.0 | 2,066.7 | 1.45× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,070.8 | 2,804.2 | 1.45× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 313.2 | 215.8 | 1.45× faster |
| Arguments: add casting unsafe **Below 2.0×** | 8 × 3, float64 | 770.2 | 530.0 | 1.45× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,574.0 | 3,147.0 | 1.45× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,533.3 | 32,666.6 | 1.46× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,595.2 | 4,530.5 | 1.46× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 50,466.7 | 34,666.7 | 1.46× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 314.5 | 216.0 | 1.46× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,428.1 | 2,353.1 | 1.46× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 9,912.5 | 6,800.0 | 1.46× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,357.5 | 5,047.0 | 1.46× faster |
| Output reuse: logical and: int64 / int scalar first **Below 2.0×** | 10,000 elements | 6,636.8 | 4,543.2 | 1.46× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,362.0 | 5,038.5 | 1.46× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,050.0 | 2,770.8 | 1.46× faster |
| unravel index | 1,024 elements | 1,929.5 | 1,319.7 | 1.46× faster |
| Output reuse: logical and: int64 / int scalar **Below 2.0×** | 10,000 elements | 6,617.3 | 4,521.5 | 1.46× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,900.0 | 6,762.5 | 1.46× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,900.0 | 34,766.7 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,000.0 | 34,833.3 | 1.46× faster |
| signbit | 1,024 elements | 423.0 | 288.8 | 1.46× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,490.2 | 2,382.5 | 1.46× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,099.9 | 750.1 | 1.47× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,200.0 | 1,500.1 | 1.47× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,636.0 | 4,519.7 | 1.47× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 307.0 | 209.0 | 1.47× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,012.5 | 6,812.5 | 1.47× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,243.3 | 6,952.8 | 1.47× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,243.2 | 6,951.1 | 1.47× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,828.5 | 5,988.5 | 1.47× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 318.3 | 215.8 | 1.48× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 98,700.0 | 66,866.6 | 1.48× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 284.0 | 192.3 | 1.48× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,697.7 | 4,533.5 | 1.48× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,684.2 | 4,522.5 | 1.48× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,890.9 | 5,327.3 | 1.48× faster |
| zeros | 1,024 elements | 244.7 | 165.2 | 1.48× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 298.8 | 201.5 | 1.48× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,872.7 | 5,309.1 | 1.48× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,321.0 | 4,936.8 | 1.48× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,050.0 | 8,124.0 | 1.48× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 4,963.6 | 3,345.4 | 1.48× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,636.0 | 19,970.5 | 1.48× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 1,447,433.3 | 971,866.7 | 1.49× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,387.5 | 4,954.5 | 1.49× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,398.8 | 4,951.8 | 1.49× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 4,918.2 | 3,290.9 | 1.49× faster |
| Arguments: empty dtype | 8 × 3, int64 | 188.5 | 126.0 | 1.50× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,309.1 | 4,881.8 | 1.50× faster |
| in-place power | 3 elements | 299.9 | 200.0 | 1.50× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,448.2 | 6,966.9 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,999.9 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 899.9 | 599.9 | 1.50× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,081.8 | 5,381.8 | 1.50× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 10,485.8 | 6,978.2 | 1.50× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,434.5 | 4,941.0 | 1.50× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 730.0 | 1.51× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 194.5 | 129.0 | 1.51× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,606.5 | 9,683.2 | 1.51× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,513.6 | 9,605.5 | 1.51× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,050.2 | 2,679.8 | 1.51× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,572.7 | 6,327.3 | 1.51× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,572.7 | 6,327.3 | 1.51× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,719.8 | 3,117.8 | 1.51× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,681.8 | 3,090.9 | 1.51× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,045.5 | 6,627.3 | 1.52× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,700.0 | 3,100.0 | 1.52× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,664.5 | 13,625.0 | 1.52× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,733.5 | 51,211.0 | 1.52× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 259,160.3 | 170,527.5 | 1.52× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,154.5 | 6,672.7 | 1.52× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,500.0 | 4,918.2 | 1.52× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,269.0 | 6,076.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 290.0 | 190.0 | 1.53× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,882.2 | 2,543.7 | 1.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 98,333.4 | 64,333.4 | 1.53× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,375.0 | 6,787.5 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,200.0 | 6,672.7 | 1.53× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,718.2 | 3,081.8 | 1.53× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 10,375.0 | 6,775.0 | 1.53× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,340.5 | 6,098.5 | 1.53× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 407.0 | 265.0 | 1.54× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 94,633.3 | 61,600.0 | 1.54× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 408.0 | 265.5 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,318.2 | 9,309.1 | 1.54× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,570.0 | 1,020.0 | 1.54× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 267.0 | 1.54× faster |
| Array method: astype | 3 elements | 212.7 | 138.1 | 1.54× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 408.5 | 265.0 | 1.54× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 212,802.3 | 138,010.0 | 1.54× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 266.5 | 1.54× faster |
| variable-count repeat | 8 elements, int64, contiguous | 849.9 | 550.1 | 1.55× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 409.5 | 265.0 | 1.55× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,587.5 | 6,850.0 | 1.55× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 287.5 | 186.0 | 1.55× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 411.5 | 266.0 | 1.55× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 417.0 | 269.5 | 1.55× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,600.0 | 6,850.0 | 1.55× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 411.0 | 265.5 | 1.55× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,440.0 | 930.0 | 1.55× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 410.5 | 265.0 | 1.55× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.7 | 190.2 | 1.55× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 32,966.6 | 21,266.7 | 1.55× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 412.5 | 266.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,206.3 | 1,421.9 | 1.55× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 390.8 | 251.5 | 1.55× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,018.2 | 5,154.6 | 1.56× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 739.5 | 475.0 | 1.56× faster |
| sqrt | 1,024 elements | 627.7 | 403.1 | 1.56× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,018.2 | 5,145.5 | 1.56× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,912.5 | 7,000.0 | 1.56× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,612.5 | 6,800.0 | 1.56× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,418.2 | 9,218.2 | 1.56× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 32,433.4 | 20,733.3 | 1.56× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,316.5 | 25,770.0 | 1.56× faster |
| Output reuse: prod **Below 2.0×** | 512 × 3, float64 | 3,814.7 | 2,437.8 | 1.56× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,962.5 | 7,000.0 | 1.57× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 197,460.0 | 125,920.0 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 93,266.6 | 59,466.7 | 1.57× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,966.7 | 3,166.7 | 1.57× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,572.7 | 9,281.8 | 1.57× faster |
| isfinite | 3 elements | 286.8 | 182.5 | 1.57× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 699.9 | 1.57× faster |
| nvarray | 1,024 elements | 243.6 | 154.9 | 1.57× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,090.9 | 5,145.5 | 1.57× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,918.2 | 3,127.3 | 1.57× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,472.7 | 9,200.0 | 1.57× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 279.3 | 177.5 | 1.57× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 38,366.7 | 24,366.7 | 1.57× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 282.3 | 179.3 | 1.57× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,672.7 | 4,872.7 | 1.57× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,712.5 | 6,800.0 | 1.58× faster |
| divmod | 1,024 elements | 7,884.0 | 5,002.3 | 1.58× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,681.8 | 4,872.7 | 1.58× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 418.5 | 265.0 | 1.58× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 834.0 | 528.0 | 1.58× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,145.5 | 5,154.6 | 1.58× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,358.3 | 2,754.2 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,212.9 | 1,398.0 | 1.58× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 308.5 | 194.8 | 1.58× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 742.6 | 468.7 | 1.58× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,209.1 | 5,181.8 | 1.58× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 8,081.8 | 5,100.0 | 1.58× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 8,785.7 | 5,542.9 | 1.59× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 197,720.0 | 124,620.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,699.9 | 1,700.1 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,699.9 | 1,700.0 | 1.59× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 379.7 | 239.1 | 1.59× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 1,326,033.4 | 834,466.7 | 1.59× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,508.6 | 1.59× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 714.8 | 449.2 | 1.59× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 380.5 | 239.1 | 1.59× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 265.0 | 166.5 | 1.59× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,448.5 | 5,933.0 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 95,166.7 | 59,733.3 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 95,400.0 | 59,866.7 | 1.59× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,203.0 | 2,637.5 | 1.59× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,395.8 | 2,758.3 | 1.59× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 8,857.1 | 5,557.1 | 1.59× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 96,066.6 | 60,266.7 | 1.59× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 95,233.3 | 59,733.3 | 1.59× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 298.3 | 187.0 | 1.59× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,600.0 | 26,033.3 | 1.60× faster |
| squared length | 128 values, stepped bool | 249.7 | 156.3 | 1.60× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,833.4 | 25,533.4 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.1 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.1 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| in-place true divide | 1,024 elements | 800.0 | 499.9 | 1.60× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 221,375.8 | 138,304.3 | 1.60× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 305.8 | 191.0 | 1.60× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,390.9 | 5,863.6 | 1.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 257,700.0 | 160,900.0 | 1.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 257,380.0 | 160,700.0 | 1.60× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 265.3 | 165.5 | 1.60× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,390.9 | 5,854.5 | 1.60× faster |
| minimum | 1,024 elements | 506.2 | 315.3 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 8,928.6 | 5,557.1 | 1.61× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,055.5 | 5,010.0 | 1.61× faster |
| integer pow | 3 elements, int64 | 264.3 | 164.3 | 1.61× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 195,020.0 | 121,260.0 | 1.61× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,601.9 | 1,617.2 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,565.5 | 973.0 | 1.61× faster |
| take | 1,024 elements | 2,497.5 | 1,551.8 | 1.61× faster |
| maximum | 1,024 elements | 507.5 | 315.3 | 1.61× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,031.5 | 4,989.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,153.5 | 1,957.8 | 1.61× faster |
| integer power | 3 elements, int64 | 264.4 | 164.2 | 1.61× faster |
| sin out **Below 2.0×** | 8 elements | 290.0 | 180.0 | 1.61× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.0 | 181.7 | 1.61× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 259,760.0 | 161,080.0 | 1.61× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 259,540.0 | 160,900.0 | 1.61× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 31,800.0 | 19,700.0 | 1.61× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 31,800.0 | 19,700.0 | 1.61× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 31,700.0 | 19,633.4 | 1.61× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 31,900.0 | 19,733.3 | 1.62× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 39,833.4 | 24,633.3 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 31,600.0 | 19,533.3 | 1.62× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,309.7 | 2,664.0 | 1.62× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 384.4 | 237.5 | 1.62× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,266.7 | 24,233.4 | 1.62× faster |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,703.7 | 9,685.7 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 9,057.1 | 5,585.7 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,140.6 | 1,936.3 | 1.62× faster |
| Contour: minimum identical | 2,048 elements | 822.7 | 507.2 | 1.62× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,641.5 | 9,642.5 | 1.62× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,709.1 | 6,600.0 | 1.62× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,150.0 | 708.5 | 1.62× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,537.5 | 2,791.7 | 1.63× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,575.0 | 2,812.5 | 1.63× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 835.2 | 513.3 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 31,800.0 | 19,533.3 | 1.63× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,283.7 | 788.5 | 1.63× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 19,193.0 | 11,786.2 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,581.8 | 970.5 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,900.1 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,900.1 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,099.9 | 1,899.9 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,899.9 | 1.63× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,491.7 | 2,750.0 | 1.63× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 8,757.2 | 5,357.1 | 1.63× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,173.2 | 11,726.7 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 899.9 | 550.1 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 899.9 | 550.1 | 1.64× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,966.6 | 24,366.7 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 12,471.4 | 7,600.0 | 1.64× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 19,398.7 | 11,811.6 | 1.64× faster |
| Arguments: empty dtype | 512 × 3, int64 | 230.0 | 140.0 | 1.64× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 40,366.6 | 24,566.7 | 1.64× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 12,500.0 | 7,585.7 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 12,714.3 | 7,700.0 | 1.65× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,484.7 | 11,789.3 | 1.65× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 8,857.1 | 5,357.2 | 1.65× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 8,885.7 | 5,371.4 | 1.65× faster |
| Output reuse: 2D logical or with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,480.7 | 171,285.0 | 1.66× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 228,433.0 | 138,020.0 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,475.0 | 4,512.5 | 1.66× faster |
| arange: integer step float dtype | 10,000 elements | 3,455.2 | 2,082.0 | 1.66× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 254.7 | 153.5 | 1.66× faster |
| nvarray | 3 elements | 133.9 | 80.7 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,671.4 | 7,628.6 | 1.66× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 12,642.9 | 7,600.0 | 1.66× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 387.0 | 232.5 | 1.66× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 9,014.3 | 5,414.3 | 1.66× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,627.5 | 1,577.5 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,025.0 | 1,215.6 | 1.67× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 40,933.3 | 24,566.7 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 12,842.9 | 7,700.0 | 1.67× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,809.1 | 4,681.8 | 1.67× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,326.6 | 1,393.7 | 1.67× faster |
| empty | 3 elements | 131.8 | 78.9 | 1.67× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 407.5 | 244.0 | 1.67× faster |
| prod | 1,024 elements | 2,192.5 | 1,312.3 | 1.67× faster |
| Contour: isfinite all | 10,000 elements | 1,980.0 | 1,185.0 | 1.67× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 409.5 | 245.0 | 1.67× faster |
| Output reuse: 2D logical and with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 285,929.2 | 170,926.3 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,885.7 | 7,700.0 | 1.67× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,528.1 | 1,510.2 | 1.67× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,845.5 | 4,681.8 | 1.68× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,333.3 | 24,066.7 | 1.68× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,263,900.0 | 1,350,320.0 | 1.68× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 12,742.9 | 7,600.0 | 1.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 696,560.0 | 415,380.0 | 1.68× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 410.5 | 244.5 | 1.68× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 410.0 | 244.0 | 1.68× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 410.0 | 244.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,562.5 | 4,500.0 | 1.68× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 411.0 | 244.5 | 1.68× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,587.5 | 4,512.5 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 559.5 | 332.7 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,003.1 | 1,191.0 | 1.68× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,858.3 | 2,887.5 | 1.68× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,875.0 | 2,895.8 | 1.68× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 367.0 | 218.0 | 1.68× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,841.7 | 2,875.0 | 1.68× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 412.0 | 244.5 | 1.69× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 394.7 | 234.3 | 1.69× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,979.2 | 2,954.2 | 1.69× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,636.4 | 5,118.2 | 1.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,446.3 | 2,633.2 | 1.69× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,264.2 | 1,340.9 | 1.69× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,770.8 | 2,825.0 | 1.69× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 248.7 | 147.2 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 714.1 | 422.7 | 1.69× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 5, float64 | 115,374.0 | 68,288.0 | 1.69× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,681.8 | 5,136.3 | 1.69× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 784.4 | 463.7 | 1.69× faster |
| frombuffer.writable | 1,024 elements | 171.7 | 101.5 | 1.69× faster |
| Arguments: add output broadcast **Below 2.0×** | 8 × 3, float64 | 727.0 | 429.5 | 1.69× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 414.0 | 244.5 | 1.69× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,745.5 | 5,163.6 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 715.2 | 422.3 | 1.69× faster |
| arange: float stop | 10,000 elements | 3,466.7 | 2,046.5 | 1.69× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 396.2 | 233.7 | 1.70× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 414.5 | 244.5 | 1.70× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 789.5 | 465.6 | 1.70× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 236,140.0 | 139,000.0 | 1.70× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 415.5 | 244.5 | 1.70× faster |
| Contour: same column | 10,000 × 2, float64 | 170.0 | 100.0 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 849.9 | 499.9 | 1.70× faster |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 12,824.5 | 7,539.3 | 1.70× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,400.0 | 4,350.0 | 1.70× faster |
| expm1 | 3 elements | 279.0 | 164.0 | 1.70× faster |
| arange: descending float | 10,000 elements | 3,507.3 | 2,060.7 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,937.1 | 1,137.9 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 715.6 | 420.3 | 1.70× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 415.5 | 244.0 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,750.0 | 4,550.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 702.0 | 412.1 | 1.70× faster |
| sqrt out **Below 2.0×** | 512 elements | 460.0 | 270.0 | 1.70× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,609.1 | 4,463.6 | 1.70× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 391.3 | 229.5 | 1.70× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 287.8 | 168.8 | 1.71× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 707,240.0 | 414,620.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 171.5 | 100.5 | 1.71× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,582.5 | 2,098.8 | 1.71× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,200.0 | 24,133.4 | 1.71× faster |
| zeros | 3 elements | 134.1 | 78.5 | 1.71× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 417.5 | 244.5 | 1.71× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,618.2 | 4,454.5 | 1.71× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 322.5 | 188.5 | 1.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,661.5 | 1,555.5 | 1.71× faster |
| arcsinh | 3 elements | 293.5 | 171.5 | 1.71× faster |
| rint | 1,024 elements | 458.7 | 268.0 | 1.71× faster |
| arange: fractional step | 10,000 elements | 3,508.5 | 2,048.2 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 707.0 | 412.5 | 1.71× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,825.0 | 2,812.5 | 1.72× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.5 | 188.5 | 1.72× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,958.0 | 6,384.0 | 1.72× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,717,700.0 | 1,582,980.0 | 1.72× faster |
| log1p | 3 elements | 288.5 | 168.0 | 1.72× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 318.2 | 185.2 | 1.72× faster |
| Output reuse: logical and **Below 2.0×** | 15 × 9, float64, column-major input and output | 375.5 | 218.5 | 1.72× faster |
| isfinite | 1,024 elements | 433.3 | 252.0 | 1.72× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,428.0 | 1,993.3 | 1.72× faster |
| less | 1,024 elements | 603.6 | 350.9 | 1.72× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,462.5 | 4,337.5 | 1.72× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 456.0 | 265.0 | 1.72× faster |
| Output reuse: logical or **Below 2.0×** | 15 × 9, float64, column-major input and output | 377.8 | 219.5 | 1.72× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 456.5 | 265.0 | 1.72× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 370.5 | 215.0 | 1.72× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.5 | 173.7 | 1.72× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 456.0 | 264.5 | 1.72× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 31,333.3 | 18,166.6 | 1.72× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,816.7 | 2,791.7 | 1.73× faster |
| arange: bool | 1 elements | 212.5 | 123.0 | 1.73× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 93,266.7 | 53,966.7 | 1.73× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 459.0 | 265.5 | 1.73× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 297.0 | 171.8 | 1.73× faster |
| trunc | 1,024 elements | 468.5 | 270.8 | 1.73× faster |
| sinh | 3 elements | 286.0 | 165.2 | 1.73× faster |
| exp | 3 elements | 278.7 | 161.0 | 1.73× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 458.0 | 264.5 | 1.73× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,202.8 | 16,285.8 | 1.73× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.5 | 170.0 | 1.73× faster |
| Output reuse: invert **Below 2.0×** | 15 × 9, int64, column-major input and output | 296.2 | 171.0 | 1.73× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 328.7 | 189.5 | 1.73× faster |
| equal | 1,024 elements | 608.4 | 350.7 | 1.73× faster |
| greater equal | 1,024 elements | 604.9 | 348.6 | 1.73× faster |
| not equal | 1,024 elements | 607.7 | 350.2 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,550.0 | 4,350.0 | 1.74× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,662.5 | 4,412.5 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,929.7 | 1,110.9 | 1.74× faster |
| less equal | 1,024 elements | 609.6 | 350.9 | 1.74× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.5 | 169.5 | 1.74× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,163.6 | 5,272.7 | 1.74× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 512 × 17 | 9,154.5 | 5,263.6 | 1.74× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 459.5 | 264.0 | 1.74× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,433.2 | 1,396.9 | 1.74× faster |
| arange: integer step float dtype | 576 elements | 506.5 | 290.8 | 1.74× faster |
| arcsin | 3 elements | 284.0 | 163.0 | 1.74× faster |
| greater | 1,024 elements | 605.7 | 347.5 | 1.74× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,944.0 | 6,276.0 | 1.74× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,163.6 | 5,254.5 | 1.74× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 512 × 17 | 9,163.6 | 5,254.5 | 1.74× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 464.0 | 266.0 | 1.74× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 464.0 | 266.0 | 1.74× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 327.2 | 187.5 | 1.75× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,833.3 | 23,366.7 | 1.75× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,893.0 | 2,227.5 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 699.9 | 400.0 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 93,966.7 | 53,700.0 | 1.75× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 840.0 | 480.0 | 1.75× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 76,631.5 | 43,786.5 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 93,366.6 | 53,333.4 | 1.75× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 464.0 | 265.0 | 1.75× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 464.0 | 265.0 | 1.75× faster |
| Output reuse: bitwise and **Below 2.0×** | 15 × 9, int64, column-major input and output | 327.0 | 186.7 | 1.75× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 92,966.6 | 53,066.6 | 1.75× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,647.3 | 1,508.6 | 1.75× faster |
| Output reuse: invert **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 17,023.8 | 9,687.3 | 1.76× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 323.5 | 184.0 | 1.76× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 331.0 | 188.3 | 1.76× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.2 | 183.2 | 1.76× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 121,780.0 | 69,234.0 | 1.76× faster |
| arctan | 3 elements | 285.5 | 162.2 | 1.76× faster |
| Contour: same column | 40 × 2, float64 | 157.5 | 89.5 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,000.0 | 52,266.7 | 1.76× faster |
| Output reuse: bitwise xor **Below 2.0×** | 15 × 9, int64, column-major input and output | 329.3 | 187.0 | 1.76× faster |
| frombuffer | 1,024 elements | 173.5 | 98.5 | 1.76× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.3 | 168.8 | 1.76× faster |
| square | 1,024 elements | 465.5 | 264.2 | 1.76× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 92,833.3 | 52,666.7 | 1.76× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 520.0 | 295.0 | 1.76× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,819.1 | 2,733.3 | 1.76× faster |
| log10 | 3 elements | 290.5 | 164.8 | 1.76× faster |
| Contour: same column | 1,000 × 2, float64 | 158.0 | 89.5 | 1.77× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 89,800.0 | 50,866.7 | 1.77× faster |
| count nonzero | 3 elements | 227.7 | 129.0 | 1.77× faster |
| pow | 3 elements | 282.8 | 160.2 | 1.77× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 93,000.0 | 52,666.7 | 1.77× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 347.0 | 196.5 | 1.77× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 92,400.0 | 52,300.0 | 1.77× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 588.0 | 332.7 | 1.77× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,366.6 | 22,833.3 | 1.77× faster |
| integer operator.power | 3 elements, int64 | 279.6 | 158.1 | 1.77× faster |
| arange: float dtype | 10,000 elements | 3,454.7 | 1,951.8 | 1.77× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 327.5 | 185.0 | 1.77× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 424.0 | 239.5 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 730.5 | 412.5 | 1.77× faster |
| power | 3 elements | 283.6 | 160.1 | 1.77× faster |
| Arguments: full dtype | 512 × 3, int64 | 930.0 | 525.0 | 1.77× faster |
| log2 | 3 elements | 280.0 | 158.0 | 1.77× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,819.1 | 2,719.1 | 1.77× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,215.5 | 4,069.5 | 1.77× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.3 | 184.5 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 31,400.0 | 17,700.0 | 1.77× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,005.0 | 566.5 | 1.77× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,162.6 | 6,291.7 | 1.77× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,725.8 | 2,099.2 | 1.77× faster |
| Arguments: unravel index order | 8 coordinates, F order | 671.5 | 378.2 | 1.78× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 31,366.6 | 17,666.6 | 1.78× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 31,733.3 | 17,866.6 | 1.78× faster |
| frombuffer | 3 elements | 175.0 | 98.5 | 1.78× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 31,566.7 | 17,766.6 | 1.78× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 449.9 | 1.78× faster |
| Output reuse: bitwise or **Below 2.0×** | 15 × 9, int64, column-major input and output | 327.5 | 184.0 | 1.78× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 796.2 | 447.2 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,450.8 | 1,938.3 | 1.78× faster |
| log | 3 elements | 281.7 | 158.2 | 1.78× faster |
| copysign | 1,024 elements | 733.2 | 411.7 | 1.78× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,318.0 | 1,301.2 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.8 | 1,908.6 | 1.78× faster |
| Arguments: repeat counts | 512 × 3, float64 | 3,655.0 | 2,050.0 | 1.78× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 31,500.0 | 17,666.6 | 1.78× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,300.0 | 2,971.4 | 1.78× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 31,766.6 | 17,800.0 | 1.78× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 474.0 | 265.5 | 1.79× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,145.5 | 4,000.0 | 1.79× faster |
| arctan2 | 3 elements | 284.9 | 159.5 | 1.79× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 31,633.4 | 17,700.0 | 1.79× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.0 | 186.2 | 1.79× faster |
| Column-major output: square | 15 × 9, float64, transposed | 341.3 | 190.7 | 1.79× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,062.5 | 5,062.5 | 1.79× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 475.5 | 265.5 | 1.79× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,304.8 | 2,961.9 | 1.79× faster |
| ravel multi index | 1,024 elements | 3,720.3 | 2,077.0 | 1.79× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 427.8 | 238.8 | 1.79× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,909.5 | 2,738.1 | 1.79× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 12,457.1 | 6,942.8 | 1.79× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,162.5 | 5,100.0 | 1.80× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,980.0 | 2,214.0 | 1.80× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,017.5 | 566.0 | 1.80× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 12,485.7 | 6,942.8 | 1.80× faster |
| variable-count repeat | 8 elements, float64, contiguous | 899.9 | 500.1 | 1.80× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,977.0 | 2,766.0 | 1.80× faster |
| floor | 1,024 elements | 428.4 | 238.1 | 1.80× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 431.5 | 239.7 | 1.80× faster |
| interp.periodic | 1,024 elements | 25,937.0 | 14,411.0 | 1.80× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 414.5 | 230.2 | 1.80× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,342.9 | 2,966.7 | 1.80× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 336.0 | 186.5 | 1.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,876,680.0 | 2,703,720.0 | 1.80× faster |
| Arguments: ones dtype | 512 × 3, int64 | 920.0 | 510.0 | 1.80× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,914.3 | 2,723.8 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 746.5 | 413.3 | 1.81× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,342.9 | 2,957.1 | 1.81× faster |
| empty | 1,024 elements | 154.1 | 85.3 | 1.81× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,500.0 | 6,914.3 | 1.81× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,200.0 | 5,087.5 | 1.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 540.0 | 298.5 | 1.81× faster |
| Output reuse: negative **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 556.0 | 307.3 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 249.0 | 137.5 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 12,571.4 | 6,942.8 | 1.81× faster |
| ceil | 1,024 elements | 430.3 | 237.4 | 1.81× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,048.0 | 3,335.3 | 1.81× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,966.7 | 2,738.1 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 12,542.9 | 6,914.3 | 1.81× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,880.5 | 13,160.5 | 1.81× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,245.5 | 3,990.9 | 1.82× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 235,791.8 | 129,823.0 | 1.82× faster |
| Column-major output: square | 16 × 8, float64, transposed | 344.8 | 189.8 | 1.82× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,225.0 | 5,075.0 | 1.82× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,387.5 | 5,162.5 | 1.82× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 412.0 | 226.5 | 1.82× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,464.0 | 129,967.2 | 1.82× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 12,585.7 | 6,914.3 | 1.82× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 372.5 | 204.5 | 1.82× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 342.2 | 187.7 | 1.82× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.0 | 189.3 | 1.82× faster |
| arange: bool | 2 elements | 224.3 | 123.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,198.0 | 1,205.5 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 12,685.7 | 6,957.1 | 1.82× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,071.4 | 2,781.0 | 1.82× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 344.8 | 189.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,139.8 | 1,172.7 | 1.82× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,961.9 | 2,719.1 | 1.82× faster |
| Output reuse: greater **Below 2.0×** | 15 × 9, float64, column-major input and output | 348.3 | 190.8 | 1.83× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 487.5 | 267.0 | 1.83× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 542.7 | 297.3 | 1.83× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,593.5 | 1,967.0 | 1.83× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.7 | 189.7 | 1.83× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 996.0 | 545.0 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,742.9 | 6,971.4 | 1.83× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.5 | 189.0 | 1.83× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 333.2 | 182.2 | 1.83× faster |
| Output reuse: positive **Below 2.0×** | 4 × 4 × 8, reversed float64 input and stepped output | 586.0 | 320.2 | 1.83× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 443.0 | 242.0 | 1.83× faster |
| Output reuse: greater equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 352.5 | 192.5 | 1.83× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,275.0 | 5,062.5 | 1.83× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,081.0 | 2,771.4 | 1.83× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,100.1 | 600.0 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 2,004.4 | 1,093.0 | 1.83× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 443.0 | 241.5 | 1.83× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 443.0 | 241.5 | 1.83× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.0 | 192.3 | 1.84× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 443.5 | 241.5 | 1.84× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 376.5 | 205.0 | 1.84× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.5 | 242.0 | 1.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 24,657.5 | 13,423.0 | 1.84× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.8 | 188.7 | 1.84× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,666.5 | 9,069.5 | 1.84× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,734.5 | 22,165.5 | 1.84× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 368.5 | 200.5 | 1.84× faster |
| Column-major output: add | 16 × 8, float64, transposed | 377.2 | 205.2 | 1.84× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,512.5 | 5,175.0 | 1.84× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 375.5 | 204.3 | 1.84× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 444.0 | 241.5 | 1.84× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 444.0 | 241.5 | 1.84× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,354.5 | 4,000.0 | 1.84× faster |
| Column-major output: add | 15 × 9, int64, transposed | 373.3 | 202.8 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,281.3 | 1,782.0 | 1.84× faster |
| Output reuse: less **Below 2.0×** | 15 × 9, float64, column-major input and output | 352.2 | 191.3 | 1.84× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 89,466.7 | 48,566.6 | 1.84× faster |
| Output reuse: equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 350.5 | 190.2 | 1.84× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 348.3 | 189.0 | 1.84× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 445.0 | 241.5 | 1.84× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 369.0 | 200.3 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 787.5 | 427.3 | 1.84× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 524.7 | 284.7 | 1.84× faster |
| Output reuse: not equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 350.3 | 190.0 | 1.84× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 732.0 | 397.0 | 1.84× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,816.0 | 27,539.7 | 1.85× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 392.7 | 212.7 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 450.5 | 244.0 | 1.85× faster |
| sqrt out **Below 2.0×** | 8 elements | 240.0 | 130.0 | 1.85× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 446.0 | 241.5 | 1.85× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,863.0 | 13,436.0 | 1.85× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.7 | 185.7 | 1.85× faster |
| true divide | 1,024 elements | 496.7 | 268.4 | 1.85× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 381.0 | 205.8 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,354.3 | 1,810.9 | 1.85× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 447.5 | 241.5 | 1.85× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 347.0 | 187.2 | 1.85× faster |
| Column-major output: add | 15 × 9, float64, transposed | 381.7 | 206.0 | 1.85× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 696.5 | 375.8 | 1.85× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 85,333.4 | 46,033.3 | 1.85× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 376.5 | 203.0 | 1.85× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,578.5 | 1,389.8 | 1.86× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 456.5 | 246.0 | 1.86× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 445.5 | 240.0 | 1.86× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 446.5 | 240.5 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 543.3 | 292.5 | 1.86× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 457.0 | 246.0 | 1.86× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 446.0 | 240.0 | 1.86× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 446.0 | 240.0 | 1.86× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 447.0 | 240.5 | 1.86× faster |
| Output reuse: logical xor **Below 2.0×** | 15 × 9, float64, column-major input and output | 399.3 | 214.8 | 1.86× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 457.5 | 246.0 | 1.86× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,778.5 | 125,696.0 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 555.2 | 298.5 | 1.86× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 446.5 | 240.0 | 1.86× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 447.5 | 240.5 | 1.86× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 447.0 | 240.0 | 1.86× faster |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 380.0 | 204.0 | 1.86× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 742.2 | 398.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 126.0 | 1.87× faster |
| Output reuse: less equal **Below 2.0×** | 15 × 9, float64, column-major input and output | 356.2 | 191.0 | 1.87× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 752,880.0 | 403,560.0 | 1.87× faster |
| minimum | 512 × 1, float64 | 453.2 | 242.8 | 1.87× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 450.0 | 241.0 | 1.87× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 459.5 | 246.0 | 1.87× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 459.5 | 246.0 | 1.87× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 374.0 | 200.0 | 1.87× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,562.5 | 5,112.5 | 1.87× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 684.0 | 365.6 | 1.87× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 405.5 | 216.7 | 1.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 546.7 | 292.2 | 1.87× faster |
| arccos | 3 elements | 248.8 | 133.0 | 1.87× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 448.5 | 239.5 | 1.87× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,014.5 | 541.5 | 1.87× faster |
| Column-major output: add | 16 × 8, int64, transposed | 379.5 | 202.5 | 1.87× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 462.0 | 246.5 | 1.87× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 453.0 | 241.5 | 1.88× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 461.5 | 246.0 | 1.88× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 451.5 | 240.5 | 1.88× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 746.3 | 397.5 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,850.0 | 8,440.0 | 1.88× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 368.8 | 196.2 | 1.88× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,661.4 | 1,415.8 | 1.88× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 377.5 | 200.8 | 1.88× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 375.2 | 199.5 | 1.88× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 550.3 | 292.5 | 1.88× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 362.2 | 192.5 | 1.88× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 322,154.5 | 171,164.7 | 1.88× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 367.5 | 195.3 | 1.88× faster |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 384.0 | 204.0 | 1.88× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 748.5 | 397.5 | 1.88× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 366.8 | 194.8 | 1.88× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 381.0 | 202.3 | 1.88× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 463.5 | 246.0 | 1.88× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 748.5 | 397.2 | 1.88× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 464.5 | 246.5 | 1.88× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 367.0 | 194.8 | 1.88× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 452.5 | 240.0 | 1.89× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,405.1 | 1,275.0 | 1.89× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 524.0 | 277.5 | 1.89× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 454.5 | 240.5 | 1.89× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 371.3 | 196.3 | 1.89× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,012.8 | 2,649.5 | 1.89× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 464.5 | 245.5 | 1.89× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 412.0 | 217.8 | 1.89× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 386.0 | 204.0 | 1.89× faster |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 386.0 | 204.0 | 1.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 518.7 | 274.0 | 1.89× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 378.2 | 199.8 | 1.89× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.0 | 193.8 | 1.89× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 371.0 | 195.7 | 1.90× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 369.2 | 194.8 | 1.90× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 476.0 | 251.0 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 6,299.9 | 1.90× faster |
| Column-major output: less | 16 × 8, float64, transposed | 368.5 | 194.3 | 1.90× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 461.0 | 243.0 | 1.90× faster |
| Column-major output: less | 15 × 9, float64, transposed | 381.5 | 201.0 | 1.90× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,407.8 | 1,268.0 | 1.90× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.5 | 193.0 | 1.90× faster |
| variable-count repeat | 8 elements, float64, reversed | 949.9 | 500.1 | 1.90× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 274.0 | 144.3 | 1.90× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.1 | 500.1 | 1.90× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,412.9 | 1,269.5 | 1.90× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 756.0 | 397.5 | 1.90× faster |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 388.0 | 204.0 | 1.90× faster |
| divide | 1,024 elements | 507.8 | 267.0 | 1.90× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,420.7 | 1,272.3 | 1.90× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,411.3 | 1,267.2 | 1.90× faster |
| tan | 3 elements | 248.0 | 130.3 | 1.90× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 87,200.0 | 45,766.7 | 1.91× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 505.2 | 265.0 | 1.91× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,936.4 | 3,636.4 | 1.91× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 366.0 | 191.8 | 1.91× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 413.3 | 216.5 | 1.91× faster |
| cos | 3 elements | 244.1 | 127.8 | 1.91× faster |
| size | 3 elements | 185.8 | 97.2 | 1.91× faster |
| size | 1,024 elements | 186.7 | 97.7 | 1.91× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,426.6 | 1,268.7 | 1.91× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,818.0 | 6,699.5 | 1.91× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,030.7 | 2,627.7 | 1.91× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,018.2 | 3,654.5 | 1.92× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 540.8 | 281.5 | 1.92× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 329.0 | 171.2 | 1.92× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 510.0 | 1.92× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,254.3 | 1,693.5 | 1.92× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,250.0 | 9,483.3 | 1.92× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 474.5 | 246.5 | 1.92× faster |
| isinf | 1,024 elements | 463.2 | 240.5 | 1.93× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,659.6 | 1,380.7 | 1.93× faster |
| sin | 3 elements | 249.1 | 129.2 | 1.93× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 475.5 | 246.5 | 1.93× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed int64 input and stepped output | 593.3 | 307.5 | 1.93× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,027.3 | 3,636.4 | 1.93× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,680.9 | 2,419.0 | 1.94× faster |
| square | 3 elements | 277.8 | 143.5 | 1.94× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,163.6 | 3,700.0 | 1.94× faster |
| random.randint | 1,024 elements | 8,061.2 | 4,163.5 | 1.94× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,749.3 | 1,418.9 | 1.94× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 **Below 2.0×** | 576 × 3 | 2,673.7 | 1,378.9 | 1.94× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,640.0 | 2,391.5 | 1.94× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 392.0 | 202.0 | 1.94× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.9 | 1,310.2 | 1.94× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,965.5 | 8,209.2 | 1.94× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,554.3 | 1,313.3 | 1.94× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,952.0 | 53,402.3 | 1.95× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 384.8 | 197.5 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.5 | 164.5 | 1.95× faster |
| Arguments: bincount minlength | 8 elements | 331.2 | 170.0 | 1.95× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,569.1 | 1,317.2 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,690.5 | 2,404.8 | 1.95× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,200.0 | 3,690.9 | 1.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,715.0 | 8,055.0 | 1.95× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 363.0 | 186.0 | 1.95× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 369.5 | 189.2 | 1.95× faster |
| Output reuse: invert **Below 2.0×** | 4 × 4 × 8, reversed bool input and stepped output | 638.0 | 326.7 | 1.95× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 18,300.0 | 9,366.7 | 1.95× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,866.7 | 20,400.0 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,564.1 | 1,310.9 | 1.96× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,632.0 | 2,368.0 | 1.96× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,849.0 | 1,967.0 | 1.96× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,564.5 | 1,310.2 | 1.96× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,097,060.0 | 1,582,040.0 | 1.96× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,050.0 | 536.0 | 1.96× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 6,200.0 | 1.96× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,170.0 | 3,147.5 | 1.96× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,875.3 | 52,987.3 | 1.96× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 335.2 | 171.0 | 1.96× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 2,561.3 | 1,306.2 | 1.96× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,255.0 | 1,150.0 | 1.96× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 340.8 | 173.7 | 1.96× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 343.7 | 175.2 | 1.96× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 340.5 | 173.5 | 1.96× faster |
| Output reuse: vecdot **Below 2.0×** | 8 × 3, float64 | 552.7 | 281.5 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,760.0 | 8,025.0 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 568.5 | 289.2 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,766.7 | 2,423.8 | 1.97× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,039.5 | 528.5 | 1.97× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 587.1 | 298.4 | 1.97× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 338.5 | 172.0 | 1.97× faster |
| Contour: isfinite all | 4,096 elements | 1,160.4 | 589.6 | 1.97× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 714.5 | 363.0 | 1.97× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,135.2 | 3,116.5 | 1.97× faster |
| arange: integer step | 10,000 elements | 2,051.0 | 1,041.8 | 1.97× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,275.0 | 1,662.5 | 1.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 3,433.3 | 1,742.9 | 1.97× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,519.0 | 1,785.7 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,362.1 | 1,197.7 | 1.97× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,425.0 | 2,241.7 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 516.5 | 261.5 | 1.98× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.8 | 1,193.4 | 1.98× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 658.3 | 333.0 | 1.98× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,234.5 | 6,692.5 | 1.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 5,400.0 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,360.9 | 1,191.4 | 1.98× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,100.0 | 555.0 | 1.98× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,804.8 | 2,423.8 | 1.98× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 208.7 | 105.2 | 1.98× faster |
| copysign | 3 elements | 298.5 | 150.5 | 1.98× faster |
| Contour: fill rows | 40 × 2, float64 | 451.5 | 227.5 | 1.98× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,375.4 | 1,196.5 | 1.99× faster |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 794.2 | 400.0 | 1.99× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,370.3 | 1,193.0 | 1.99× faster |
| Array method: flatten | 3 elements | 173.5 | 87.3 | 1.99× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,381.2 | 1,196.5 | 1.99× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,250.0 | 1,130.0 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 930.5 | 467.2 | 1.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 3,471.4 | 1,742.9 | 1.99× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,583.3 | 2,300.0 | 1.99× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,561.9 | 1,785.7 | 1.99× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,308.3 | 1,658.3 | 1.99× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,914.3 | 2,461.9 | 2.00× faster |
| logical xor | 1,024 elements | 937.6 | 469.5 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,461.9 | 1,733.3 | 2.00× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 485.5 | 243.0 | 2.00× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.1 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.1 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,466.7 | 1,733.3 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,720.0 | 860.0 | 2.00× faster |
| in-place multiply | 1,024 elements | 1,000.0 | 499.9 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,287.5 | 1,143.0 | 2.00× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,585.7 | 1,790.5 | 2.00× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,666.7 | 1,828.6 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 585.9 | 292.2 | 2.01× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 144,482.0 | 72,044.0 | 2.01× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,441.0 | 6,697.5 | 2.01× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 90,800.0 | 45,166.7 | 2.01× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,066.7 | 22,400.0 | 2.01× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,329.2 | 1,654.2 | 2.01× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 278,057.2 | 138,141.0 | 2.01× faster |
| fmin | 3 elements | 310.5 | 154.3 | 2.01× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 345.0 | 171.3 | 2.01× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 491.0 | 243.5 | 2.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 5,300.2 | 2.02× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 977.5 | 484.0 | 2.02× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 23,718.9 | 11,739.1 | 2.02× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,689.5 | 1,329.8 | 2.02× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,304.2 | 1,633.3 | 2.02× faster |
| unravel index | 3 elements | 521.8 | 257.7 | 2.02× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,487.5 | 2,216.7 | 2.02× faster |
| trunc | 3 elements | 283.7 | 140.0 | 2.03× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,876.2 | 2,404.8 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 255.0 | 125.8 | 2.03× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 14,290.9 | 7,045.5 | 2.03× faster |
| rint | 3 elements | 276.0 | 136.0 | 2.03× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 79,500.0 | 39,166.7 | 2.03× faster |
| ndim | 3 elements | 157.5 | 77.5 | 2.03× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 488.0 | 240.0 | 2.03× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 487.5 | 239.5 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,638.1 | 1,785.7 | 2.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 5,038.1 | 2,471.4 | 2.04× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,757.1 | 1,842.9 | 2.04× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,516.7 | 2,212.5 | 2.04× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,899.9 | 2,400.0 | 2.04× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 489.0 | 239.5 | 2.04× faster |
| ndim | 1,024 elements | 157.3 | 77.0 | 2.04× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,318.0 | 14,354.0 | 2.04× faster |
| bincount | 3 elements | 285.5 | 139.8 | 2.04× faster |
| fabs | 3 elements | 281.5 | 137.8 | 2.04× faster |
| fmax | 3 elements | 313.8 | 153.5 | 2.04× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,483.3 | 1,704.2 | 2.04× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,475.0 | 1,700.0 | 2.04× faster |
| empty like | 3 elements | 226.5 | 110.7 | 2.05× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,378.0 | 14,360.5 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 796.5 | 389.3 | 2.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,547.6 | 1,733.3 | 2.05× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,675.0 | 2,283.3 | 2.05× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 880.0 | 429.7 | 2.05× faster |
| squared length | 128 values, packed bool | 203.3 | 99.3 | 2.05× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 490.5 | 239.5 | 2.05× faster |
| Arguments: bincount weights | 8 elements | 360.5 | 176.0 | 2.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,571.4 | 1,742.9 | 2.05× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 247,160.0 | 120,600.0 | 2.05× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,909.5 | 2,395.2 | 2.05× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 492.0 | 240.0 | 2.05× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 44,966.7 | 21,933.3 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,007.0 | 978.5 | 2.05× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 493.5 | 240.5 | 2.05× faster |
| Array method: flatten | 1,024 elements | 359.9 | 175.4 | 2.05× faster |
| Arguments: empty like shape | 8 × 3, float64 | 285.3 | 139.0 | 2.05× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 491.5 | 239.5 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,684.0 | 1,794.4 | 2.05× faster |
| isnan | 3 elements | 284.0 | 138.3 | 2.05× faster |
| signbit | 3 elements | 280.5 | 136.5 | 2.05× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 493.5 | 240.0 | 2.06× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 493.5 | 240.0 | 2.06× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 562.5 | 273.5 | 2.06× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 9, float64 | 513.5 | 249.5 | 2.06× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 492.0 | 239.0 | 2.06× faster |
| arange: float stop | 576 elements | 540.8 | 262.5 | 2.06× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,558.3 | 2,212.5 | 2.06× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 494.5 | 240.0 | 2.06× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,133.4 | 21,900.0 | 2.06× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,133.4 | 21,900.0 | 2.06× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 506.0 | 245.5 | 2.06× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 495.0 | 240.0 | 2.06× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 494.0 | 239.5 | 2.06× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,373.3 | 11,805.7 | 2.06× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 495.5 | 240.0 | 2.06× faster |
| array | 3 elements | 234.9 | 113.7 | 2.07× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,250.0 | 8,833.3 | 2.07× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,512.5 | 1,700.0 | 2.07× faster |
| integer multiply | 1,024 elements, int64 | 782.4 | 378.6 | 2.07× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 134,896.0 | 65,270.0 | 2.07× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 495.0 | 239.5 | 2.07× faster |
| Arguments: empty like shape | 512 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 497.5 | 240.5 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 679.5 | 328.2 | 2.07× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 497.0 | 240.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 523.0 | 252.5 | 2.07× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 14,409.1 | 6,954.5 | 2.07× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,491.7 | 1,683.3 | 2.07× faster |
| count nonzero | 1,024 elements | 585.5 | 282.2 | 2.07× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 497.0 | 239.5 | 2.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.1 | 5,299.9 | 2.08× faster |
| full | 1,024 elements | 734.7 | 354.0 | 2.08× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 18,233.3 | 8,783.3 | 2.08× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,285.5 | 1,099.2 | 2.08× faster |
| Output reuse: fmin: paired column views, independent, separate | 512 rows, parent width 8, float64 | 511.5 | 246.0 | 2.08× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 498.0 | 239.5 | 2.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,695.2 | 1,776.2 | 2.08× faster |
| Array method: copy | 3 elements | 171.5 | 82.4 | 2.08× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 501.5 | 240.5 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.8 | 1,130.5 | 2.09× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 434.0 | 208.0 | 2.09× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 501.0 | 240.0 | 2.09× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,628.6 | 1,738.1 | 2.09× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,609.5 | 1,728.6 | 2.09× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,668.0 | 24,250.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 924.6 | 442.2 | 2.09× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,714.3 | 1,776.2 | 2.09× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 90,766.7 | 43,399.9 | 2.09× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 503.0 | 240.5 | 2.09× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 503.0 | 240.5 | 2.09× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 212,292.0 | 101,468.0 | 2.09× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,524.5 | 1,684.0 | 2.09× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,787.7 | 1,331.6 | 2.09× faster |
| integer add | 1,024 elements, int64 | 483.3 | 230.8 | 2.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 5,300.2 | 2.09× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 357.3 | 170.5 | 2.10× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,037.7 | 62,524.5 | 2.10× faster |
| bitwise or | 1,024 elements | 483.5 | 230.6 | 2.10× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,517.5 | 53,166.5 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 265.4 | 126.5 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 360.5 | 171.9 | 2.10× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,751.2 | 177,211.7 | 2.10× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 229,298.8 | 109,285.2 | 2.10× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,787.7 | 1,328.1 | 2.10× faster |
| bitwise xor | 1,024 elements | 485.7 | 231.3 | 2.10× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 161,876.0 | 77,018.0 | 2.10× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,915.8 | 62,282.8 | 2.10× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 504.5 | 240.0 | 2.10× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,155.5 | 62,378.7 | 2.10× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 285.5 | 135.7 | 2.10× faster |
| count nonzero | 128 values, packed bool | 203.0 | 96.5 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 968.4 | 460.2 | 2.10× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 276.2 | 131.3 | 2.10× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,194.7 | 62,329.7 | 2.10× faster |
| integer subtract | 1,024 elements, int64 | 485.0 | 230.3 | 2.11× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 434.0 | 206.0 | 2.11× faster |
| Array method: copy | 1,024 elements | 359.8 | 170.7 | 2.11× faster |
| bitwise and | 1,024 elements | 488.2 | 231.6 | 2.11× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 157,820.0 | 74,756.0 | 2.11× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 80,933.3 | 38,333.3 | 2.11× faster |
| Arguments: sort axis | 8 × 3, float64 | 775.5 | 367.0 | 2.11× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 135,402.0 | 64,060.0 | 2.11× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,212.3 | 2,938.2 | 2.11× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,599.0 | 2,175.0 | 2.11× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,700.0 | 2,220.8 | 2.12× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,039.7 | 3,798.2 | 2.12× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 134,486.0 | 63,500.0 | 2.12× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,846.0 | 24,478.0 | 2.12× faster |
| isinf | 3 elements | 290.8 | 137.3 | 2.12× faster |
| integer remainder | 3 elements, int64 | 264.3 | 124.7 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,340.6 | 1,103.1 | 2.12× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 578.5 | 272.5 | 2.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,261.8 | 48,622.3 | 2.12× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 39,533.3 | 18,600.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 264.6 | 124.5 | 2.13× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,149.0 | 48,509.2 | 2.13× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 225,843.2 | 106,093.8 | 2.13× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 135,926.0 | 63,846.0 | 2.13× faster |
| deg2rad | 3 elements | 241.6 | 113.4 | 2.13× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 39,533.3 | 18,533.4 | 2.13× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,944.3 | 48,257.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 362.5 | 169.9 | 2.13× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 81,033.3 | 37,966.6 | 2.13× faster |
| add | 1,024 elements | 500.0 | 234.2 | 2.13× faster |
| hypot | 3 elements | 268.4 | 125.7 | 2.14× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 77,533.4 | 36,300.0 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,085.2 | 975.8 | 2.14× faster |
| logical or | 1,024 elements | 1,024.9 | 478.8 | 2.14× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 25,217.0 | 11,780.1 | 2.14× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 135,456.0 | 63,268.0 | 2.14× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 224,072.0 | 104,651.0 | 2.14× faster |
| rad2deg | 3 elements | 240.2 | 112.2 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.3 | 1,099.2 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 364.8 | 170.3 | 2.14× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 246.7 | 115.0 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 390.6 | 182.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,089.8 | 973.8 | 2.15× faster |
| degrees | 3 elements | 240.7 | 112.1 | 2.15× faster |
| multiply | 1,024 elements | 502.9 | 234.2 | 2.15× faster |
| radians | 3 elements | 241.8 | 112.6 | 2.15× faster |
| Output reuse: left shift | 512 × 3, int64 | 651.0 | 303.0 | 2.15× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,137.5 | 6,112.5 | 2.15× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,653.0 | 2,164.0 | 2.15× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 370.0 | 172.0 | 2.15× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 370.0 | 172.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,934.4 | 899.2 | 2.15× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 9, float64 | 216,310.0 | 100,548.0 | 2.15× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 134,642.0 | 62,576.0 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 697.7 | 324.2 | 2.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,936.7 | 900.0 | 2.15× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,762.5 | 2,212.5 | 2.15× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 130.0 | 2.15× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,018,980.0 | 937,020.0 | 2.15× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 113,880.5 | 52,847.0 | 2.15× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,700.0 | 2,179.2 | 2.16× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,658.0 | 62,868.0 | 2.16× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 90,166.7 | 41,766.7 | 2.16× faster |
| round.decimals | 1,024 elements | 2,179.8 | 1,009.2 | 2.16× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,080.0 | 500.0 | 2.16× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 41,833.4 | 19,366.7 | 2.16× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 89,366.6 | 41,366.7 | 2.16× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 283.2 | 131.0 | 2.16× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,465.2 | 1,601.3 | 2.16× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 727.0 | 335.8 | 2.17× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 185,933.4 | 85,866.7 | 2.17× faster |
| Contour: readonly view | 12 × 2, float64 | 195.0 | 90.0 | 2.17× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,684.0 | 62,622.0 | 2.17× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,818.0 | 4,528.5 | 2.17× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,237.5 | 6,100.0 | 2.17× faster |
| around.decimals | 1,024 elements | 2,205.7 | 1,015.7 | 2.17× faster |
| Output reuse: sign | 512 × 3, float64 | 949.0 | 437.0 | 2.17× faster |
| Contour: readonly view | 100 × 2, float64 | 195.5 | 90.0 | 2.17× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,080.5 | 30,875.0 | 2.17× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 135,060.0 | 62,120.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.3 | 1,101.6 | 2.17× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 448.0 | 206.0 | 2.17× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,507.2 | 1,612.0 | 2.18× faster |
| integer operator.multiply | 1,024 elements, int64 | 801.0 | 368.0 | 2.18× faster |
| Contour: readonly view | 1,000 × 2, float64 | 196.0 | 90.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,137.1 | 1,439.8 | 2.18× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 89,333.4 | 41,000.0 | 2.18× faster |
| subtract | 1,024 elements | 511.1 | 234.5 | 2.18× faster |
| Contour: readonly view | 36 × 2, float64 | 196.5 | 90.0 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 309.5 | 141.8 | 2.18× faster |
| mod | 3 elements | 285.2 | 130.6 | 2.18× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 25,808.2 | 11,815.1 | 2.18× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.8 | 93.2 | 2.18× faster |
| remainder | 3 elements | 285.1 | 130.3 | 2.19× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,900.0 | 2,237.5 | 2.19× faster |
| Output reuse: take | 512 × 3, float64 | 3,466.5 | 1,581.7 | 2.19× faster |
| logical and | 1,024 elements | 1,039.7 | 474.4 | 2.19× faster |
| logical not | 1,024 elements | 685.1 | 312.5 | 2.19× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,163.8 | 2,355.5 | 2.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,926.0 | 878.5 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,402.3 | 1,095.7 | 2.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.2 | 101.7 | 2.19× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,095.8 | 1,866.7 | 2.19× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,095.8 | 1,866.7 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,188.7 | 1,453.1 | 2.19× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,070.8 | 1,854.2 | 2.20× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,938.7 | 883.0 | 2.20× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,912.3 | 1,326.3 | 2.20× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,456.0 | 1,118.5 | 2.20× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,453.5 | 1,117.3 | 2.20× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 186,366.6 | 84,833.3 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,299.9 | 1,500.1 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,009.7 | 459.0 | 2.20× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 182,966.7 | 83,166.6 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.1 | 1,500.0 | 2.20× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,091.7 | 1,858.3 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,535.9 | 1,151.6 | 2.20× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,104.2 | 1,862.5 | 2.20× faster |
| full like | 1,024 elements | 873.0 | 396.0 | 2.20× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,116.7 | 1,866.7 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,968.4 | 892.2 | 2.21× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,584.5 | 15,673.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 962.1 | 435.9 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.4 | 1,146.9 | 2.21× faster |
| Output reuse: radians | 8 × 3, float64 | 225.3 | 102.0 | 2.21× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 182,366.7 | 82,566.7 | 2.21× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 225,737.0 | 101,907.0 | 2.22× faster |
| isnan | 1,024 elements | 452.5 | 204.2 | 2.22× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,915.8 | 1,315.8 | 2.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,547.5 | 1,600.5 | 2.22× faster |
| floor divide | 3 elements | 286.4 | 129.2 | 2.22× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 860.5 | 388.0 | 2.22× faster |
| fmin.different | 3 elements | 286.3 | 129.0 | 2.22× faster |
| arange: integer step | 576 elements | 494.5 | 222.8 | 2.22× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,133.8 | 62,667.3 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.8 | 262.5 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,486.3 | 1,119.5 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 586.7 | 264.1 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 727.3 | 327.3 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 397.7 | 178.9 | 2.22× faster |
| isscalar | 3 elements | 490.2 | 220.3 | 2.23× faster |
| isscalar | 1,024 elements | 488.2 | 219.2 | 2.23× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 4,899.9 | 2,200.0 | 2.23× faster |
| Output reuse: signbit | 8 × 3, float64 | 208.3 | 93.5 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.6 | 258.6 | 2.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,939.7 | 104,013.3 | 2.23× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,154.2 | 1,862.5 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 714.8 | 320.3 | 2.23× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,012.5 | 2,245.8 | 2.23× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 552.5 | 247.5 | 2.23× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,941.0 | 7,140.5 | 2.23× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 462.5 | 207.0 | 2.23× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 610.2 | 273.0 | 2.24× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 467.7 | 209.3 | 2.24× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 83,833.4 | 37,500.0 | 2.24× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 241,204.8 | 107,799.5 | 2.24× faster |
| shape | 1,024 elements | 173.5 | 77.5 | 2.24× faster |
| ones | 1,024 elements | 772.0 | 344.8 | 2.24× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,407.3 | 62,254.0 | 2.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,112.8 | 943.2 | 2.24× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,732.0 | 1,665.5 | 2.24× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 227,770.0 | 101,645.0 | 2.24× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 90,099.9 | 40,200.0 | 2.24× faster |
| shape | 3 elements | 173.8 | 77.5 | 2.24× faster |
| sqrt | 3 elements | 238.1 | 106.2 | 2.24× faster |
| concatenate | 3 elements | 433.8 | 193.3 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 530.0 | 2.25× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 150,380.0 | 66,952.0 | 2.25× faster |
| integer negative | 1,024 elements, int64 | 425.1 | 189.2 | 2.25× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 230,862.5 | 102,750.0 | 2.25× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 676.5 | 301.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.1 | 400.0 | 2.25× faster |
| fromiter | 3 elements | 418.2 | 185.7 | 2.25× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,077.0 | 7,139.5 | 2.25× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 303,378.2 | 134,706.0 | 2.25× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 76,800.0 | 34,100.0 | 2.25× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 544.0 | 241.5 | 2.25× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 75,133.3 | 33,333.4 | 2.25× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 24,400.0 | 10,825.0 | 2.25× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 475.3 | 210.8 | 2.26× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 495.0 | 219.5 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 403.5 | 178.9 | 2.26× faster |
| arange: descending float | 576 elements | 580.2 | 257.2 | 2.26× faster |
| abs | 1,024 elements | 427.8 | 189.6 | 2.26× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 496.4 | 219.9 | 2.26× faster |
| Output reuse: positive | 512 × 3, float64 | 749.5 | 332.0 | 2.26× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 387,302.5 | 171,525.5 | 2.26× faster |
| operator.xor | 1,024 elements | 496.4 | 219.9 | 2.26× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,025.0 | 2,225.0 | 2.26× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 545.5 | 241.5 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.4 | 1,125.8 | 2.26× faster |
| result type | 3 elements | 148.3 | 65.6 | 2.26× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,575.0 | 10,875.0 | 2.26× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 238,887.0 | 105,683.5 | 2.26× faster |
| result type | 1,024 elements | 148.2 | 65.6 | 2.26× faster |
| arange: fractional step | 576 elements | 580.0 | 256.5 | 2.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 712.1 | 314.8 | 2.26× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,149,960.0 | 3,161,160.0 | 2.26× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,277.5 | 1,891.0 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.5 | 1,123.4 | 2.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,499.9 | 2.27× faster |
| Arguments: transpose axes | 8 × 3, float64 | 346.5 | 152.5 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 1,100.1 | 2.27× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,916.7 | 10,083.4 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.1 | 1,100.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,499.9 | 1,099.9 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 708.6 | 311.7 | 2.27× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,967.0 | 865.2 | 2.27× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,659.2 | 729.8 | 2.27× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 77,200.0 | 33,933.4 | 2.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,229.2 | 1,858.3 | 2.28× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| negative | 1,024 elements | 430.5 | 189.0 | 2.28× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,933.3 | 10,066.7 | 2.28× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,967.5 | 863.2 | 2.28× faster |
| absolute | 1,024 elements | 432.7 | 189.8 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 84,433.3 | 37,033.3 | 2.28× faster |
| Output reuse: copysign | 512 × 3, float64 | 941.7 | 413.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 517.8 | 227.0 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 84,166.6 | 36,900.0 | 2.28× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,350.0 | 10,675.0 | 2.28× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 150,044.0 | 65,776.0 | 2.28× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 231,486.2 | 101,459.2 | 2.28× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 84,133.4 | 36,866.6 | 2.28× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 24,337.5 | 10,662.5 | 2.28× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 452.0 | 198.0 | 2.28× faster |
| integer operator.subtract | 1,024 elements, int64 | 504.1 | 220.7 | 2.28× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,083.2 | 911.8 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 581.2 | 254.3 | 2.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: index tuple | 512 × 3, float64 | 960.0 | 420.0 | 2.29× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,335.5 | 1,896.0 | 2.29× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 502.8 | 219.8 | 2.29× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 1,630.0 | 2.29× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,254.5 | 5,790.9 | 2.29× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,172.7 | 5,754.6 | 2.29× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,484.0 | 1,084.8 | 2.29× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,489.3 | 1,087.0 | 2.29× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,345.0 | 2,333.5 | 2.29× faster |
| integer operator.add | 1,024 elements, int64 | 502.2 | 218.9 | 2.29× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,521.5 | 663.1 | 2.29× faster |
| Array method: readonly_view | 1,024 elements | 192.3 | 83.7 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 578.1 | 251.6 | 2.30× faster |
| divide | 3 elements | 259.1 | 112.7 | 2.30× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,150.1 | 500.1 | 2.30× faster |
| Array method: readonly_view | 3 elements | 193.7 | 84.3 | 2.30× faster |
| invert | 1,024 elements | 433.0 | 188.3 | 2.30× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,278.5 | 101,419.3 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 518.7 | 225.5 | 2.30× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,200.0 | 10,083.4 | 2.30× faster |
| Output reuse: isnan | 8 × 3, float64 | 213.5 | 92.7 | 2.30× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,354.6 | 5,800.0 | 2.30× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,527.7 | 663.1 | 2.30× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 271,618.0 | 117,842.0 | 2.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 752.7 | 326.6 | 2.31× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,250.0 | 10,083.4 | 2.31× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 6,228.0 | 2,700.0 | 2.31× faster |
| Output reuse: isinf | 8 × 3, float64 | 215.8 | 93.5 | 2.31× faster |
| logical not | 3 elements | 242.1 | 104.9 | 2.31× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,160.5 | 936.2 | 2.31× faster |
| Arguments: index tuple | 8 × 3, float64 | 948.5 | 411.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,299.9 | 2.31× faster |
| true divide | 3 elements | 259.1 | 112.2 | 2.31× faster |
| Output reuse: rint | 8 × 3, float64 | 203.8 | 88.2 | 2.31× faster |
| ceil | 3 elements | 243.0 | 105.2 | 2.31× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 270,688.0 | 117,134.0 | 2.31× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 97,978.0 | 42,382.0 | 2.31× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 6,174.0 | 2,670.0 | 2.31× faster |
| Output reuse: logical xor: rank 2, same shape, left | 2,048 × 3, bool | 472.0 | 204.0 | 2.31× faster |
| Output reuse: logical xor: rank 2, same shape, right | 2,048 × 3, bool | 472.0 | 204.0 | 2.31× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,583.7 | 1,116.0 | 2.32× faster |
| Output reuse: sign | 8 × 3, float64 | 220.0 | 95.0 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 693.0 | 299.2 | 2.32× faster |
| floor | 3 elements | 245.7 | 106.1 | 2.32× faster |
| nonzero | 3 elements | 402.7 | 173.7 | 2.32× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,525.5 | 2,382.0 | 2.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 240,356.7 | 103,608.0 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,037.9 | 1,309.4 | 2.32× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,685.0 | 1,588.3 | 2.32× faster |
| bitwise not | 1,024 elements | 437.7 | 188.6 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,041.8 | 1,310.5 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,056.3 | 1,316.4 | 2.32× faster |
| Arguments: fromiter count | 8 Python integers | 506.8 | 218.3 | 2.32× faster |
| Output reuse: assign bool to bool | 576 elements | 333.2 | 143.5 | 2.32× faster |
| bitwise invert | 1,024 elements | 437.9 | 188.5 | 2.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,044.9 | 1,309.4 | 2.33× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,150.0 | 5,650.0 | 2.33× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,708,316.7 | 11,902,616.6 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,049.2 | 1,309.8 | 2.33× faster |
| Output reuse: isfinite | 8 × 3, float64 | 214.3 | 92.0 | 2.33× faster |
| integer positive | 3 elements, int64 | 240.2 | 103.1 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 766.4 | 328.9 | 2.33× faster |
| integer minimum | 3 elements, int64 | 263.0 | 112.8 | 2.33× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,175.0 | 5,650.0 | 2.33× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.1 | 2.33× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 74,800.0 | 32,066.7 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 580.5 | 248.8 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.1 | 300.1 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,046.1 | 1,305.5 | 2.33× faster |
| concatenate | 1,024 elements | 900.3 | 385.7 | 2.33× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,822.0 | 2,923.0 | 2.33× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,804.0 | 2,915.0 | 2.33× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 477.7 | 204.5 | 2.34× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 460.3 | 197.0 | 2.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,379.3 | 1,444.5 | 2.34× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 413,466.3 | 176,680.2 | 2.34× faster |
| transpose | 1 × 3 | 288.5 | 123.3 | 2.34× faster |
| Output reuse: assign int to bool | 576 elements | 333.0 | 142.2 | 2.34× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 271,168.0 | 115,798.0 | 2.34× faster |
| positive | 3 elements | 243.6 | 104.0 | 2.34× faster |
| add | 3 elements | 265.4 | 113.2 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 718.0 | 306.2 | 2.34× faster |
| subtract | 3 elements | 264.4 | 112.8 | 2.34× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 290.0 | 2.34× faster |
| Output reuse: assign float to bool | 576 elements | 334.2 | 142.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 536.3 | 228.5 | 2.35× faster |
| integer maximum | 3 elements, int64 | 264.6 | 112.7 | 2.35× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,494.8 | 4,043.7 | 2.35× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,499.5 | 2,341.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,090.2 | 464.0 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 727.3 | 309.4 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,419.9 | 1,453.9 | 2.35× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,427.3 | 5,281.8 | 2.35× faster |
| Output reuse: floor | 8 × 3, float64 | 210.0 | 89.3 | 2.35× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 582.5 | 247.5 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 752.3 | 319.5 | 2.35× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,418.2 | 5,272.7 | 2.36× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 739.1 | 313.7 | 2.36× faster |
| Output reuse: positive | 8 × 3, float64 | 214.5 | 91.0 | 2.36× faster |
| sign | 3 elements | 247.0 | 104.8 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 723.8 | 307.0 | 2.36× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 97,744.0 | 41,454.0 | 2.36× faster |
| empty like | 1,024 elements | 253.0 | 107.2 | 2.36× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 23,833.3 | 10,100.0 | 2.36× faster |
| multiply | 3 elements | 266.3 | 112.8 | 2.36× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 272,322.0 | 115,274.0 | 2.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 221.5 | 93.7 | 2.36× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 242,592.0 | 102,664.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.1 | 2.36× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 24,033.3 | 10,166.7 | 2.36× faster |
| Arguments: full array fill | 8 × 3, float64 | 494.2 | 209.0 | 2.36× faster |
| Output reuse: logical xor: rank 2, same shape, separate | 2,048 × 3, bool | 478.0 | 202.0 | 2.37× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,772.5 | 1,591.5 | 2.37× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 77,133.4 | 32,533.3 | 2.37× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 76,666.6 | 32,333.3 | 2.37× faster |
| reshape | 1,024 elements | 467.2 | 197.0 | 2.37× faster |
| Output reuse: ceil | 8 × 3, float64 | 210.0 | 88.5 | 2.37× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,590.9 | 5,727.3 | 2.37× faster |
| vecdot | 1,024 elements | 921.8 | 388.3 | 2.37× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.7 | 88.3 | 2.38× faster |
| integer operator.negative | 1,024 elements, int64 | 434.5 | 182.7 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,842.2 | 1,614.8 | 2.38× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,256.0 | 5,570.2 | 2.38× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,266.3 | 5,572.5 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,421.1 | 1,435.2 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.9 | 1,299.9 | 2.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,299.9 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,841.8 | 1,609.8 | 2.39× faster |
| maximum | 3 elements | 268.9 | 112.5 | 2.39× faster |
| Output reuse: invert | 8 × 3, int64 | 209.8 | 87.7 | 2.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,600.0 | 669.2 | 2.39× faster |
| where(condition): 2d | 512 × 2 | 4,280.0 | 1,790.0 | 2.39× faster |
| transpose | 16 × 64 | 294.5 | 123.0 | 2.39× faster |
| Contour: isfinite all | 2,048 elements | 968.0 | 404.1 | 2.40× faster |
| Output reuse: negative | 8 × 3, float64 | 212.0 | 88.5 | 2.40× faster |
| bitwise and | 3 elements | 264.9 | 110.6 | 2.40× faster |
| Output reuse: round | 512 × 3, float64 | 836.5 | 349.0 | 2.40× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,152.3 | 42,614.2 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.4 | 239.1 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 730.9 | 304.7 | 2.40× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,412.0 | 1,005.5 | 2.40× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,168.8 | 904.0 | 2.40× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,199.9 | 500.1 | 2.40× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.1 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.1 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 716.4 | 298.4 | 2.40× faster |
| minimum | 3 elements | 269.3 | 112.2 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 739.1 | 307.8 | 2.40× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,592.5 | 1,079.5 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,480.5 | 1,449.2 | 2.40× faster |
| logical or | 3 elements | 271.8 | 113.2 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,604.6 | 667.7 | 2.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,720.0 | 715.4 | 2.40× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,469.5 | 42,966.0 | 2.41× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,836.3 | 1,591.5 | 2.41× faster |
| left shift | 3 elements | 263.2 | 109.2 | 2.41× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 965.0 | 400.0 | 2.41× faster |
| integer negative | 3 elements, int64 | 240.7 | 99.7 | 2.41× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,017.5 | 2,906.5 | 2.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,727.7 | 715.4 | 2.42× faster |
| integer subtract | 3 elements, int64 | 263.3 | 108.9 | 2.42× faster |
| operator.floordiv | 3 elements | 282.2 | 116.7 | 2.42× faster |
| Contour: add row in-place | 31 × 3, float64 | 579.5 | 239.5 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 760.2 | 314.1 | 2.42× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 587.5 | 242.5 | 2.42× faster |
| Array protocol: pickle | 3 int64 elements | 3,023.2 | 1,247.8 | 2.42× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 288,460.0 | 119,040.0 | 2.42× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,058.5 | 2,910.5 | 2.43× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 275,359.5 | 113,525.8 | 2.43× faster |
| Output reuse: maximum | 512 × 3, float64 | 873.2 | 360.0 | 2.43× faster |
| integer add | 3 elements, int64 | 263.5 | 108.6 | 2.43× faster |
| integer operator.remainder | 3 elements, int64 | 279.8 | 115.3 | 2.43× faster |
| Output reuse: abs | 8 × 3, float64 | 213.0 | 87.7 | 2.43× faster |
| in-place floor divide | 1,024 elements | 1,700.1 | 699.9 | 2.43× faster |
| in-place mod | 1,024 elements | 1,700.1 | 699.9 | 2.43× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 590.5 | 243.0 | 2.43× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,909.2 | 785.5 | 2.43× faster |
| positive | 1,024 elements | 648.4 | 266.7 | 2.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,429.5 | 135,860.0 | 2.43× faster |
| bitwise xor | 3 elements | 264.4 | 108.7 | 2.43× faster |
| integer multiply | 3 elements, int64 | 264.1 | 108.6 | 2.43× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,910.0 | 785.0 | 2.43× faster |
| integer abs | 3 elements, int64 | 241.8 | 99.4 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.8 | 232.0 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 548.7 | 225.3 | 2.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 563.7 | 231.2 | 2.44× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 89,986.0 | 36,912.0 | 2.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 586.7 | 240.6 | 2.44× faster |
| logical xor | 3 elements | 267.3 | 109.6 | 2.44× faster |
| bitwise or | 3 elements | 264.9 | 108.6 | 2.44× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 593.0 | 243.0 | 2.44× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,925.0 | 788.2 | 2.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,630.8 | 667.7 | 2.44× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,627.7 | 666.2 | 2.44× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 109,178.0 | 44,646.0 | 2.45× faster |
| right shift | 3 elements | 262.8 | 107.4 | 2.45× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 187.5 | 76.6 | 2.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 763.7 | 311.7 | 2.45× faster |
| Output reuse: minimum | 512 × 3, float64 | 887.3 | 361.7 | 2.45× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,563.5 | 1,045.0 | 2.45× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,890.9 | 5,254.5 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.0 | 234.4 | 2.45× faster |
| integer absolute | 3 elements, int64 | 244.1 | 99.5 | 2.45× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 419,403.7 | 170,792.0 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.8 | 234.4 | 2.46× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,954.5 | 5,272.7 | 2.46× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 814.5 | 331.5 | 2.46× faster |
| negative | 3 elements | 246.2 | 100.2 | 2.46× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,571.3 | 1,046.0 | 2.46× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 285,560.0 | 116,108.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 713.3 | 289.8 | 2.46× faster |
| Arguments: eye dtype | 512 × 3, int64 | 960.0 | 390.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 727.0 | 295.3 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,299.9 | 2.46× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,927.3 | 5,654.5 | 2.46× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,359.5 | 14,354.0 | 2.46× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 813.0 | 330.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 574.2 | 232.8 | 2.47× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,435.0 | 14,358.5 | 2.47× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,465.0 | 3,430.0 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.6 | 232.8 | 2.47× faster |
| divmod | 3 elements | 601.0 | 243.5 | 2.47× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,936.4 | 5,645.5 | 2.47× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 189.1 | 76.6 | 2.47× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 193.0 | 78.1 | 2.47× faster |
| abs | 3 elements | 247.2 | 100.0 | 2.47× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,313.3 | 2,148.7 | 2.47× faster |
| absolute | 3 elements | 247.5 | 100.1 | 2.47× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 89,806.0 | 36,268.0 | 2.48× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 103,704.0 | 41,880.0 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 735.2 | 296.9 | 2.48× faster |
| bitwise not | 3 elements | 246.4 | 99.5 | 2.48× faster |
| bitwise invert | 3 elements | 246.2 | 99.4 | 2.48× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 795.0 | 321.0 | 2.48× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,917.0 | 773.8 | 2.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 22,710.0 | 9,165.5 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 743.8 | 300.0 | 2.48× faster |
| invert | 3 elements | 246.7 | 99.5 | 2.48× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 288,340.0 | 116,162.0 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.0 | 232.4 | 2.48× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,328.5 | 535.0 | 2.48× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,159.7 | 41,116.0 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 226.6 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 247.4 | 99.5 | 2.49× faster |
| Contour: add row in-place | 32 × 3, float64 | 584.5 | 235.0 | 2.49× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,876,560.0 | 3,166,340.0 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.5 | 229.7 | 2.49× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 761.3 | 305.9 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 568.0 | 228.1 | 2.49× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,248.0 | 41,065.2 | 2.49× faster |
| operator.divmod | 3 elements | 595.3 | 239.0 | 2.49× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 225.8 | 2.49× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,010.0 | 41,336.8 | 2.49× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,351.2 | 41,036.8 | 2.49× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,337.0 | 536.0 | 2.49× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 794.5 | 318.5 | 2.49× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 338,108.8 | 135,392.5 | 2.50× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 11,987.5 | 4,800.0 | 2.50× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 12,050.0 | 4,825.0 | 2.50× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,616.7 | 3,450.0 | 2.50× faster |
| Output reuse: add | 512 × 3, float64 | 591.7 | 236.7 | 2.50× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,705.8 | 19,886.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 900.1 | 2.50× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 6,444.0 | 2,578.0 | 2.50× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 698.3 | 279.3 | 2.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.1 | 200.0 | 2.50× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 11,975.0 | 4,787.5 | 2.50× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 340,245.5 | 135,965.8 | 2.50× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 12,050.0 | 4,812.5 | 2.50× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,324.5 | 528.8 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,833.6 | 1,530.1 | 2.51× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,014.8 | 1,601.5 | 2.51× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,850.0 | 3,530.0 | 2.51× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,982.5 | 112,836.2 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,396.9 | 1,354.3 | 2.51× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 796.5 | 317.5 | 2.51× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 12,012.5 | 4,787.5 | 2.51× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 196.1 | 78.1 | 2.51× faster |
| 2D vector absolute value | pre-existing rows | 247.3 | 98.5 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.0 | 228.1 | 2.51× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 12,062.5 | 4,800.0 | 2.51× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 370.0 | 2.51× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 12,037.5 | 4,787.5 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 694.5 | 276.2 | 2.51× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 12,075.0 | 4,800.0 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 757.8 | 301.2 | 2.52× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,247.2 | 44,209.0 | 2.52× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,106.0 | 40,972.5 | 2.52× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 298.3 | 118.5 | 2.52× faster |
| frombuffer.offset | 1,024 elements | 348.0 | 138.3 | 2.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 593.5 | 235.8 | 2.52× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,917.2 | 44,034.7 | 2.52× faster |
| logical and | 3 elements | 284.3 | 112.9 | 2.52× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 340,165.5 | 135,000.0 | 2.52× faster |
| Arguments: argsort axis | 8 × 3, float64 | 901.7 | 357.8 | 2.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,103.3 | 2,022.7 | 2.52× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,370.5 | 4,110.5 | 2.52× faster |
| frombuffer.offset | 3 elements | 347.8 | 137.8 | 2.52× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 271,660.0 | 107,600.0 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 730.1 | 289.1 | 2.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 596.7 | 236.3 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 720.3 | 285.2 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 461.3 | 182.5 | 2.53× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 802.0 | 317.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 717.6 | 283.6 | 2.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 223.8 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 733.6 | 289.8 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,364.1 | 1,328.9 | 2.53× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,797.5 | 1,894.5 | 2.53× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 180,782.0 | 71,388.0 | 2.53× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,794.0 | 1,892.0 | 2.53× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,946.8 | 766.2 | 2.54× faster |
| Output reuse: fabs | 8 × 3, float64 | 238.3 | 93.7 | 2.54× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,245.5 | 4,818.2 | 2.54× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 106,680.0 | 41,959.0 | 2.54× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,651.5 | 649.5 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 576.2 | 226.6 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.1 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,245.5 | 4,809.1 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 756.6 | 296.9 | 2.55× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,036.3 | 798.8 | 2.55× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 336,300.0 | 131,766.7 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 572.3 | 224.2 | 2.55× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,659.5 | 650.0 | 2.55× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,191.0 | 142,581.3 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,299.9 | 900.1 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,299.9 | 900.1 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,299.9 | 899.9 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 583.2 | 228.1 | 2.56× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,054.3 | 412.0 | 2.56× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 528.0 | 206.0 | 2.56× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,770.0 | 33,055.0 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 573.4 | 223.4 | 2.57× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,749.3 | 106,930.3 | 2.57× faster |
| Contour: add row in-place | 47 × 2, float64 | 614.5 | 239.0 | 2.57× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 196.9 | 76.6 | 2.57× faster |
| arange | 1,024 elements | 503.4 | 195.7 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 565.6 | 219.9 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 570.7 | 221.9 | 2.57× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 458.0 | 178.0 | 2.57× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,460.0 | 2,120.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 569.5 | 221.1 | 2.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 748.0 | 290.2 | 2.58× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,948.2 | 755.8 | 2.58× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,954.5 | 758.0 | 2.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,900.1 | 2.58× faster |
| Array method: prod | 3 elements | 484.0 | 187.5 | 2.58× faster |
| Contour: add row in-place | 48 × 2, float64 | 617.0 | 239.0 | 2.58× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 95,368.0 | 36,904.0 | 2.58× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.2 | 752.5 | 2.59× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,273.5 | 67,755.0 | 2.59× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,931.5 | 67,618.8 | 2.59× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 8,666.7 | 3,350.0 | 2.59× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,562.0 | 1,761.2 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,099.9 | 2.59× faster |
| Contour: add row in-place | 36 × 2, float64 | 587.0 | 226.5 | 2.59× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,351.8 | 191,136.0 | 2.59× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 198.4 | 76.6 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 592.2 | 228.1 | 2.60× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,584.5 | 2,534.0 | 2.60× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,016.0 | 1,159.2 | 2.60× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,592.0 | 2,533.5 | 2.60× faster |
| atleast 1d | 1,024 elements | 232.2 | 89.2 | 2.60× faster |
| atleast 1d | 3 elements | 231.7 | 89.0 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 755.1 | 289.8 | 2.61× faster |
| Output reuse: hypot | 8 × 3, float64 | 432.5 | 166.0 | 2.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,460.0 | 1,710.0 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,517.6 | 1,347.7 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 577.3 | 221.1 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,454.7 | 1,322.7 | 2.61× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,224.5 | 2,382.5 | 2.61× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 281,280.0 | 107,600.0 | 2.61× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,672.7 | 4,845.5 | 2.62× faster |
| integer divmod | 3 elements, int64 | 579.2 | 221.5 | 2.62× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,554.5 | 4,800.0 | 2.62× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,256.5 | 8,508.0 | 2.62× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,327.5 | 8,534.5 | 2.62× faster |
| Contour: add row in-place | 40 × 2, float64 | 593.0 | 226.5 | 2.62× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 118,656.0 | 45,302.0 | 2.62× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,267.3 | 41,706.8 | 2.62× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,940.2 | 740.5 | 2.62× faster |
| diagonal | 1 × 3 | 462.0 | 176.2 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 743.7 | 283.6 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 737.9 | 281.3 | 2.62× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 669,433.3 | 255,033.3 | 2.62× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 546.0 | 208.0 | 2.63× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 753.1 | 286.7 | 2.63× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,624.2 | 1,759.0 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 217.2 | 2.63× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,445.3 | 16,902.0 | 2.63× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,773.7 | 1,054.4 | 2.63× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 343,133.4 | 130,433.4 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 579.7 | 220.3 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,079.7 | 789.8 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,068.0 | 785.2 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 581.6 | 220.7 | 2.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,033.3 | 771.5 | 2.64× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,764.9 | 1,049.1 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,899.9 | 1,100.1 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,899.9 | 1,100.1 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.1 | 1,100.1 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 1,099.9 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 572.7 | 217.2 | 2.64× faster |
| array equal | 1,024 elements | 1,353.5 | 513.0 | 2.64× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 2,375.0 | 900.0 | 2.64× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.3 | 12,666.6 | 2.64× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.3 | 147.8 | 2.64× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,606.2 | 4,012.1 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,041.4 | 1,150.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,043.0 | 1,150.4 | 2.65× faster |
| integer less equal | 3 elements, int64 | 265.0 | 100.2 | 2.65× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 874,320.5 | 330,400.7 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 730.1 | 275.8 | 2.65× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 5,007,960.0 | 1,891,440.0 | 2.65× faster |
| integer equal | 3 elements, int64 | 264.9 | 99.9 | 2.65× faster |
| ones like | 1,024 elements | 996.7 | 376.0 | 2.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,663.5 | 627.5 | 2.65× faster |
| bool | scalar 3 | 197.5 | 74.5 | 2.65× faster |
| bool | scalar 1,024 | 197.5 | 74.5 | 2.65× faster |
| around.decimals | 3 elements | 1,561.2 | 588.3 | 2.65× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,406.0 | 529.5 | 2.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,349.7 | 2,013.2 | 2.66× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 239,380.0 | 90,040.0 | 2.66× faster |
| round.decimals | 3 elements | 1,572.8 | 591.2 | 2.66× faster |
| reshape | 3 elements | 482.2 | 181.2 | 2.66× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,200.0 | 3,080.0 | 2.66× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,419.3 | 533.0 | 2.66× faster |
| fliplr | 1,024 elements | 279.0 | 104.7 | 2.66× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 31,800.0 | 11,933.3 | 2.66× faster |
| in-place left shift | 1,024 elements | 800.0 | 300.1 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 799.9 | 299.9 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 299.9 | 2.67× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 240,180.0 | 90,020.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 477.3 | 178.9 | 2.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,083.0 | 7,150.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 777.0 | 291.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 750.0 | 280.9 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.0 | 215.2 | 2.67× faster |
| Arguments: interp boundaries | 8 elements | 1,026.0 | 384.0 | 2.67× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,563,980.0 | 585,340.0 | 2.67× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 6,754.0 | 2,526.0 | 2.67× faster |
| fliplr | 3 elements | 279.5 | 104.5 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 478.5 | 178.9 | 2.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,115.5 | 7,145.0 | 2.68× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 314,006.0 | 117,302.0 | 2.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,982.8 | 125,502.5 | 2.68× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 93,166.6 | 34,800.0 | 2.68× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,233.3 | 6,433.3 | 2.68× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 312,992.0 | 116,832.0 | 2.68× faster |
| integer less | 3 elements, int64 | 264.5 | 98.7 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.4 | 236.7 | 2.68× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 204,920.0 | 76,466.0 | 2.68× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 117,801,100.0 | 43,938,716.7 | 2.68× faster |
| diagonal | 32 × 32 | 472.8 | 176.0 | 2.69× faster |
| integer greater equal | 3 elements, int64 | 266.4 | 99.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.4 | 1,124.6 | 2.69× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,466.7 | 12,433.3 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.3 | 233.6 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,021.5 | 1,121.1 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 752.0 | 278.9 | 2.70× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,416.7 | 10,164.8 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,054.3 | 760.9 | 2.70× faster |
| Array method: sum | 1,024 elements | 610.7 | 225.9 | 2.70× faster |
| integer greater | 3 elements, int64 | 267.0 | 98.7 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 750.0 | 277.3 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 741.8 | 274.2 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 233.6 | 2.71× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 337,970.5 | 124,820.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,071.1 | 764.8 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,036.3 | 1,120.3 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,953.9 | 720.3 | 2.71× faster |
| atleast 2d | 1,024 elements | 403.5 | 148.7 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,148.8 | 1,160.2 | 2.71× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,073.2 | 763.8 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 494.5 | 182.0 | 2.72× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 92,100.0 | 33,900.0 | 2.72× faster |
| arange: float dtype | 576 elements | 508.8 | 187.3 | 2.72× faster |
| atleast 2d | 3 elements | 404.5 | 148.8 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.5 | 233.6 | 2.72× faster |
| integer not equal | 3 elements, int64 | 266.4 | 97.9 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,959.0 | 719.5 | 2.72× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,037.5 | 1,482.5 | 2.72× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,037.5 | 1,482.0 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,961.7 | 719.5 | 2.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 630.9 | 231.2 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,964.5 | 719.5 | 2.73× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 783.2 | 286.7 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,972.3 | 721.9 | 2.73× faster |
| less equal | 3 elements | 274.9 | 100.6 | 2.73× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 343,599.0 | 125,668.2 | 2.73× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 92,766.6 | 33,900.0 | 2.74× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 680.3 | 248.5 | 2.74× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 346,082.2 | 126,398.5 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.4 | 209.4 | 2.74× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 92,033.3 | 33,600.0 | 2.74× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,869.0 | 3,967.0 | 2.74× faster |
| 3D vector component-wise division | pre-existing rows | 277.7 | 101.3 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,196.9 | 1,163.3 | 2.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 933.0 | 339.5 | 2.75× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 92,133.3 | 33,500.0 | 2.75× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 550.1 | 200.0 | 2.75× faster |
| 3D vector addition | pre-existing rows | 284.9 | 103.5 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.6 | 209.4 | 2.75× faster |
| squeeze | 1 × 3 | 274.8 | 99.8 | 2.75× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,084.0 | 1,844.5 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.7 | 207.0 | 2.76× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 223.4 | 2.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,160.0 | 2,595.0 | 2.76× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,810.0 | 1,380.0 | 2.76× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,593,220.0 | 576,720.0 | 2.76× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 91,766.7 | 33,200.0 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.4 | 210.5 | 2.77× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,056.2 | 743.3 | 2.77× faster |
| equal | 3 elements | 275.8 | 99.7 | 2.77× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,166.7 | 6,200.0 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,589.8 | 935.2 | 2.77× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.4 | 207.0 | 2.77× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,060.0 | 1,825.0 | 2.77× faster |
| not equal | 3 elements | 276.1 | 99.5 | 2.77× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.6 | 207.8 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.6 | 207.8 | 2.77× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.5 | 102.1 | 2.78× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,173,960.0 | 422,840.0 | 2.78× faster |
| Contour: assign row | 40 × 2, float64 | 193.0 | 69.5 | 2.78× faster |
| arange | 3 elements | 306.0 | 110.2 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 225.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,499.9 | 899.9 | 2.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 221.9 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,002.0 | 720.3 | 2.78× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,726.3 | 980.7 | 2.78× faster |
| 3D vector subtraction | pre-existing rows | 283.4 | 101.9 | 2.78× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 91,933.3 | 33,066.6 | 2.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,231.0 | 6,552.0 | 2.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 460.0 | 2.78× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,724.6 | 978.9 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 206.6 | 2.78× faster |
| 2D vector component-wise division | pre-existing rows | 280.9 | 100.8 | 2.79× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.7 | 246.9 | 2.79× faster |
| 3D vector unary plus | pre-existing rows | 260.1 | 93.1 | 2.79× faster |
| less | 3 elements | 275.5 | 98.5 | 2.80× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,159.0 | 17,204.5 | 2.80× faster |
| copy | 1,024 elements | 540.5 | 193.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 207.0 | 2.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 13,245.5 | 4,727.3 | 2.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 13,327.3 | 4,754.5 | 2.80× faster |
| greater | 3 elements | 277.3 | 98.9 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.6 | 207.4 | 2.80× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 12,500.0 | 4,457.1 | 2.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,875.5 | 4,590.0 | 2.81× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 92,300.0 | 32,900.1 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 629.3 | 224.2 | 2.81× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 13,345.5 | 4,754.5 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 259.4 | 92.3 | 2.81× faster |
| trace | 1 × 3 | 758.2 | 269.8 | 2.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,628.1 | 934.4 | 2.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.0 | 100.6 | 2.81× faster |
| Arguments: eye dtype | 8 × 3, int64 | 750.7 | 266.7 | 2.81× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,745.3 | 4,527.5 | 2.82× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 12,671.4 | 4,500.0 | 2.82× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 12,514.3 | 4,442.8 | 2.82× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,733.3 | 970.2 | 2.82× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,616.7 | 3,058.3 | 2.82× faster |
| greater equal | 3 elements | 278.0 | 98.7 | 2.82× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 868.0 | 308.0 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 581.2 | 206.2 | 2.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 651.8 | 231.2 | 2.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 810.9 | 287.5 | 2.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,433.3 | 1,571.4 | 2.82× faster |
| integer operator.positive | 3 elements, int64 | 261.5 | 92.7 | 2.82× faster |
| trace | 32 × 32 | 764.8 | 271.0 | 2.82× faster |
| Array method: astype | 1,024 elements | 645.8 | 228.8 | 2.82× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 653.5 | 231.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 31,633.3 | 11,200.0 | 2.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,458.2 | 1,577.7 | 2.83× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 922.2 | 326.2 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 815.2 | 288.3 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 618.8 | 218.7 | 2.83× faster |
| 2D vector subtraction | pre-existing rows | 284.9 | 100.7 | 2.83× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 656.5 | 232.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 591.4 | 209.0 | 2.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,447.6 | 1,571.4 | 2.83× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 8,658.3 | 3,058.3 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 261.8 | 92.4 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 360.0 | 2.83× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 12,628.6 | 4,457.1 | 2.83× faster |
| 2D vector addition | pre-existing rows | 283.8 | 100.1 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 899.9 | 2.83× faster |
| 3D vector negation | pre-existing rows | 262.7 | 92.6 | 2.84× faster |
| Arguments: searchsorted right | 8 elements | 644.0 | 227.0 | 2.84× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 657.5 | 231.8 | 2.84× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,033.3 | 3,183.3 | 2.84× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,000.0 | 1,056.9 | 2.84× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 870.0 | 306.5 | 2.84× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 853.0 | 300.5 | 2.84× faster |
| integer operator.negative | 3 elements, int64 | 260.3 | 91.7 | 2.84× faster |
| Arguments: diag offset | 512 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 31,433.3 | 11,066.7 | 2.84× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 31,533.3 | 11,100.0 | 2.84× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 43,904.0 | 15,454.2 | 2.84× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,966.5 | 1,395.5 | 2.84× faster |
| Arguments: repeat counts | 8 × 3, float64 | 574.5 | 202.0 | 2.84× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 765,100.0 | 268,600.0 | 2.85× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,485.5 | 1,574.3 | 2.85× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,438.1 | 1,557.1 | 2.85× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 409.0 | 143.5 | 2.85× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,452.4 | 1,561.9 | 2.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,549.9 | 3,700.1 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 575.0 | 201.6 | 2.85× faster |
| Contour: column slice add | 40 × 2, float64 | 610.5 | 214.0 | 2.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 469.7 | 164.5 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,201.6 | 771.1 | 2.86× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 845.5 | 296.0 | 2.86× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 12,528.6 | 4,385.7 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 31,533.3 | 11,033.3 | 2.86× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 12,500.0 | 4,371.4 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,376.8 | 481.2 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 661.7 | 231.2 | 2.86× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,008.5 | 352.3 | 2.86× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 213,100.0 | 74,420.0 | 2.86× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 31,500.0 | 11,000.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.1 | 1,099.9 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 823.4 | 287.5 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.1 | 239.8 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 579.7 | 202.3 | 2.86× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,001.5 | 1,047.7 | 2.86× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 12,571.4 | 4,385.7 | 2.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.5 | 239.8 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.1 | 1,499.9 | 2.87× faster |
| array equiv | 1,024 elements | 1,502.2 | 523.5 | 2.87× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,007.7 | 1,047.7 | 2.87× faster |
| sign | 1,024 elements | 956.8 | 333.3 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,950.1 | 2.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 695.7 | 242.2 | 2.87× faster |
| Array method: max | 1,024 elements | 516.2 | 179.7 | 2.87× faster |
| flip | 3 elements | 357.8 | 124.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,299.9 | 800.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.1 | 800.0 | 2.88× faster |
| random.rand | 3 elements | 412.0 | 143.3 | 2.88× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 31,733.3 | 11,033.3 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,033.6 | 707.0 | 2.88× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 684.4 | 237.9 | 2.88× faster |
| integer operator.invert | 3 elements, int64 | 263.9 | 91.7 | 2.88× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,700.0 | 4,414.3 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,459.0 | 854.7 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,363.5 | 473.0 | 2.88× faster |
| 2D vector negation | pre-existing rows | 263.7 | 91.5 | 2.88× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,998.5 | 1,040.0 | 2.88× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 31,633.4 | 10,966.7 | 2.88× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,717.5 | 942.1 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.6 | 201.6 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 575.0 | 199.2 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.1 | 2.89× faster |
| Array method: min | 1,024 elements | 519.8 | 179.9 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 899.9 | 2.89× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,394,120.0 | 828,260.0 | 2.89× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,809.1 | 1,663.6 | 2.89× faster |
| diag | 32 elements | 1,030.5 | 356.0 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 268.5 | 92.8 | 2.89× faster |
| flip | 1,024 elements | 359.0 | 124.0 | 2.90× faster |
| operator.left shift | 3 elements | 280.4 | 96.8 | 2.90× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,482.8 | 41,935.7 | 2.90× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,336.9 | 806.2 | 2.90× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 131,776.0 | 45,454.0 | 2.90× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,320.0 | 800.0 | 2.90× faster |
| operator.right shift | 3 elements | 281.0 | 96.9 | 2.90× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,205,600.0 | 415,480.0 | 2.90× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,321.5 | 800.0 | 2.90× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,735.1 | 942.1 | 2.90× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 241,780.0 | 83,220.0 | 2.91× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,324.6 | 800.0 | 2.91× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,266.7 | 19,700.0 | 2.91× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,328.5 | 457.0 | 2.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.9 | 235.9 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 577.0 | 198.4 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.1 | 2.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 279.3 | 2.91× faster |
| integer operator.multiply | 3 elements, int64 | 282.4 | 97.1 | 2.91× faster |
| integer operator.subtract | 3 elements, int64 | 282.5 | 97.1 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,260.2 | 776.6 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,573.0 | 884.0 | 2.91× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,936.0 | 665.0 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.5 | 236.7 | 2.91× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,749.1 | 943.9 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 573.4 | 196.9 | 2.91× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 665.6 | 228.5 | 2.91× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,332.3 | 800.0 | 2.92× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,341.5 | 803.1 | 2.92× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 813.3 | 278.9 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 576.6 | 197.7 | 2.92× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,934.0 | 663.0 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,759.4 | 603.1 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 585.9 | 200.8 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,455.9 | 841.4 | 2.92× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 4,963.7 | 1,700.0 | 2.92× faster |
| operator.xor | 3 elements | 282.5 | 96.7 | 2.92× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,765.0 | 1,630.0 | 2.92× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 8,004.8 | 2,738.1 | 2.92× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 672.7 | 230.1 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.5 | 234.4 | 2.92× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 241,540.0 | 82,520.0 | 2.93× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,346.2 | 801.5 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 577.7 | 197.3 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.5 | 97.1 | 2.93× faster |
| integer operator.add | 3 elements, int64 | 282.4 | 96.4 | 2.93× faster |
| logical and: int64 / float scalar first | 576 elements | 1,116.3 | 381.0 | 2.93× faster |
| Output reuse: argmin | 8 × 3, float64 | 624.3 | 213.0 | 2.93× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.9 | 277.3 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 685.9 | 234.0 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 586.3 | 200.0 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 575.0 | 196.1 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,499.9 | 2.93× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 786.5 | 268.0 | 2.93× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 658.2 | 224.2 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,084.6 | 1,050.8 | 2.94× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,431,760.0 | 828,140.0 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,076.9 | 1,047.7 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,086.2 | 1,050.8 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,589.5 | 881.6 | 2.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 320.0 | 2.94× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,355.3 | 92,356.0 | 2.94× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,355.4 | 801.5 | 2.94× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,899.0 | 646.0 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,204.6 | 1,089.2 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,248.4 | 764.1 | 2.94× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 122,354.0 | 41,567.7 | 2.94× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 629.2 | 213.8 | 2.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 3,600.0 | 2.94× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 269,777.2 | 91,622.0 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,203.1 | 1,087.7 | 2.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,207.7 | 1,089.2 | 2.94× faster |
| integer operator.bitwise or | 3 elements, int64 | 286.5 | 97.2 | 2.95× faster |
| sort | 3 elements, non-monotonic | 613.0 | 208.0 | 2.95× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,985.7 | 2,709.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,599.9 | 1,899.9 | 2.95× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,080.0 | 1,044.6 | 2.95× faster |
| repeat | 1,024 elements | 1,684.2 | 571.0 | 2.95× faster |
| Arguments: diag offset | 8 × 3, float64 | 690.8 | 234.0 | 2.95× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 315,392.7 | 106,820.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.8 | 760.9 | 2.96× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 8,071.4 | 2,728.6 | 2.96× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,195.4 | 1,080.0 | 2.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.0 | 228.1 | 2.96× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,110.8 | 1,050.8 | 2.96× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,389.0 | 1,482.5 | 2.96× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,586.2 | 1,549.0 | 2.96× faster |
| squared distance | 1,024 elements | 1,377.6 | 465.2 | 2.96× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,076.2 | 1,713.8 | 2.96× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,134.5 | 383.0 | 2.96× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 866.5 | 292.5 | 2.96× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,266.7 | 2,790.5 | 2.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 694.5 | 234.4 | 2.96× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,090.5 | 2,728.6 | 2.97× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,116.9 | 1,050.8 | 2.97× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,050.0 | 3,050.0 | 2.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,595.3 | 874.6 | 2.97× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,143.5 | 1,396.2 | 2.97× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,912.5 | 644.0 | 2.97× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,432.0 | 1,828.0 | 2.97× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,058.0 | 1,028.0 | 2.97× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,350.0 | 790.0 | 2.97× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.7 | 213.0 | 2.98× faster |
| mod | 1,024 elements | 7,503.7 | 2,522.0 | 2.98× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,905.0 | 640.0 | 2.98× faster |
| remainder | 1,024 elements | 7,515.3 | 2,523.1 | 2.98× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,107.7 | 1,043.1 | 2.98× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,263.3 | 759.4 | 2.98× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,750.0 | 6,625.0 | 2.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.1 | 230.5 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,264.1 | 759.4 | 2.98× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,123.8 | 2,723.8 | 2.98× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,309.5 | 2,785.7 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,256.6 | 756.2 | 2.98× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 671.9 | 225.0 | 2.99× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,936.0 | 648.0 | 2.99× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 677.0 | 226.6 | 2.99× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,980.0 | 1,666.2 | 2.99× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 12,000.0 | 4,014.3 | 2.99× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 12,000.0 | 4,014.3 | 2.99× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 856.5 | 286.5 | 2.99× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,700.0 | 1,571.4 | 2.99× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,147.6 | 2,723.8 | 2.99× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,135.4 | 1,047.7 | 2.99× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,727.7 | 577.3 | 2.99× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 696.9 | 232.8 | 2.99× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 864.5 | 288.7 | 2.99× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 12,028.6 | 4,014.3 | 3.00× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 12,028.6 | 4,014.3 | 3.00× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,651.8 | 1,552.0 | 3.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,887.0 | 629.2 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.1 | 300.1 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 599.9 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.1 | 900.1 | 3.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 670.0 | 3.00× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,420.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place add | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place subtract | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place true divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 899.9 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 299.9 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,654.3 | 4,550.0 | 3.00× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,550.0 | 6,512.5 | 3.00× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,962.5 | 8,312.5 | 3.00× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,725.0 | 6,562.5 | 3.01× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,048.0 | 1,014.0 | 3.01× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,750.0 | 6,562.5 | 3.01× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,657.8 | 4,530.9 | 3.01× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,975.0 | 6,625.0 | 3.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,575.0 | 4,500.4 | 3.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 994.5 | 329.7 | 3.02× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,949.0 | 646.0 | 3.02× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,912.5 | 6,600.0 | 3.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,633.2 | 871.9 | 3.02× faster |
| intp | scalar 3 | 222.0 | 73.5 | 3.02× faster |
| intp | scalar 1,024 | 222.0 | 73.5 | 3.02× faster |
| floor divide | 1,024 elements | 7,500.0 | 2,482.8 | 3.02× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,539.8 | 840.6 | 3.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 864.1 | 285.9 | 3.02× faster |
| diff | 1,024 elements | 1,568.5 | 519.0 | 3.02× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 685.2 | 226.6 | 3.02× faster |
| unique: return counts | 512 elements | 7,320.0 | 2,420.0 | 3.02× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,550.0 | 6,462.5 | 3.03× faster |
| eye | 32 × 32 | 1,051.5 | 347.3 | 3.03× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,812.5 | 6,537.5 | 3.03× faster |
| int64 | scalar 3 | 221.2 | 73.0 | 3.03× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,386.3 | 4,743.0 | 3.03× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,046.5 | 1,663.8 | 3.03× faster |
| int64 | scalar 1,024 | 222.2 | 73.3 | 3.03× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 872.7 | 287.5 | 3.04× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 56,766.7 | 18,699.9 | 3.04× faster |
| dot | 1,024 elements | 833.9 | 274.7 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 403.0 | 132.8 | 3.04× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,976.0 | 650.0 | 3.04× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 710.2 | 233.6 | 3.04× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,530.0 | 1,818.5 | 3.04× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,933.3 | 18,700.0 | 3.04× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,814.3 | 1,581.0 | 3.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 31,166.6 | 10,233.3 | 3.05× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,461,760.0 | 808,160.0 | 3.05× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,866.6 | 18,666.7 | 3.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,933.3 | 1,619.0 | 3.05× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 31,100.0 | 10,200.0 | 3.05× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,727.5 | 2,533.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 900.1 | 3.06× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 57,033.3 | 18,666.7 | 3.06× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 31,166.7 | 10,200.0 | 3.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,866.6 | 18,600.0 | 3.06× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 91,133.3 | 29,800.0 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.5 | 207.8 | 3.06× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 643.0 | 210.2 | 3.06× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,847.5 | 11,712.0 | 3.06× faster |
| vecdot | 3 elements | 488.3 | 159.5 | 3.06× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,015.2 | 331.6 | 3.06× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,962.0 | 1,620.7 | 3.06× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,066.7 | 18,633.4 | 3.06× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,866.6 | 18,566.7 | 3.06× faster |
| where | 3 elements | 555.3 | 181.3 | 3.06× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,105.7 | 361.0 | 3.06× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 814,060.0 | 265,360.0 | 3.07× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 180,800.1 | 58,933.3 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 91,133.3 | 29,700.0 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 91,033.4 | 29,666.7 | 3.07× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,225.0 | 725.0 | 3.07× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 31,100.0 | 10,133.3 | 3.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 91,100.0 | 29,666.7 | 3.07× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 705.5 | 229.7 | 3.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,842.9 | 1,576.2 | 3.07× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,368,720.0 | 445,460.0 | 3.07× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,658,080.0 | 865,040.0 | 3.07× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,073.7 | 1,000.0 | 3.07× faster |
| Arguments: take clip | 8 × 3, float64 | 705.5 | 229.5 | 3.07× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,400.0 | 24,200.0 | 3.07× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,056.0 | 994.0 | 3.07× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,044.0 | 339.5 | 3.08× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,263.5 | 1,710.5 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 683.2 | 221.9 | 3.08× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,675.0 | 8,012.5 | 3.08× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,875.0 | 8,075.0 | 3.08× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,387.5 | 775.0 | 3.08× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,091,120.0 | 354,160.0 | 3.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 859.4 | 278.9 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.8 | 208.2 | 3.08× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,515.0 | 1,140.0 | 3.08× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,885.8 | 935.7 | 3.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 718.0 | 232.8 | 3.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,855.9 | 4,492.6 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,834.4 | 4,485.2 | 3.08× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,993.0 | 646.0 | 3.09× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 56,990.5 | 18,470.8 | 3.09× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,887.5 | 8,062.5 | 3.09× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 661,133.3 | 214,166.6 | 3.09× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,125.0 | 5,220.0 | 3.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 866.4 | 280.5 | 3.09× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,222.5 | 11,717.5 | 3.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,590.0 | 13,449.5 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 652.3 | 210.9 | 3.09× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,056.3 | 1,634.7 | 3.09× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,866.7 | 2,542.9 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 649.2 | 209.8 | 3.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,753.9 | 4,443.8 | 3.10× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,017.0 | 328.5 | 3.10× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,861.9 | 2,538.1 | 3.10× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,118.5 | 361.0 | 3.10× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 770.0 | 248.5 | 3.10× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,096.5 | 998.2 | 3.10× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 84,400.0 | 27,200.1 | 3.10× faster |
| Output reuse: clip | 512 × 3, float64 | 2,289.2 | 737.3 | 3.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,776.2 | 1,538.1 | 3.11× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,025.0 | 1,616.7 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 649.2 | 208.6 | 3.11× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,081.0 | 2,595.2 | 3.11× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,051.0 | 337.5 | 3.11× faster |
| logical and: int64 / float scalar | 576 elements | 1,118.3 | 359.0 | 3.11× faster |
| round | 1,024 elements | 846.1 | 271.6 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 635.5 | 203.9 | 3.12× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,754.2 | 883.3 | 3.12× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,047.0 | 335.5 | 3.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 864.5 | 277.0 | 3.12× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,938.1 | 2,542.9 | 3.12× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,264.8 | 1,683.0 | 3.13× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,046.5 | 334.5 | 3.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,985.7 | 2,552.4 | 3.13× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,115.0 | 8,665.0 | 3.13× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 42,119.5 | 13,457.0 | 3.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,095.7 | 1,627.7 | 3.13× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,211,160.0 | 1,025,480.0 | 3.13× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,057.1 | 976.2 | 3.13× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,154.6 | 1,645.5 | 3.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,046.1 | 333.6 | 3.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 703.1 | 224.2 | 3.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,260.0 | 86,780.0 | 3.14× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,400,460.0 | 446,360.0 | 3.14× faster |
| Arguments: full like array fill | 8 × 3, float64 | 613.5 | 195.5 | 3.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 703.9 | 224.2 | 3.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,670.0 | 850.0 | 3.14× faster |
| searchsorted | 3 elements | 625.2 | 199.0 | 3.14× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,120.0 | 10,220.0 | 3.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 272,160.0 | 86,560.0 | 3.14× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,100.0 | 8,610.0 | 3.15× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,958.3 | 1,575.0 | 3.15× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 272,033.3 | 86,400.0 | 3.15× faster |
| inner | 1,024 elements | 967.0 | 307.0 | 3.15× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,533.3 | 17,933.3 | 3.15× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 782.0 | 248.0 | 3.15× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 8,023.8 | 2,542.9 | 3.16× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,033.5 | 327.5 | 3.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,866.7 | 1,538.1 | 3.16× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 5,019.1 | 1,585.7 | 3.17× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 290,130.7 | 91,594.3 | 3.17× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,359.8 | 1,690.5 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,339.8 | 4,522.7 | 3.17× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,985.0 | 626.0 | 3.17× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 235,740.0 | 74,300.0 | 3.17× faster |
| eye | 2 × 2 | 754.5 | 237.7 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 642.2 | 202.3 | 3.17× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,006.0 | 632.0 | 3.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,928.6 | 1,552.4 | 3.17× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,500.0 | 6,137.5 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,343.4 | 4,513.3 | 3.18× faster |
| copy | 3 elements | 342.5 | 107.7 | 3.18× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 8,071.4 | 2,538.1 | 3.18× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,483.5 | 780.7 | 3.18× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 30,861.5 | 9,699.0 | 3.18× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,005.0 | 630.0 | 3.18× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,500.0 | 6,125.0 | 3.18× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,003.0 | 629.0 | 3.18× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,587.5 | 6,150.0 | 3.18× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,933.4 | 17,866.7 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 635.2 | 199.2 | 3.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,224.6 | 4,456.6 | 3.19× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,750.0 | 6,187.5 | 3.19× faster |
| Contour: multiply row | 32 × 3, float64 | 654.5 | 205.0 | 3.19× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,990.0 | 5,947.5 | 3.19× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,990.0 | 5,946.0 | 3.19× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,386,980.0 | 1,060,180.0 | 3.19× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,650.0 | 6,150.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 639.1 | 200.0 | 3.20× faster |
| Arguments: reshape copy | 8 × 3, float64 | 707.0 | 221.3 | 3.20× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 57,000.0 | 17,833.4 | 3.20× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 663,633.4 | 207,500.0 | 3.20× faster |
| diag | 3 elements | 808.2 | 252.5 | 3.20× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,152.4 | 1,609.5 | 3.20× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,575.0 | 6,112.5 | 3.20× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,566.7 | 84,433.3 | 3.20× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 445,540.0 | 138,960.0 | 3.21× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,762.5 | 6,162.5 | 3.21× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,863.6 | 2,763.6 | 3.21× faster |
| Contour: multiply row | 31 × 3, float64 | 649.5 | 202.5 | 3.21× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,650.0 | 6,125.0 | 3.21× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,209.5 | 1,623.8 | 3.21× faster |
| Contour: multiply row | 40 × 2, float64 | 653.0 | 203.5 | 3.21× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,214.3 | 1,623.8 | 3.21× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,206,420.0 | 998,520.0 | 3.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 57,266.6 | 17,833.4 | 3.21× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.5 | 1,344.8 | 3.21× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 640.2 | 199.2 | 3.21× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 733.2 | 228.1 | 3.21× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 31,176.0 | 9,699.5 | 3.21× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,328.6 | 2,590.5 | 3.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 646.9 | 201.2 | 3.22× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,774.0 | 2,105.5 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,699.6 | 838.7 | 3.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 1,599.9 | 3.22× faster |
| around | 1,024 elements | 969.7 | 301.3 | 3.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 730.0 | 3.22× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 730.0 | 3.22× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,881.8 | 2,754.5 | 3.22× faster |
| integer operator.less | 3 elements, int64 | 287.2 | 89.1 | 3.23× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,642.8 | 102,138.0 | 3.23× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,833.3 | 17,600.0 | 3.23× faster |
| Contour: multiply row | 47 × 2, float64 | 681.5 | 211.0 | 3.23× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 57,033.3 | 17,633.4 | 3.23× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,657.5 | 1,439.5 | 3.24× faster |
| Contour: multiply row | 48 × 2, float64 | 679.5 | 210.0 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.4 | 213.7 | 3.24× faster |
| integer operator.greater equal | 3 elements, int64 | 284.6 | 87.9 | 3.24× faster |
| Contour: multiply row | 36 × 2, float64 | 646.0 | 199.5 | 3.24× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 15,866.7 | 4,900.0 | 3.24× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,242.9 | 1,619.0 | 3.24× faster |
| integer operator.equal | 3 elements, int64 | 284.9 | 88.0 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 739.1 | 228.1 | 3.24× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,019.3 | 931.6 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 723.5 | 223.0 | 3.24× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,469.0 | 100,919.7 | 3.24× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,238.1 | 1,614.3 | 3.24× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 15,850.0 | 4,883.4 | 3.25× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 15,916.7 | 4,900.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.1 | 212.1 | 3.25× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 57,200.0 | 17,600.1 | 3.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,971.9 | 914.0 | 3.25× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 57,233.3 | 17,600.0 | 3.25× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 724.5 | 222.8 | 3.25× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 15,883.4 | 4,883.4 | 3.25× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 15,883.4 | 4,883.4 | 3.25× faster |
| integer operator.not equal | 3 elements, int64 | 286.6 | 88.1 | 3.25× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,223.8 | 1,604.8 | 3.26× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 15,900.0 | 4,883.4 | 3.26× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,686.0 | 1,439.0 | 3.26× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 8,854.5 | 2,718.2 | 3.26× faster |
| integer operator.less equal | 3 elements, int64 | 286.9 | 88.1 | 3.26× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 15,916.7 | 4,883.4 | 3.26× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 16,100.0 | 4,933.3 | 3.26× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,001.0 | 613.0 | 3.26× faster |
| column stack | 1,024 elements | 2,257.5 | 691.0 | 3.27× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,242.9 | 1,604.8 | 3.27× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,238.1 | 1,600.0 | 3.27× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,909.1 | 2,718.2 | 3.28× faster |
| integer operator.greater | 3 elements, int64 | 289.2 | 88.2 | 3.28× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 8,881.8 | 2,709.1 | 3.28× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,773,040.0 | 845,500.0 | 3.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.3 | 209.8 | 3.28× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 640,933.3 | 195,333.3 | 3.28× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,743,460.0 | 835,660.0 | 3.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 697.7 | 212.5 | 3.28× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,291.2 | 4,657.0 | 3.28× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 22,005.0 | 6,695.0 | 3.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.0 | 310.0 | 3.29× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,963.6 | 2,718.2 | 3.30× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 8,936.4 | 2,709.1 | 3.30× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,864.9 | 868.4 | 3.30× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,016.0 | 611.0 | 3.30× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 512 × 17 | 8,945.5 | 2,709.1 | 3.30× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 210,039.3 | 63,606.3 | 3.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 696.9 | 210.9 | 3.30× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 666,066.7 | 201,600.0 | 3.30× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,761,360.0 | 834,560.0 | 3.31× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 305,757.5 | 92,393.3 | 3.31× faster |
| diff | 3 elements | 1,299.2 | 392.5 | 3.31× faster |
| normalize | 1,024 elements | 1,953.1 | 589.6 | 3.31× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 614.5 | 185.5 | 3.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,336.7 | 1,610.9 | 3.31× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,005.5 | 605.3 | 3.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,336.3 | 1,610.2 | 3.31× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,680.0 | 1,110.0 | 3.32× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,300.5 | 1,597.0 | 3.32× faster |
| squared length | 1,024 elements | 870.1 | 262.1 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 690.6 | 207.8 | 3.32× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 335,918.5 | 101,070.2 | 3.32× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,291.3 | 689.3 | 3.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,383.2 | 1,618.7 | 3.33× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,861.4 | 859.6 | 3.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 13,236.4 | 3,972.7 | 3.33× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,340.0 | 1,602.2 | 3.33× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,766,160.0 | 828,500.0 | 3.34× faster |
| 2D vector cross product | pre-existing rows | 328.4 | 98.3 | 3.34× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,529.0 | 4,944.0 | 3.34× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,545.5 | 462.0 | 3.35× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 116,766.7 | 34,900.0 | 3.35× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,026.5 | 2,098.5 | 3.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 682.8 | 203.9 | 3.35× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,948.7 | 880.5 | 3.35× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,365.0 | 3,990.0 | 3.35× faster |
| logical and: int64 / int scalar | 576 elements | 1,199.3 | 358.0 | 3.35× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,416.5 | 6,691.0 | 3.35× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,566.6 | 12,100.0 | 3.35× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,894.7 | 863.2 | 3.35× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 338,598.0 | 100,955.0 | 3.35× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,339,560.0 | 995,160.0 | 3.36× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,379.2 | 1,602.7 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 550.8 | 164.1 | 3.36× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,898.2 | 863.2 | 3.36× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,472.3 | 438.5 | 3.36× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,466.7 | 22,166.7 | 3.36× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,660.0 | 3.36× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,606.0 | 4,939.5 | 3.36× faster |
| clip | 1,024 elements | 1,970.6 | 586.0 | 3.36× faster |
| Output reuse: take | 8 × 3, float64 | 1,029.7 | 306.0 | 3.37× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,300.1 | 22,066.7 | 3.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 686.7 | 203.9 | 3.37× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,733.3 | 1,108.3 | 3.37× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,233.3 | 22,033.3 | 3.37× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,121.2 | 629.5 | 3.37× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,366.7 | 22,066.7 | 3.37× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 468.7 | 139.1 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 2,188.7 | 649.2 | 3.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,180.9 | 646.9 | 3.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 673.0 | 199.6 | 3.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 683.6 | 202.7 | 3.37× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,666.7 | 1,383.3 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,677.0 | 4,051.6 | 3.38× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 469.5 | 139.1 | 3.38× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 323,852.3 | 95,850.0 | 3.38× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,205.5 | 356.7 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 715.6 | 211.7 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 2,179.7 | 644.5 | 3.38× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 470.3 | 139.1 | 3.38× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,250.2 | 664.7 | 3.39× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 560.9 | 165.7 | 3.39× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,295.5 | 973.0 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,663.3 | 4,034.0 | 3.39× faster |
| interp.unordered | 1,024 elements | 50,893.2 | 15,025.3 | 3.39× faster |
| logical and: int64 / int scalar first | 576 elements | 1,211.0 | 357.5 | 3.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,260.0 | 30,180.0 | 3.39× faster |
| Array protocol: iter | 1,024 int64 elements | 18,298.0 | 5,400.0 | 3.39× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,687.5 | 1,383.3 | 3.39× faster |
| Arguments: astype dtype | 512 × 3, float64 | 915.0 | 270.0 | 3.39× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,763,920.0 | 815,020.0 | 3.39× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,679.2 | 1,379.2 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,182.0 | 643.0 | 3.39× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,216.0 | 358.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 499.9 | 3.40× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,147.0 | 631.3 | 3.40× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,830.9 | 538.1 | 3.40× faster |
| matmul | 1,024 elements | 937.4 | 275.5 | 3.40× faster |
| operator.matmul | 1,024 elements | 955.5 | 280.8 | 3.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,075.8 | 96,071.0 | 3.40× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,780.0 | 1,110.0 | 3.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,191.4 | 643.4 | 3.41× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,139,920.0 | 921,820.0 | 3.41× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,189.1 | 642.6 | 3.41× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 323,866.7 | 94,966.7 | 3.41× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 469.5 | 137.5 | 3.41× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,318.0 | 96,146.5 | 3.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 442,740.0 | 129,560.0 | 3.42× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,363.1 | 690.8 | 3.42× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,733.3 | 1,383.3 | 3.42× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 721.9 | 210.9 | 3.42× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,835.1 | 536.1 | 3.42× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,841.5 | 5,793.5 | 3.42× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,918.3 | 1,144.0 | 3.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,711.7 | 4,003.1 | 3.43× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,420.7 | 998.5 | 3.43× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,725.0 | 1,379.2 | 3.43× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,763.0 | 5,474.3 | 3.43× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.1 | 3.43× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.1 | 3.43× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| Output reuse: all | 512 × 3, float64 | 4,613.0 | 1,345.0 | 3.43× faster |
| cumprod | 1,024 elements | 4,358.7 | 1,270.9 | 3.43× faster |
| Output reuse: fmin | 8 × 3, float64 | 374.0 | 109.0 | 3.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 732.4 | 213.3 | 3.43× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,912.5 | 847.9 | 3.43× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,891.0 | 95,453.2 | 3.44× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,867.0 | 5,777.0 | 3.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,701.2 | 3,984.0 | 3.44× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,758.3 | 1,383.3 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 556.3 | 161.7 | 3.44× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,614.7 | 60,925.7 | 3.44× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,230.9 | 357.7 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 579.1 | 168.3 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 557.4 | 161.9 | 3.44× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 219,785.5 | 63,827.7 | 3.44× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,350.7 | 1,262.5 | 3.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,491.7 | 3,623.0 | 3.45× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 126,266.7 | 36,600.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,197.3 | 926.6 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 574.7 | 166.5 | 3.45× faster |
| rollaxis | 1 × 3 | 521.5 | 151.0 | 3.45× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 683.2 | 197.7 | 3.46× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,242.0 | 2,094.5 | 3.46× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,000.0 | 6,937.5 | 3.46× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,254.2 | 60,774.3 | 3.46× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,500.0 | 10,260.0 | 3.46× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 272,100.0 | 78,600.1 | 3.46× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 339,940.0 | 98,180.0 | 3.46× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 409.5 | 118.3 | 3.46× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 8,400.0 | 2,425.0 | 3.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,899.5 | 548.2 | 3.46× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 471.1 | 135.9 | 3.47× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,140.3 | 4,656.5 | 3.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,499.9 | 3.47× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 641,533.3 | 185,033.4 | 3.47× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,037.5 | 6,925.0 | 3.47× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,828.9 | 526.8 | 3.47× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,591.0 | 8,233.5 | 3.47× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,791.7 | 1,379.2 | 3.47× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,791.7 | 1,379.2 | 3.47× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,541.7 | 4,759.0 | 3.48× faster |
| Output reuse: multiply | 8 × 3, float64 | 365.0 | 105.0 | 3.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 472.7 | 135.9 | 3.48× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 684.8 | 196.9 | 3.48× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,003.5 | 1,438.5 | 3.48× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,127.3 | 1,472.7 | 3.48× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,758.3 | 791.7 | 3.48× faster |
| rollaxis | 16 × 64 | 525.2 | 150.7 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 574.0 | 164.7 | 3.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.1 | 3,899.9 | 3.49× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 337,356.5 | 96,730.0 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 569.6 | 163.3 | 3.49× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,906.8 | 1,120.0 | 3.49× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,839.5 | 1,100.5 | 3.49× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,033,260.0 | 869,380.0 | 3.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,405.0 | 1,262.0 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 558.7 | 160.0 | 3.49× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,914.5 | 3,985.2 | 3.49× faster |
| 2D vector addition | indexed row, tuple as left operand | 570.0 | 163.2 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 572.8 | 164.0 | 3.49× faster |
| Output reuse: subtract | 8 × 3, float64 | 365.0 | 104.5 | 3.49× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,725.0 | 493.8 | 3.49× faster |
| Output reuse: add | 8 × 3, float64 | 366.0 | 104.7 | 3.49× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,466.7 | 11,566.6 | 3.50× faster |
| in-place add | 1,024 elements | 700.1 | 200.0 | 3.50× faster |
| in-place subtract | 1,024 elements | 700.1 | 200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 599.9 | 3.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,548.5 | 3,582.2 | 3.50× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,933.3 | 1,408.3 | 3.50× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,920.8 | 1,404.2 | 3.50× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,468.7 | 989.2 | 3.51× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,554.3 | 1,298.5 | 3.51× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,725.0 | 6,762.5 | 3.51× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,700.0 | 6,750.0 | 3.51× faster |
| Output reuse: minimum | 8 × 3, float64 | 374.0 | 106.5 | 3.51× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,585,060.0 | 451,240.0 | 3.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,617.2 | 460.2 | 3.51× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 723,618.0 | 205,914.3 | 3.51× faster |
| Output reuse: divide | 8 × 3, float64 | 367.5 | 104.5 | 3.52× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 80,900.0 | 23,000.0 | 3.52× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,157,800.0 | 897,440.0 | 3.52× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,483.3 | 2,408.3 | 3.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,198.3 | 907.5 | 3.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 367.0 | 104.0 | 3.53× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 335,722.8 | 95,111.2 | 3.53× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,322.0 | 941.0 | 3.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,191.8 | 903.9 | 3.53× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 341,281.0 | 96,631.5 | 3.53× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,615.0 | 740.0 | 3.53× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,984.7 | 844.2 | 3.54× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,339.2 | 2,075.0 | 3.54× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,290.0 | 1,495.0 | 3.54× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 19,690.9 | 5,563.6 | 3.54× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 80,933.3 | 22,866.7 | 3.54× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,847.9 | 804.2 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 590.5 | 166.7 | 3.54× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 18,463.6 | 5,209.1 | 3.54× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,858.3 | 806.2 | 3.55× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,975.0 | 6,762.5 | 3.55× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,881.3 | 812.5 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,977.7 | 3,941.4 | 3.55× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,194.8 | 900.8 | 3.55× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 376,500.0 | 106,133.4 | 3.55× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,860.4 | 806.3 | 3.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,245.3 | 632.8 | 3.55× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,868.8 | 808.3 | 3.55× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 24,000.0 | 6,762.5 | 3.55× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,508.2 | 706.7 | 3.55× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,940.7 | 31,818.3 | 3.55× faster |
| interp.unordered | 3 elements | 662.3 | 186.5 | 3.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 632.8 | 178.1 | 3.55× faster |
| Output reuse: floor divide | 8 × 3, float64 | 586.2 | 165.0 | 3.55× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,858.3 | 804.2 | 3.55× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,257.0 | 76,828.2 | 3.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.5 | 371.0 | 3.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 338,977.0 | 95,202.0 | 3.56× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,292,300.0 | 924,640.0 | 3.56× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,864.6 | 804.2 | 3.56× faster |
| 3D vector addition | indexed row, tuple as left operand | 594.8 | 166.7 | 3.57× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 272,033.3 | 76,233.3 | 3.57× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,653.5 | 1,304.0 | 3.57× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,885.4 | 808.3 | 3.57× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.1 | 700.0 | 3.57× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,866.6 | 38,600.0 | 3.57× faster |
| interp | 3 elements | 663.8 | 185.7 | 3.57× faster |
| Output reuse: fmax | 8 × 3, float64 | 376.5 | 105.2 | 3.58× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,136.4 | 3,390.9 | 3.58× faster |
| Array method: min | 3 elements | 403.8 | 112.8 | 3.58× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 11,981.8 | 3,345.5 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,355.5 | 4,001.2 | 3.59× faster |
| ix | 1,024 elements | 1,483.2 | 413.4 | 3.59× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 11,972.7 | 3,336.4 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 630.9 | 175.8 | 3.59× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,324.2 | 925.7 | 3.59× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,018.2 | 3,345.5 | 3.59× faster |
| 3D vector addition | indexed row, tuple as right operand | 585.6 | 163.0 | 3.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 377.3 | 105.0 | 3.59× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,304.0 | 1,754.0 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 590.0 | 164.1 | 3.60× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,832.0 | 509.3 | 3.60× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,100.0 | 3,363.6 | 3.60× faster |
| Array method: max | 3 elements | 405.3 | 112.5 | 3.60× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,262.5 | 6,737.5 | 3.60× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,262.5 | 6,737.5 | 3.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 596.0 | 165.5 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 633.6 | 175.8 | 3.60× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,266.7 | 11,166.6 | 3.61× faster |
| ptp | 1,024 elements | 1,744.0 | 483.2 | 3.61× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 274,246.5 | 75,950.8 | 3.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,999.9 | 3,600.0 | 3.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,599.8 | 1,550.1 | 3.61× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,366.7 | 11,166.6 | 3.61× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,366.7 | 11,166.6 | 3.61× faster |
| 2D vector addition | indexed row, tuple as right operand | 576.1 | 159.3 | 3.62× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,085.0 | 300.0 | 3.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,338.5 | 1,752.5 | 3.62× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,291.0 | 31,322.0 | 3.62× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,462.5 | 6,762.5 | 3.62× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,400.0 | 11,166.7 | 3.62× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,475.0 | 6,762.5 | 3.62× faster |
| linalg.norm | 1,024 elements | 1,234.5 | 341.1 | 3.62× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,300.0 | 11,133.3 | 3.62× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,943.8 | 1,089.5 | 3.62× faster |
| broadcast arrays | 3 elements | 861.0 | 237.7 | 3.62× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,135.1 | 589.5 | 3.62× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,851.5 | 510.3 | 3.63× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 40,400.0 | 11,133.3 | 3.63× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,500.0 | 8,680.0 | 3.63× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,367.7 | 652.3 | 3.63× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,466.5 | 955.0 | 3.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,457.0 | 676.6 | 3.63× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,366.7 | 9,733.3 | 3.63× faster |
| broadcast arrays | 1,024 elements | 860.0 | 236.5 | 3.64× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,825.8 | 502.1 | 3.64× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 8,425.0 | 2,316.7 | 3.64× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,162.8 | 4,993.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,973.2 | 2,739.0 | 3.64× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,523.8 | 32,822.2 | 3.64× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,140.4 | 587.7 | 3.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,350.0 | 3,939.1 | 3.64× faster |
| array equal | 3 elements | 956.8 | 262.2 | 3.65× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,511.3 | 688.2 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,949.5 | 2,726.5 | 3.65× faster |
| Array method: sum | 3 elements | 405.3 | 111.0 | 3.65× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,318.7 | 908.5 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 696.5 | 190.6 | 3.65× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,874.7 | 4,070.5 | 3.65× faster |
| Contour: bound column add | 40 × 2, float64 | 367.5 | 100.5 | 3.66× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,556.5 | 1,244.0 | 3.66× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,019.0 | 823.8 | 3.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,199.9 | 3,600.0 | 3.67× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 323,766.7 | 88,266.6 | 3.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.1 | 4,299.9 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 646.5 | 175.8 | 3.68× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,553.2 | 965.5 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,437.8 | 933.5 | 3.68× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 950.0 | 3.68× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,589.5 | 1,244.2 | 3.69× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,284.8 | 32,555.5 | 3.69× faster |
| ix | 3 elements | 1,471.0 | 398.1 | 3.70× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,346.0 | 905.3 | 3.70× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,300.0 | 37,133.3 | 3.70× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 573.2 | 155.0 | 3.70× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,507.0 | 1,759.0 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 630.1 | 170.3 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,417.5 | 923.7 | 3.70× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,415.0 | 4,975.0 | 3.70× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,332.5 | 900.0 | 3.70× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,635.3 | 1,251.2 | 3.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,299.9 | 1,699.9 | 3.71× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,954.5 | 527.3 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 727.3 | 196.1 | 3.71× faster |
| Array protocol: iter | 3 int64 elements | 400.0 | 107.7 | 3.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,599.9 | 4,200.0 | 3.71× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,225.8 | 329.9 | 3.72× faster |
| Output reuse: sum | 512 × 3, float64 | 4,029.0 | 1,083.2 | 3.72× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,397.2 | 913.0 | 3.72× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,806.5 | 1,022.7 | 3.72× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,931.7 | 519.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,457.3 | 928.8 | 3.72× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,133.4 | 9,433.4 | 3.72× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 35,133.4 | 9,433.4 | 3.72× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,133.3 | 9,433.3 | 3.72× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,266.7 | 9,466.7 | 3.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.1 | 4,200.0 | 3.73× faster |
| distance | 1,024 elements | 1,849.4 | 496.1 | 3.73× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,166.7 | 9,433.3 | 3.73× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,534.5 | 1,752.5 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 626.6 | 168.0 | 3.73× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,258.8 | 873.2 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 735.2 | 196.9 | 3.73× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 35,233.3 | 9,433.4 | 3.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,530.1 | 3,887.5 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 636.7 | 170.3 | 3.74× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 35,166.7 | 9,400.0 | 3.74× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,319.7 | 886.3 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 632.4 | 168.7 | 3.75× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,517.2 | 1,470.7 | 3.75× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,148.0 | 1,905.0 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,881.3 | 767.6 | 3.75× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 192,480.0 | 51,240.0 | 3.76× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,957.0 | 2,383.5 | 3.76× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,461.7 | 655.0 | 3.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,020.7 | 537.5 | 3.76× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,696.0 | 1,249.0 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 634.8 | 168.7 | 3.76× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,001,722.5 | 266,187.2 | 3.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,199.9 | 4,299.9 | 3.77× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,184.0 | 1,906.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,872.7 | 762.1 | 3.77× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,090.9 | 554.6 | 3.77× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,843.0 | 1,019.2 | 3.77× faster |
| flatnonzero | 3 elements | 753.0 | 199.5 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,859.8 | 757.4 | 3.78× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,278.5 | 867.7 | 3.78× faster |
| identity | 32 × 32 | 1,392.7 | 368.5 | 3.78× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 644.9 | 170.3 | 3.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,108.0 | 72,084.3 | 3.79× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,685.5 | 972.5 | 3.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,475.2 | 917.0 | 3.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,870.7 | 757.0 | 3.79× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,495.7 | 51,779.7 | 3.79× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 191,220.0 | 50,380.0 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,867.6 | 755.5 | 3.80× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,918.8 | 768.7 | 3.80× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,687.5 | 970.5 | 3.80× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,075.0 | 2,125.0 | 3.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,499.9 | 3.80× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,720.5 | 1,768.5 | 3.80× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 8,108.3 | 2,133.3 | 3.80× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 8,108.3 | 2,133.3 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 692.6 | 182.0 | 3.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,875.4 | 755.5 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 693.4 | 182.0 | 3.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,995.4 | 786.2 | 3.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.1 | 550.1 | 3.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,053.1 | 537.1 | 3.82× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,131.5 | 296.0 | 3.82× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 191,780.0 | 50,160.0 | 3.82× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,950.0 | 510.0 | 3.82× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,196.9 | 835.4 | 3.83× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 190,840.0 | 49,800.0 | 3.83× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,235.0 | 2,670.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.1 | 600.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.1 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.1 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.1 | 600.0 | 3.83× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,200.0 | 833.8 | 3.84× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,945.8 | 766.7 | 3.84× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,022.5 | 71,801.7 | 3.84× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,230.0 | 2,660.0 | 3.85× faster |
| argsort | 3 elements, non-monotonic | 803.5 | 208.8 | 3.85× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,018.5 | 523.5 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,018.7 | 523.4 | 3.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 272,901.5 | 70,758.3 | 3.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 276,215.7 | 71,567.5 | 3.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,108.3 | 71,014.5 | 3.86× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,008.2 | 520.0 | 3.86× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,400.2 | 880.3 | 3.86× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,202.7 | 828.7 | 3.86× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,834.0 | 474.2 | 3.87× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,778.5 | 977.0 | 3.87× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 199,818.7 | 51,654.3 | 3.87× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 890.0 | 230.0 | 3.87× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,361,340.0 | 867,860.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,099.9 | 800.0 | 3.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 800.0 | 3.87× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,790.5 | 977.5 | 3.88× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,069.2 | 790.8 | 3.88× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,803.5 | 979.5 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,932.4 | 1,527.3 | 3.88× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 856.5 | 220.5 | 3.88× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,110.5 | 543.0 | 3.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,078.5 | 790.8 | 3.89× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,104.5 | 4,136.5 | 3.89× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,179.8 | 814.2 | 3.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,053.5 | 525.8 | 3.91× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,470.8 | 375.4 | 3.92× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,356.9 | 601.5 | 3.92× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 201,349.2 | 51,387.8 | 3.92× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,269.7 | 834.0 | 3.92× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,084.3 | 531.5 | 3.92× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,948.3 | 1,006.3 | 3.92× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,633.3 | 14,433.3 | 3.92× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,221.8 | 821.0 | 3.92× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,834.0 | 467.0 | 3.93× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,318.0 | 844.8 | 3.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,106.2 | 790.8 | 3.93× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,834.0 | 976.0 | 3.93× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 96,666.7 | 24,600.0 | 3.93× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,364.6 | 601.5 | 3.93× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,057.3 | 52,895.8 | 3.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,110.8 | 790.8 | 3.93× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,754.2 | 445.8 | 3.93× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,345.2 | 30,576.7 | 3.94× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 202,594.0 | 51,459.8 | 3.94× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,835.1 | 466.0 | 3.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,634.0 | 922.7 | 3.94× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,832.0 | 464.9 | 3.94× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,039.7 | 1,025.3 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,699.9 | 1,699.9 | 3.94× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,741.7 | 441.7 | 3.94× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,730.0 | 30,356.0 | 3.94× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,373.0 | 53,074.2 | 3.94× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,500.0 | 3.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 600.0 | 3.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,972.5 | 1,764.5 | 3.95× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,132.5 | 30,401.0 | 3.95× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,128.7 | 285.5 | 3.95× faster |
| 2D vector addition | existing row, tuple as left operand | 465.4 | 117.6 | 3.96× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 324,198.0 | 81,874.0 | 3.96× faster |
| coplanar: integer points | 10,000 elements | 66,272.2 | 16,735.5 | 3.96× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,746.0 | 440.3 | 3.97× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,916.7 | 735.4 | 3.97× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,942.0 | 489.0 | 3.97× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,011.7 | 506.5 | 3.97× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,231.7 | 813.5 | 3.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,221.0 | 810.5 | 3.97× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,700.0 | 9,233.3 | 3.97× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,117.0 | 784.0 | 3.98× faster |
| unique: return index | 512 elements | 13,150.0 | 3,305.0 | 3.98× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,263,620.0 | 820,180.0 | 3.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,764.7 | 443.3 | 3.98× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,177.8 | 798.0 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 580.0 | 3.98× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,656.5 | 30,280.0 | 3.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,299.0 | 827.8 | 3.99× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 96,540.0 | 24,220.0 | 3.99× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 467.3 | 117.2 | 3.99× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,841.2 | 461.9 | 3.99× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 82,266.7 | 20,633.4 | 3.99× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,110.8 | 780.0 | 3.99× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,642.7 | 30,245.5 | 3.99× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,114.1 | 529.7 | 3.99× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,832.0 | 458.8 | 3.99× faster |
| Output reuse: amin | 512 × 3, float64 | 9,279.0 | 2,323.0 | 3.99× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,364.2 | 841.2 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,248.5 | 812.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 499.9 | 4.00× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,315.0 | 828.5 | 4.00× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 213,453.5 | 53,311.0 | 4.00× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,959.0 | 489.0 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 466.7 | 116.4 | 4.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,589.8 | 895.3 | 4.01× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,774.5 | 442.5 | 4.01× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,354.3 | 29,988.7 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as left operand | 469.7 | 116.9 | 4.02× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 212,453.5 | 52,849.7 | 4.02× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,650.0 | 4,883.3 | 4.02× faster |
| identity | 2 × 2 | 1,067.0 | 265.0 | 4.03× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,758.0 | 436.5 | 4.03× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 81,066.7 | 20,100.0 | 4.03× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,900.0 | 4,933.4 | 4.03× faster |
| Output reuse: round | 8 × 3, float64 | 600.0 | 148.5 | 4.04× faster |
| around | 3 elements | 682.0 | 168.8 | 4.04× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,666.7 | 412.3 | 4.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,123.8 | 525.0 | 4.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,044.5 | 504.7 | 4.05× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 23,450.0 | 5,787.5 | 4.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,340.0 | 824.3 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 486.1 | 120.0 | 4.05× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 80,700.0 | 19,900.0 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 712.9 | 175.8 | 4.06× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,217.5 | 300.0 | 4.06× faster |
| repeat | 3 elements | 607.0 | 149.5 | 4.06× faster |
| Array method: any | 3 elements | 777.0 | 191.3 | 4.06× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,971.0 | 485.0 | 4.06× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,433.3 | 16,833.3 | 4.07× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,600.0 | 9,000.0 | 4.07× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,733.0 | 1,655.5 | 4.07× faster |
| nonzero | 1,024 elements | 2,960.5 | 727.8 | 4.07× faster |
| vstack | 1,024 elements | 1,912.2 | 469.8 | 4.07× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,203.8 | 786.5 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 491.5 | 120.7 | 4.07× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,972.0 | 484.0 | 4.07× faster |
| Array protocol: repr | 1,024 int64 elements | 15,826.0 | 3,883.4 | 4.08× faster |
| Output reuse: amax | 512 × 3, float64 | 9,448.2 | 2,318.2 | 4.08× faster |
| 3D vector addition | existing row, tuple as left operand | 493.3 | 121.0 | 4.08× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,737.5 | 425.0 | 4.09× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,180.0 | 1,755.5 | 4.09× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,731.2 | 422.9 | 4.09× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,433.3 | 16,700.0 | 4.10× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,997.0 | 487.0 | 4.10× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,961.0 | 478.0 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 493.0 | 120.2 | 4.10× faster |
| Arguments: interp period | 512 elements | 11,160.0 | 2,720.0 | 4.10× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,833.3 | 4,833.3 | 4.10× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,313.5 | 563.0 | 4.11× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,566.7 | 381.3 | 4.11× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,960.0 | 45,740.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 460.9 | 112.1 | 4.11× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,354.0 | 814.8 | 4.12× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,333.3 | 2,266.7 | 4.12× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,750.0 | 425.0 | 4.12× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 97,860.0 | 23,760.0 | 4.12× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,998.0 | 485.0 | 4.12× faster |
| Output reuse: less equal | 8 × 3, float64 | 371.0 | 90.0 | 4.12× faster |
| array equiv | 3 elements | 1,121.3 | 272.0 | 4.12× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,987.7 | 724.6 | 4.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,237.0 | 300.0 | 4.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 82,666.7 | 20,033.3 | 4.13× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,268.7 | 2,485.5 | 4.13× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,300.0 | 4.13× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,305.7 | 800.0 | 4.13× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,254.5 | 787.2 | 4.13× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,960.7 | 44,726.2 | 4.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,990.8 | 723.1 | 4.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,984.6 | 721.5 | 4.14× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 82,733.3 | 20,000.0 | 4.14× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,516.7 | 4,716.6 | 4.14× faster |
| Output reuse: equal | 8 × 3, float64 | 374.5 | 90.5 | 4.14× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,070.0 | 500.0 | 4.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,981.5 | 720.0 | 4.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,107.8 | 507.8 | 4.15× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 179,066.6 | 43,133.4 | 4.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,014.8 | 484.4 | 4.16× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,001.0 | 481.0 | 4.16× faster |
| argmax | 3 elements | 691.0 | 166.0 | 4.16× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 101,740.0 | 24,440.0 | 4.16× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,382.5 | 811.0 | 4.17× faster |
| argmax | 1,024 elements | 1,212.7 | 290.8 | 4.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,799.9 | 1,150.1 | 4.17× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,880.0 | 45,008.0 | 4.17× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 479.1 | 114.8 | 4.17× faster |
| Output reuse: less | 8 × 3, float64 | 379.0 | 90.7 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 482.1 | 115.4 | 4.18× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,115.2 | 506.3 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 467.2 | 111.8 | 4.18× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,320.7 | 794.0 | 4.18× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 19,466.7 | 4,650.0 | 4.19× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,233.3 | 4.19× faster |
| 2D vector subtraction | existing row, tuple as right operand | 468.1 | 111.8 | 4.19× faster |
| 2D vector addition | existing row, tuple as right operand | 465.6 | 111.2 | 4.19× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,730.0 | 890.0 | 4.19× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,281.7 | 782.7 | 4.19× faster |
| Output reuse: greater | 8 × 3, float64 | 380.2 | 90.5 | 4.20× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,107.4 | 501.6 | 4.20× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,230.9 | 292.8 | 4.20× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,865.5 | 681.5 | 4.20× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,660.0 | 45,560.0 | 4.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,113.3 | 502.3 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 903.9 | 214.8 | 4.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 1,200.0 | 4.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,274.6 | 778.1 | 4.21× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,224.5 | 45,910.8 | 4.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,046.5 | 485.9 | 4.21× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,556.0 | 843.0 | 4.22× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,616.7 | 4,650.0 | 4.22× faster |
| Output reuse: greater equal | 8 × 3, float64 | 379.8 | 90.0 | 4.22× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 4,066.6 | 4.22× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,633.3 | 4,650.0 | 4.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 2,699.9 | 4.22× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,372.7 | 325.0 | 4.22× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 364,133.4 | 86,166.7 | 4.23× faster |
| Output reuse: mean | 512 × 3, float64 | 5,322.0 | 1,259.2 | 4.23× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 19,666.7 | 4,650.0 | 4.23× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,286.2 | 776.5 | 4.23× faster |
| Output reuse: not equal | 8 × 3, float64 | 382.3 | 90.2 | 4.24× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,928.5 | 455.0 | 4.24× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,783.3 | 4,666.7 | 4.24× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,397.5 | 801.0 | 4.24× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,373.2 | 795.2 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 490.1 | 115.5 | 4.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 450.0 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 4,666.7 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,543.3 | 362.0 | 4.26× faster |
| 3D vector addition | existing row, tuple as right operand | 489.7 | 114.9 | 4.26× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,539.2 | 361.0 | 4.26× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 137,033.3 | 32,133.3 | 4.26× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,833.3 | 4,650.0 | 4.27× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,311.3 | 776.2 | 4.27× faster |
| hstack | 1,024 elements | 1,507.7 | 353.4 | 4.27× faster |
| cumsum | 1,024 elements | 4,312.5 | 1,010.5 | 4.27× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 76,700.0 | 17,966.7 | 4.27× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 914.5 | 214.1 | 4.27× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,149.3 | 503.0 | 4.27× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,248.2 | 46,109.7 | 4.28× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 76,866.7 | 17,966.7 | 4.28× faster |
| ptp | 3 elements | 1,517.0 | 354.5 | 4.28× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,675.5 | 45,948.7 | 4.28× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 3,000.0 | 700.1 | 4.29× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,000.0 | 466.5 | 4.29× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,003.0 | 466.7 | 4.29× faster |
| full like | 3 elements | 684.7 | 159.5 | 4.29× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,797.0 | 884.3 | 4.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 882.4 | 205.5 | 4.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 443.5 | 103.2 | 4.30× faster |
| inner | 3 elements | 533.0 | 124.0 | 4.30× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,630.0 | 1,772.5 | 4.30× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 445.8 | 103.5 | 4.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 882.4 | 204.7 | 4.31× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,931,960.0 | 448,100.0 | 4.31× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,095.0 | 949.8 | 4.31× faster |
| argmin | 3 elements | 700.8 | 162.5 | 4.31× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,660.0 | 1,310.0 | 4.32× faster |
| Arguments: full dtype | 8 × 3, int64 | 667.7 | 154.5 | 4.32× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 191,659.5 | 44,312.8 | 4.33× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 77,000.0 | 17,800.0 | 4.33× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,073.2 | 479.3 | 4.33× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,225.3 | 25,703.8 | 4.33× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 445.8 | 103.0 | 4.33× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,504.7 | 578.8 | 4.33× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,900.8 | 25,846.5 | 4.33× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 77,066.7 | 17,800.1 | 4.33× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,141.8 | 725.5 | 4.33× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 106,863.0 | 24,671.8 | 4.33× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 18,183.5 | 4,197.5 | 4.33× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,834.5 | 883.7 | 4.34× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,860.5 | 45,814.7 | 4.34× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,988.0 | 458.0 | 4.34× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 77,266.6 | 17,800.1 | 4.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 916.0 | 210.9 | 4.34× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,002.0 | 461.0 | 4.34× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 77,033.3 | 17,733.3 | 4.34× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,008.0 | 462.0 | 4.35× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,003.0 | 460.0 | 4.35× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,395.0 | 550.0 | 4.35× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,475.4 | 338.5 | 4.36× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,715.0 | 7,730.0 | 4.36× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,152.5 | 4,390.5 | 4.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 921.5 | 210.9 | 4.37× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,014.0 | 460.0 | 4.38× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 178,233.3 | 40,700.0 | 4.38× faster |
| Array method: all | 1,024 elements | 1,182.5 | 269.8 | 4.38× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,013.0 | 459.0 | 4.39× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 373,833.3 | 85,233.3 | 4.39× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 447.5 | 102.0 | 4.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,798.3 | 865.5 | 4.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,850.0 | 2,699.9 | 4.39× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,798.0 | 864.5 | 4.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 530.0 | 4.40× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,015.0 | 458.0 | 4.40× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,003.0 | 455.0 | 4.40× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,274.3 | 516.3 | 4.41× faster |
| Output reuse: right shift | 8 × 3, int64 | 445.0 | 101.0 | 4.41× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,335.3 | 530.0 | 4.41× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 39,966.7 | 9,066.7 | 4.41× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,159,220.0 | 262,920.0 | 4.41× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,925.5 | 436.0 | 4.42× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,005.0 | 454.0 | 4.42× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,564.5 | 46,269.8 | 4.42× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 835.8 | 189.0 | 4.42× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 39,966.7 | 9,033.4 | 4.42× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,011.3 | 454.3 | 4.43× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,000.0 | 9,033.4 | 4.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 490.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.9 | 699.9 | 4.43× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,211.7 | 499.2 | 4.43× faster |
| flatnonzero | 1,024 elements | 3,334.3 | 751.8 | 4.44× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,045.0 | 461.0 | 4.44× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,950.0 | 665.0 | 4.44× faster |
| Arguments: full like dtype | 8 × 3, int64 | 832.0 | 187.5 | 4.44× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,930.5 | 435.0 | 4.44× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,745.5 | 393.2 | 4.44× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 382,560.0 | 86,160.0 | 4.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 250.0 | 4.44× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,033.3 | 2,033.3 | 4.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,841.5 | 864.5 | 4.44× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 40,000.0 | 9,000.0 | 4.44× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,184.5 | 266.0 | 4.45× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,481.5 | 332.3 | 4.46× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 549,980.0 | 123,360.0 | 4.46× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,016.7 | 1,125.0 | 4.46× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,076.0 | 41,714.8 | 4.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.1 | 2,600.0 | 4.46× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 390.0 | 4.46× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,023.0 | 453.0 | 4.47× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,016.8 | 5,820.7 | 4.47× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,733.3 | 3,966.7 | 4.47× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,275.5 | 509.0 | 4.47× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,487.0 | 41,678.7 | 4.47× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 198,314.0 | 44,319.0 | 4.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 5,630.0 | 4.48× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,190.3 | 45,816.5 | 4.48× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,333.3 | 2,083.3 | 4.48× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,244.8 | 277.8 | 4.48× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,752.5 | 391.0 | 4.48× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,031.0 | 453.0 | 4.48× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,036.0 | 454.0 | 4.48× faster |
| meshgrid | two 32-element vectors | 7,242.0 | 1,614.8 | 4.48× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,195.2 | 5,838.3 | 4.49× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,044.0 | 455.0 | 4.49× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,345.0 | 5,640.0 | 4.49× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 4,671.9 | 1,038.6 | 4.50× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 220.0 | 4.50× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,750.1 | 1,500.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 299.9 | 4.50× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,044.0 | 454.0 | 4.50× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 364,700.0 | 81,000.0 | 4.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,711.7 | 380.0 | 4.50× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,727.1 | 383.3 | 4.51× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 163,866.7 | 36,366.7 | 4.51× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 135,700.0 | 30,100.0 | 4.51× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,038.0 | 452.0 | 4.51× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,761.0 | 390.5 | 4.51× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 3,933.4 | 4.52× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 163,600.0 | 36,200.0 | 4.52× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,040.0 | 230.0 | 4.52× faster |
| Output reuse: std | 512 × 3, float64 | 14,092.7 | 3,113.8 | 4.53× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,090.5 | 1,785.7 | 4.53× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,756.5 | 2,153.0 | 4.53× faster |
| take | 3 elements | 649.2 | 143.3 | 4.53× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,923.0 | 41,665.2 | 4.53× faster |
| Arguments: full like shape | 8 × 3, float64 | 859.7 | 189.5 | 4.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 500.0 | 4.54× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,936.2 | 866.0 | 4.55× faster |
| column stack | 3 elements | 1,280.0 | 281.3 | 4.55× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 3,766.7 | 4.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,923.8 | 1,738.1 | 4.56× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,992.2 | 437.0 | 4.56× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 8,033.3 | 4.56× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,400.0 | 9,733.3 | 4.56× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,995.0 | 437.3 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,977.0 | 652.3 | 4.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,199.9 | 699.9 | 4.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,928.6 | 1,733.3 | 4.57× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,033.3 | 1,100.0 | 4.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 295.0 | 4.58× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,737.5 | 379.2 | 4.58× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,487.5 | 5,125.0 | 4.58× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,837.5 | 5,200.0 | 4.58× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 4,333.4 | 4.58× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,795.2 | 391.2 | 4.59× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 572,763.0 | 124,817.8 | 4.59× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,637.5 | 5,150.0 | 4.59× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,870.0 | 5,630.0 | 4.60× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,266.6 | 9,633.3 | 4.60× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,944.3 | 45,010.5 | 4.60× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,350.0 | 2,033.3 | 4.60× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.7 | 272.0 | 4.60× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,988.2 | 867.2 | 4.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,855.0 | 5,620.0 | 4.60× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 191,685.0 | 41,646.8 | 4.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,981.0 | 1,733.3 | 4.60× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,466.7 | 7,266.6 | 4.61× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 23,437.5 | 5,087.5 | 4.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 280.0 | 4.61× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,787.5 | 5,162.5 | 4.61× faster |
| full | 3 elements | 543.3 | 117.8 | 4.61× faster |
| round | 3 elements | 643.3 | 139.4 | 4.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,000.0 | 2,600.0 | 4.62× faster |
| Output reuse: var | 512 × 3, float64 | 13,555.7 | 2,936.0 | 4.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 470.0 | 4.62× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 23,500.0 | 5,087.5 | 4.62× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,225.0 | 1,562.5 | 4.62× faster |
| moveaxis | 16 × 64 | 1,700.5 | 367.3 | 4.63× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,237.5 | 1,562.5 | 4.63× faster |
| Arguments: ones like shape | 8 × 3, float64 | 873.5 | 188.5 | 4.63× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 7,899.9 | 4.64× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 691,820.0 | 149,160.0 | 4.64× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,933.0 | 847.5 | 4.64× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 560.5 | 120.8 | 4.64× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,070.0 | 3,030.0 | 4.64× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,164.0 | 23,919.0 | 4.65× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,036.5 | 44,759.7 | 4.65× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,923.7 | 843.5 | 4.65× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,100.0 | 14,633.3 | 4.65× faster |
| Arguments: std correction | 512 × 3, float64 | 14,210.0 | 3,050.0 | 4.66× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,295.0 | 3,065.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.1 | 4.66× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,645.6 | 352.6 | 4.67× faster |
| moveaxis | 1 × 3 | 1,701.0 | 364.5 | 4.67× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,333.0 | 23,857.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,399.8 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,481.0 | 531.2 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,324.3 | 711.5 | 4.67× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,066.6 | 14,566.7 | 4.67× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,487.0 | 531.5 | 4.68× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,356.5 | 930.5 | 4.68× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,376.8 | 23,786.2 | 4.68× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,990.0 | 849.2 | 4.70× faster |
| Arguments: var correction | 512 × 3, float64 | 13,520.0 | 2,875.0 | 4.70× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,001,400.0 | 212,860.0 | 4.70× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 208,743.2 | 44,291.2 | 4.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,244.3 | 264.0 | 4.71× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,351.0 | 922.5 | 4.72× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,611.0 | 23,658.3 | 4.72× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,012,560.0 | 214,620.0 | 4.72× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,487.5 | 4,125.0 | 4.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,645.0 | 5,640.0 | 4.72× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,151,020.0 | 666,600.0 | 4.73× faster |
| Arguments: ones dtype | 8 × 3, int64 | 664.3 | 140.5 | 4.73× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,717.0 | 23,629.2 | 4.73× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,290.5 | 2,175.5 | 4.73× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 7,066.7 | 4.73× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,990.5 | 843.2 | 4.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,535.0 | 2,860.0 | 4.73× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,914.3 | 1,671.4 | 4.74× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,562.5 | 4,125.0 | 4.74× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 210,410.8 | 44,337.0 | 4.75× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,815.0 | 5,650.0 | 4.75× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,578.7 | 23,492.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,899.9 | 400.0 | 4.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,730.0 | 2,890.0 | 4.75× faster |
| mean: empty rows | 576 elements | 4,080.7 | 858.2 | 4.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,541.5 | 324.0 | 4.76× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,758.3 | 579.2 | 4.76× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,478,800.0 | 309,740.0 | 4.77× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,762.5 | 4,137.5 | 4.78× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 90,520.0 | 18,940.0 | 4.78× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,750.0 | 575.0 | 4.78× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,625.0 | 4,100.0 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 470.0 | 4.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,005.0 | 5,640.0 | 4.79× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,352.5 | 23,439.5 | 4.79× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,945.6 | 1,031.6 | 4.79× faster |
| Arguments: index range | 512 × 3, float64 | 17,075.0 | 3,560.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 499.9 | 4.80× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,708.8 | 980.7 | 4.80× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,050.0 | 1,883.3 | 4.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 420.0 | 4.81× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 172,866.7 | 35,933.4 | 4.81× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,701.8 | 977.2 | 4.81× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,470.5 | 929.0 | 4.81× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 300,510.5 | 62,421.5 | 4.81× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,474.0 | 929.0 | 4.82× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,708.8 | 977.2 | 4.82× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,712.3 | 977.2 | 4.82× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,391.8 | 40,063.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 299.9 | 4.84× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,209.5 | 1,695.2 | 4.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,365.0 | 5,650.0 | 4.84× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 470.5 | 97.0 | 4.85× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,826.3 | 994.7 | 4.85× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,096.5 | 1,049.1 | 4.86× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,993.0 | 1,026.3 | 4.86× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,515.5 | 927.5 | 4.87× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,081.2 | 40,018.5 | 4.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 400.0 | 4.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 8,057.1 | 1,652.4 | 4.88× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,159.7 | 5,155.0 | 4.88× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 205,877.0 | 42,170.5 | 4.88× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,831.6 | 989.5 | 4.88× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 473.8 | 97.0 | 4.88× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,730.0 | 354.0 | 4.89× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,487.5 | 3,987.5 | 4.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,268.7 | 42,578.0 | 4.89× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 730,580.0 | 149,300.0 | 4.89× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,762.5 | 4,037.5 | 4.89× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,829.8 | 986.0 | 4.90× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,840.3 | 987.7 | 4.90× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,487.2 | 42,319.0 | 4.90× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,718.8 | 2,185.0 | 4.91× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,014.3 | 614.3 | 4.91× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,575.0 | 3,987.5 | 4.91× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 8,090.5 | 1,647.6 | 4.91× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,302.2 | 468.7 | 4.91× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,040.2 | 39,594.5 | 4.93× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 738,140.0 | 149,800.0 | 4.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,650.0 | 3,987.5 | 4.93× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,842.1 | 982.5 | 4.93× faster |
| integer operator.matmul | 3 elements, int64 | 506.9 | 102.9 | 4.93× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,028.6 | 614.3 | 4.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 209,881.0 | 42,552.8 | 4.93× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 104,005.5 | 21,078.2 | 4.93× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,733.3 | 9,033.3 | 4.95× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,400,660.0 | 888,300.0 | 4.95× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,144.5 | 42,413.0 | 4.95× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 209,541.5 | 42,270.3 | 4.96× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,686.0 | 943.9 | 4.96× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,700.0 | 9,000.1 | 4.97× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,619.5 | 930.0 | 4.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 57,166.7 | 11,500.0 | 4.97× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,689.5 | 942.1 | 4.98× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,653.2 | 39,903.5 | 4.98× faster |
| Output reuse: stack | 512 × 3, float64 | 4,425.5 | 887.7 | 4.99× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,994.7 | 1,000.0 | 4.99× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 781,700.0 | 156,500.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,499.9 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,499.9 | 300.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.1 | 300.1 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 300.1 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,499.9 | 499.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 299.9 | 5.00× faster |
| integer divide | 3 elements, int64 | 565.1 | 112.9 | 5.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.6 | 11,300.0 | 5.02× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 377,340.0 | 75,100.0 | 5.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 57,000.0 | 11,333.3 | 5.03× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,800.0 | 11,266.7 | 5.04× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,303.2 | 36,919.8 | 5.05× faster |
| indices | 32 × 32 | 2,440.3 | 483.5 | 5.05× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 214,196.2 | 42,367.0 | 5.06× faster |
| minimum: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 86,300.0 | 17,060.0 | 5.06× faster |
| vstack | 3 elements | 1,348.8 | 266.5 | 5.06× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,700.0 | 11,200.0 | 5.06× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 11,166.6 | 5.07× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,225.0 | 1,425.0 | 5.07× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,633.3 | 11,166.6 | 5.07× faster |
| array | 1,024 elements | 20,979.0 | 4,134.7 | 5.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,600.0 | 1,495.2 | 5.08× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 1,440.0 | 5.08× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,127.2 | 38,188.8 | 5.08× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,407.3 | 36,808.8 | 5.09× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,704.5 | 2,102.0 | 5.09× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,008.3 | 983.3 | 5.09× faster |
| integer true divide | 3 elements, int64 | 574.1 | 112.5 | 5.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,213.8 | 38,464.0 | 5.10× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,750.0 | 1,320.0 | 5.11× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,225.0 | 1,412.5 | 5.12× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,549,160.0 | 302,680.0 | 5.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,614.3 | 1,485.7 | 5.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,595.2 | 1,480.9 | 5.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 310.0 | 5.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,600.0 | 1,481.0 | 5.13× faster |
| argmin | 1,024 elements | 1,224.5 | 238.5 | 5.13× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 196,178.0 | 38,135.0 | 5.14× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 187,987.7 | 36,523.5 | 5.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,765.6 | 537.1 | 5.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 3,099.9 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.1 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.1 | 600.0 | 5.17× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,563.2 | 302.5 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 299.9 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 299.9 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 299.9 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.1 | 299.9 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.1 | 299.9 | 5.17× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 219,609.5 | 42,486.2 | 5.17× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,000.0 | 966.7 | 5.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,769.5 | 534.8 | 5.18× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,715.0 | 910.0 | 5.18× faster |
| stack | 1,024 elements | 1,965.5 | 379.2 | 5.18× faster |
| Array method: mean | 1,024 elements | 1,624.7 | 313.3 | 5.19× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,681.5 | 38,112.8 | 5.19× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 199,437.8 | 38,447.0 | 5.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,434.3 | 35,276.5 | 5.20× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,154.6 | 990.9 | 5.20× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 269,256.8 | 51,761.0 | 5.20× faster |
| sum | 1,024 elements | 1,127.8 | 216.6 | 5.21× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 315.0 | 5.21× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 390,800.0 | 75,020.0 | 5.21× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,636,760.0 | 889,840.0 | 5.21× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,159.5 | 798.0 | 5.21× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,922.2 | 38,143.2 | 5.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 370.0 | 5.22× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 184,116.7 | 35,267.2 | 5.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,744.9 | 525.8 | 5.22× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 201,430.2 | 38,551.3 | 5.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,758.2 | 527.3 | 5.23× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 202,200.5 | 38,603.3 | 5.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,124.5 | 35,489.3 | 5.24× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 191,404.5 | 36,476.3 | 5.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,493.0 | 664.0 | 5.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,950.0 | 370.0 | 5.27× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,127.3 | 972.7 | 5.27× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 399,340.0 | 75,760.0 | 5.27× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,089,900.0 | 585,180.0 | 5.28× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 184,960.0 | 34,980.0 | 5.29× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,545.0 | 292.0 | 5.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 2,399.9 | 5.29× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,761.7 | 35,213.3 | 5.30× faster |
| operator.matmul | 3 elements | 519.5 | 97.8 | 5.31× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,353.7 | 35,406.5 | 5.32× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,085.0 | 35,155.0 | 5.32× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 374,068.0 | 70,272.0 | 5.32× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,582.5 | 1,235.5 | 5.33× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,126,280.0 | 586,700.0 | 5.33× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,220.0 | 2,480.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.1 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.1 | 2,400.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,599.9 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 299.9 | 5.34× faster |
| clip | 3 elements | 1,230.7 | 230.5 | 5.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,668.4 | 312.3 | 5.34× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 185,640.0 | 34,680.0 | 5.35× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 18,137.5 | 3,372.5 | 5.38× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,614.5 | 2,716.5 | 5.38× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,566.0 | 291.0 | 5.38× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,354.5 | 806.0 | 5.40× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,861,840.0 | 713,820.0 | 5.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,743.7 | 507.0 | 5.41× faster |
| zeros like: dtype=int | 512 elements | 920.0 | 170.0 | 5.41× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,716.0 | 501.6 | 5.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,718.7 | 502.0 | 5.42× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,370.0 | 803.5 | 5.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.8 | 206.0 | 5.44× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,979.2 | 6,796.7 | 5.44× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 881,900.0 | 162,020.0 | 5.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,175.2 | 35,266.7 | 5.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,450.0 | 1,000.0 | 5.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 550.1 | 5.45× faster |
| Output reuse: clip | 8 × 3, float64 | 1,254.2 | 229.8 | 5.46× faster |
| zeros like | 1,024 elements | 907.1 | 166.0 | 5.47× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,914.7 | 35,278.5 | 5.47× faster |
| zeros like: dtype=float | 512 elements | 930.0 | 170.0 | 5.47× faster |
| fromiter | 1,024 elements | 14,391.8 | 2,628.5 | 5.48× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 230.0 | 5.48× faster |
| matmul | 3 elements | 505.4 | 92.2 | 5.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,913,040.0 | 713,580.0 | 5.48× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,611.7 | 657.8 | 5.49× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,697.0 | 309.0 | 5.49× faster |
| zeros like: dtype=bool | 8 elements | 770.0 | 140.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.2 | 1,000.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 299.9 | 5.50× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,362.5 | 5,150.0 | 5.51× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,716.0 | 311.0 | 5.52× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,632.8 | 658.2 | 5.52× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,366.7 | 971.9 | 5.52× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,250.0 | 5,112.5 | 5.53× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,935,500.0 | 892,800.0 | 5.53× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 20,609.1 | 3,709.1 | 5.56× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,730.0 | 311.0 | 5.56× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,734.0 | 311.0 | 5.58× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,901.8 | 878.9 | 5.58× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,977.5 | 354.5 | 5.58× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,505.0 | 2,600.0 | 5.58× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 422,300.0 | 75,600.0 | 5.59× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 88,440.0 | 15,820.0 | 5.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,961.5 | 707.3 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,472.2 | 262.5 | 5.61× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,933.3 | 878.9 | 5.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,500.0 | 2,400.0 | 5.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,252.7 | 222.7 | 5.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,491.0 | 264.7 | 5.63× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,914.0 | 871.9 | 5.64× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,894,960.0 | 690,800.0 | 5.64× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,519.2 | 622.8 | 5.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,300.0 | 2,350.0 | 5.66× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 125,733.4 | 22,200.0 | 5.66× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,274.6 | 225.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,699.9 | 299.9 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,699.9 | 299.9 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 299.9 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,699.9 | 299.9 | 5.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,893.0 | 863.2 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 299.9 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.1 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.1 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.1 | 299.9 | 5.67× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,640.0 | 2,050.0 | 5.68× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,027,340.0 | 356,680.0 | 5.68× faster |
| integer operator.true divide | 3 elements, int64 | 578.3 | 101.6 | 5.69× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 408,764.5 | 71,686.0 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 770.0 | 135.0 | 5.70× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,363.2 | 938.6 | 5.71× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,384.8 | 766.5 | 5.72× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,675.0 | 2,040.0 | 5.72× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 165,402.3 | 28,896.7 | 5.72× faster |
| unique: return index | 8 elements | 2,870.0 | 500.0 | 5.74× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,035.0 | 180.0 | 5.75× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,624.5 | 456.2 | 5.75× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,694.0 | 294.0 | 5.76× faster |
| broadcast shapes | 3 elements | 842.8 | 146.3 | 5.76× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,155.0 | 3,670.0 | 5.76× faster |
| Arguments: unique options | 512 elements | 20,945.0 | 3,630.0 | 5.77× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,586.0 | 274.0 | 5.79× faster |
| argwhere | 1,024 elements | 4,020.2 | 693.9 | 5.79× faster |
| tile | 1,024 elements | 2,126.0 | 365.5 | 5.82× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,860.0 | 662.8 | 5.82× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,744.0 | 299.2 | 5.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 1,800.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.1 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.1 | 299.9 | 5.84× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,642.3 | 623.5 | 5.84× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,147.0 | 1,052.0 | 5.84× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,334.7 | 228.0 | 5.85× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,727.0 | 295.0 | 5.85× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,581.0 | 270.0 | 5.86× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,743.8 | 297.7 | 5.86× faster |
| broadcast shapes | 1,024 elements | 852.8 | 145.5 | 5.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,275.0 | 3,287.5 | 5.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,275.0 | 3,287.5 | 5.86× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,649.3 | 622.0 | 5.87× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 283,860.7 | 48,328.2 | 5.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,275.0 | 3,275.0 | 5.89× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,300.0 | 3,275.0 | 5.89× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,747.0 | 296.0 | 5.90× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 917,500.0 | 155,120.0 | 5.91× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,276,040.0 | 891,620.0 | 5.92× faster |
| ones like | 3 elements | 813.8 | 137.5 | 5.92× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,740.0 | 294.0 | 5.92× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,902.0 | 659.0 | 5.92× faster |
| zeros like: dtype=int | 8 elements | 770.0 | 130.0 | 5.92× faster |
| radians | 1,024 elements | 1,213.4 | 204.5 | 5.93× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,712.5 | 288.3 | 5.94× faster |
| amax | 1,024 elements | 1,011.3 | 169.6 | 5.96× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,281.3 | 214.8 | 5.96× faster |
| deg2rad | 1,024 elements | 1,220.5 | 204.6 | 5.97× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 305.0 | 5.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,720.3 | 288.3 | 5.97× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 977,280.0 | 163,760.0 | 5.97× faster |
| rad2deg | 1,024 elements | 1,215.4 | 203.3 | 5.98× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,833.0 | 6,328.5 | 5.98× faster |
| amin | 1,024 elements | 1,019.5 | 170.1 | 5.99× faster |
| in-place multiply | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place left shift | 3 elements | 600.0 | 100.1 | 5.99× faster |
| in-place right shift | 3 elements | 600.0 | 100.1 | 5.99× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,961.5 | 660.8 | 6.00× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,966,800.0 | 494,700.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,725.0 | 287.5 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 140.0 | 6.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,860.0 | 310.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.2 | 849.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 249.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,499.9 | 249.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,499.9 | 249.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.1 | 249.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,799.9 | 299.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 299.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 299.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 299.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 299.9 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 299.9 | 6.00× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,085.5 | 12,173.5 | 6.00× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,970.0 | 2,160.0 | 6.00× faster |
| Arguments: allclose atol | 512 × 3, float64 | 12,970.0 | 2,160.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,268.4 | 210.9 | 6.01× faster |
| degrees | 1,024 elements | 1,224.9 | 203.4 | 6.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,366.6 | 9,333.3 | 6.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,264.1 | 208.6 | 6.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,366.7 | 9,300.0 | 6.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 300.0 | 6.07× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,645.3 | 26,621.2 | 6.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,366.7 | 9,266.7 | 6.08× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 813.3 | 133.5 | 6.09× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 356,566.7 | 58,466.6 | 6.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,499.9 | 900.0 | 6.11× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 933,820.0 | 152,620.0 | 6.12× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,560,633.3 | 254,800.0 | 6.12× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 304,934.3 | 49,701.3 | 6.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,466.7 | 9,200.0 | 6.14× faster |
| isneginf | 1,024 elements | 1,312.0 | 213.5 | 6.15× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,058,280.0 | 496,760.0 | 6.16× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,458.5 | 2,672.8 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 299.9 | 6.17× faster |
| outer | 3 elements | 1,205.5 | 195.3 | 6.17× faster |
| Arguments: flip axis | 8 × 3, float64 | 989.0 | 160.0 | 6.18× faster |
| broadcast to | 1,024 elements | 1,520.7 | 246.0 | 6.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.1 | 500.1 | 6.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.1 | 500.1 | 6.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.1 | 499.9 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.1 | 249.9 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.1 | 249.9 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,265.2 | 203.9 | 6.20× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,654,680.0 | 588,860.0 | 6.21× faster |
| expand dims | 1,024 elements | 1,056.7 | 170.3 | 6.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 900.1 | 6.22× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,035.8 | 487.5 | 6.23× faster |
| hstack | 3 elements | 983.7 | 157.8 | 6.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,599.8 | 1,699.9 | 6.24× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,425.0 | 870.0 | 6.24× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,495.0 | 880.0 | 6.24× faster |
| all | 1,024 elements | 1,618.0 | 258.9 | 6.25× faster |
| ones | 3 elements | 590.4 | 94.2 | 6.27× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,932.7 | 624.5 | 6.30× faster |
| Array method: all | 3 elements | 686.4 | 108.9 | 6.30× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 913,300.0 | 144,620.0 | 6.32× faster |
| linspace: dtype=int64 | 512 samples | 4,240.0 | 670.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,899.9 | 300.1 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.1 | 300.1 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.1 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 299.9 | 6.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,899.9 | 299.9 | 6.34× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,970.0 | 626.5 | 6.34× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,960.5 | 625.0 | 6.34× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,321.9 | 366.4 | 6.34× faster |
| broadcast to | 3 elements | 1,526.5 | 240.7 | 6.34× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,150.0 | 4,910.0 | 6.34× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,267,220.0 | 356,900.0 | 6.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,799.8 | 1,699.9 | 6.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,984.6 | 469.2 | 6.36× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,883.7 | 6,427.3 | 6.36× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 874,960.0 | 137,480.0 | 6.36× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,718.2 | 3,409.1 | 6.37× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 294,600.0 | 46,233.3 | 6.37× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,569.3 | 16,096.3 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,099.9 | 800.0 | 6.37× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,937.5 | 16,126.5 | 6.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.1 | 2,000.0 | 6.40× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,818,120.0 | 596,560.0 | 6.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,599.9 | 249.9 | 6.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 499.9 | 6.40× faster |
| isneginf | 3 elements | 934.0 | 145.8 | 6.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.1 | 1,699.9 | 6.41× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,039.0 | 12,160.5 | 6.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,989.2 | 464.6 | 6.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 2,000.0 | 6.45× faster |
| integer divide | 1,024 elements, int64 | 1,725.3 | 266.9 | 6.47× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,319.0 | 204.0 | 6.47× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 537,882.0 | 83,132.0 | 6.47× faster |
| integer true divide | 1,024 elements, int64 | 1,728.1 | 267.0 | 6.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.2 | 849.9 | 6.47× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,324,560.0 | 358,940.0 | 6.48× faster |
| meshgrid | two 3-element vectors | 6,621.0 | 1,021.7 | 6.48× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 135,111.3 | 20,824.0 | 6.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.1 | 200.0 | 6.50× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 916,860.0 | 141,040.0 | 6.50× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,691.0 | 6,257.5 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,381.2 | 211.7 | 6.52× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,968.5 | 761.0 | 6.53× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,966.5 | 760.5 | 6.53× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,302.5 | 658.5 | 6.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.1 | 1,499.9 | 6.53× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,918,500.0 | 293,360.0 | 6.54× faster |
| cross | 1,024 × 3 | 16,657.0 | 2,546.5 | 6.54× faster |
| Output reuse: stack | 8 × 3, float64 | 1,572.8 | 239.7 | 6.56× faster |
| random.uniform | 3 elements | 1,200.0 | 182.5 | 6.58× faster |
| cumsum | 3 elements | 883.3 | 134.3 | 6.58× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,320.5 | 656.0 | 6.59× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,330.0 | 505.0 | 6.59× faster |
| Array method: any | 1,024 elements | 1,251.2 | 189.0 | 6.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,204.7 | 332.8 | 6.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,404.3 | 211.7 | 6.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,825.0 | 4,180.0 | 6.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 300.1 | 6.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 300.1 | 6.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 1,499.9 | 6.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,405.1 | 210.2 | 6.69× faster |
| diagflat | 32 elements | 2,774.0 | 414.7 | 6.69× faster |
| Arguments: split axis | 512 × 3, float64 | 3,880.0 | 580.0 | 6.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 2,000.0 | 6.70× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 91,700.0 | 13,660.0 | 6.71× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,017.0 | 15,296.2 | 6.73× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,990.0 | 740.0 | 6.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,699.9 | 400.0 | 6.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.1 | 2,000.0 | 6.75× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,657.2 | 15,206.5 | 6.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,119.8 | 165.8 | 6.76× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,651.8 | 15,190.3 | 6.76× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 912.0 | 134.8 | 6.77× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,741.6 | 256.3 | 6.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,199.8 | 1,499.9 | 6.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.1 | 1,499.9 | 6.80× faster |
| linspace: dtype=bool | 512 samples | 3,955.0 | 580.0 | 6.82× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,098.5 | 15,113.3 | 6.82× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 553,886.0 | 81,192.0 | 6.82× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,092.2 | 160.0 | 6.83× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,724.5 | 252.5 | 6.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,428.6 | 647.6 | 6.84× faster |
| dot | 3 elements | 405.8 | 59.3 | 6.84× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,387.5 | 641.3 | 6.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,550.0 | 4,170.0 | 6.85× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 440,678.8 | 64,242.0 | 6.86× faster |
| 3D vector dot product | pre-existing rows | 407.4 | 59.3 | 6.87× faster |
| 2D vector dot product | pre-existing rows | 406.7 | 59.2 | 6.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,499.9 | 800.0 | 6.87× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,376.8 | 636.5 | 6.88× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,541.5 | 659.3 | 6.89× faster |
| fabs | 1,024 elements | 1,560.0 | 226.2 | 6.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,612.0 | 233.5 | 6.90× faster |
| expand dims | 3 elements | 1,059.8 | 153.5 | 6.90× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,041,500.0 | 150,520.0 | 6.92× faster |
| Output reuse: radians | 512 × 3, float64 | 1,614.0 | 233.0 | 6.93× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,040,400.0 | 293,840.0 | 6.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,438.1 | 638.1 | 6.96× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 286,359.2 | 41,167.3 | 6.96× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,965.0 | 570.0 | 6.96× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 430.0 | 6.98× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,592.8 | 228.0 | 6.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,099.9 | 300.1 | 7.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,099.9 | 300.1 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 477,444.0 | 68,198.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,321.9 | 329.7 | 7.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,695.0 | 240.0 | 7.06× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,680.0 | 33,040.0 | 7.07× faster |
| prod | 3 elements | 941.7 | 133.0 | 7.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,335.9 | 329.7 | 7.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 220.0 | 7.09× faster |
| determinant | 3 × 3 | 1,462.8 | 205.7 | 7.11× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 232,860.0 | 32,720.0 | 7.12× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 84,420.0 | 11,860.0 | 7.12× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 84,080.0 | 11,780.0 | 7.14× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 233,600.0 | 32,700.0 | 7.14× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,960.0 | 32,520.0 | 7.16× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,077,960.0 | 150,420.0 | 7.17× faster |
| Array method: mean | 3 elements | 1,399.5 | 195.0 | 7.18× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,096.7 | 6,132.2 | 7.19× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,602.0 | 639.8 | 7.19× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 500.1 | 7.20× faster |
| linalg.det | 3 × 3 | 1,482.1 | 205.9 | 7.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 249.9 | 7.20× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,626.0 | 225.5 | 7.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,364.2 | 882.0 | 7.22× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,953.8 | 270.8 | 7.22× faster |
| mean | 1,024 elements | 1,872.2 | 259.2 | 7.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 2,200.0 | 7.23× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,607,833.3 | 221,600.0 | 7.26× faster |
| split | 1,024 elements | 4,399.2 | 606.2 | 7.26× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,913.0 | 400.7 | 7.27× faster |
| nanmin | 1,024 elements, finite/NaN | 1,848.2 | 254.0 | 7.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 320.0 | 7.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 2,100.1 | 7.29× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,485.2 | 203.3 | 7.31× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,900.0 | 260.0 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 300.1 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.1 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 300.1 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 300.1 | 7.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,399.9 | 2,100.1 | 7.33× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 87,000.0 | 11,860.0 | 7.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.1 | 2,150.1 | 7.35× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,293.7 | 854.5 | 7.37× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,978.3 | 268.5 | 7.37× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 107,781.3 | 14,619.0 | 7.37× faster |
| nanmax | 1,024 elements, finite/NaN | 1,881.3 | 253.5 | 7.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.1 | 2,099.9 | 7.43× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 15,798.0 | 2,124.0 | 7.44× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,793.5 | 2,122.5 | 7.44× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,381.5 | 856.7 | 7.45× faster |
| Arguments: split axis | 8 × 3, float64 | 3,855.0 | 517.3 | 7.45× faster |
| 3D vector squared length | pre-existing rows | 438.9 | 58.8 | 7.46× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,900,860.0 | 254,460.0 | 7.47× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,121,280.0 | 150,020.0 | 7.47× faster |
| Output reuse: sum | 8 × 3, float64 | 1,169.7 | 156.5 | 7.47× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,720.0 | 1,700.0 | 7.48× faster |
| isclose | 1,024 elements | 10,815.0 | 1,443.5 | 7.49× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 398,433.3 | 53,133.3 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 200.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,250.0 | 300.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.1 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.1 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.1 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.1 | 200.0 | 7.50× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 465,433.3 | 62,033.4 | 7.50× faster |
| squared length | 3 elements | 441.7 | 58.8 | 7.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,170.7 | 155.5 | 7.53× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,480.0 | 460.0 | 7.57× faster |
| Output reuse: amax | 8 × 3, float64 | 1,259.0 | 166.0 | 7.58× faster |
| linspace: dtype=int64 | 8 samples | 3,420.0 | 450.0 | 7.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,465.0 | 1,640.0 | 7.60× faster |
| Output reuse: any | 8 × 3, float64 | 1,176.2 | 154.8 | 7.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,899.9 | 249.9 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 499.9 | 7.60× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,104,780.0 | 145,160.0 | 7.61× faster |
| 2D vector squared length | pre-existing rows | 442.9 | 58.1 | 7.62× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,890.0 | 510.0 | 7.63× faster |
| Output reuse: amin | 8 × 3, float64 | 1,262.5 | 165.2 | 7.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,465.0 | 1,630.0 | 7.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 2,100.0 | 7.67× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 117,643.0 | 15,330.3 | 7.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,791.0 | 881.3 | 7.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.1 | 200.0 | 7.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,490.0 | 320.0 | 7.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.1 | 2,000.0 | 7.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 1,950.1 | 7.85× faster |
| allclose | 1,024 elements | 12,109.5 | 1,542.3 | 7.85× faster |
| indices | 2 × 2 | 1,618.5 | 206.0 | 7.86× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.2 | 699.9 | 7.86× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,874.8 | 238.5 | 7.86× faster |
| array split | 1,024 elements | 4,196.3 | 531.5 | 7.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,799.9 | 2,000.0 | 7.90× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,875.0 | 870.0 | 7.90× faster |
| zeros like | 3 elements | 711.5 | 89.9 | 7.91× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,000.0 | 3,410.0 | 7.92× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,695.0 | 3,360.0 | 7.94× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 210.0 | 7.95× faster |
| stack | 3 elements | 1,376.0 | 172.7 | 7.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 335.0 | 7.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,199.9 | 400.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| isposinf | 1,024 elements | 1,681.3 | 209.7 | 8.02× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,882,800.0 | 359,420.0 | 8.02× faster |
| diagflat | 3 elements | 2,495.0 | 311.0 | 8.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 1,900.1 | 8.05× faster |
| split | 3 elements | 3,847.0 | 477.7 | 8.05× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,914.2 | 857.0 | 8.07× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 699.9 | 8.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,154.0 | 24,868.7 | 8.09× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,489.0 | 24,783.2 | 8.13× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,659.0 | 203.0 | 8.17× faster |
| isposinf | 3 elements | 1,161.2 | 142.0 | 8.18× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,013,800.0 | 123,820.0 | 8.19× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,406.5 | 2,001.8 | 8.20× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 96,240.0 | 11,740.0 | 8.20× faster |
| cumprod | 3 elements | 843.5 | 102.8 | 8.20× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 192,966.7 | 23,433.4 | 8.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,299.9 | 400.0 | 8.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 1,900.1 | 8.26× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 5,921,440.0 | 716,120.0 | 8.27× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,814.8 | 218.8 | 8.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,665.0 | 320.0 | 8.33× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,110.3 | 253.2 | 8.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,900.0 | 1,900.1 | 8.37× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,709.5 | 204.0 | 8.38× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,534.2 | 658.3 | 8.41× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,142.5 | 135.8 | 8.42× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 208,623.3 | 24,776.5 | 8.42× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,201.3 | 261.0 | 8.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 919.2 | 108.8 | 8.45× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,737.5 | 205.0 | 8.48× faster |
| roll | 1,024 elements | 4,025.5 | 473.5 | 8.50× faster |
| Arguments: interp period | 8 elements | 5,996.5 | 704.5 | 8.51× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 844,900.0 | 99,220.0 | 8.52× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 652,959.8 | 76,669.3 | 8.52× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 407,560.0 | 47,620.0 | 8.56× faster |
| array split | 3 elements | 3,467.2 | 405.0 | 8.56× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,287.8 | 267.0 | 8.57× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,481.8 | 639.2 | 8.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,070.0 | 2,920.0 | 8.59× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,762.5 | 24,942.5 | 8.61× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,324.2 | 153.8 | 8.61× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,784.3 | 207.0 | 8.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,722.5 | 24,740.5 | 8.64× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 11,938.6 | 1,378.9 | 8.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 600.0 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 299.9 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 299.9 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 299.9 | 8.67× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,255.2 | 144.8 | 8.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,855.0 | 2,860.0 | 8.69× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,700.0 | 310.0 | 8.71× faster |
| linspace: dtype=bool | 8 samples | 3,180.0 | 365.0 | 8.71× faster |
| amax | 3 elements | 887.1 | 101.7 | 8.72× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 325.0 | 8.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.1 | 200.0 | 8.75× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,315.0 | 150.3 | 8.75× faster |
| amin | 3 elements | 889.8 | 101.6 | 8.76× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,618.8 | 639.5 | 8.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,655.0 | 3,370.0 | 8.80× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,303.2 | 1,622.7 | 8.81× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 12,224.6 | 1,386.0 | 8.82× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,715.0 | 2,900.0 | 8.87× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,624.0 | 859.7 | 8.87× faster |
| nanmax | 3 elements, finite/NaN | 1,718.7 | 192.8 | 8.92× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 686,712.0 | 76,980.8 | 8.92× faster |
| nanmin | 3 elements, finite/NaN | 1,724.0 | 193.2 | 8.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,470.0 | 2,855.0 | 8.92× faster |
| sum | 3 elements | 914.3 | 102.0 | 8.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,699.9 | 300.1 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,599.8 | 400.0 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,699.9 | 300.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,699.9 | 299.9 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,699.9 | 299.9 | 9.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 3,360.0 | 9.02× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,956.5 | 659.7 | 9.03× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,494.0 | 386.5 | 9.04× faster |
| Output reuse: logical xor | 8 × 3, float64 | 909.2 | 100.5 | 9.05× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 428,500.0 | 47,320.0 | 9.06× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,059.8 | 1,660.2 | 9.07× faster |
| interp.periodic | 3 elements | 5,982.2 | 659.0 | 9.08× faster |
| Output reuse: isneginf | 8 × 3, float64 | 880.8 | 97.0 | 9.08× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 647,733.8 | 71,285.7 | 9.09× faster |
| any | 3 elements | 1,213.5 | 133.5 | 9.09× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 199,466.7 | 21,933.3 | 9.09× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 438,760.0 | 48,200.0 | 9.10× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 652,348.3 | 71,649.0 | 9.10× faster |
| linspace | 1,024 elements | 3,333.7 | 365.2 | 9.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 226,563.3 | 24,795.7 | 9.14× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 428,100.0 | 46,780.0 | 9.15× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 12,568.4 | 1,370.2 | 9.17× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 439,740.0 | 47,840.0 | 9.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,616,280.0 | 718,720.0 | 9.21× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.0 | 699.9 | 9.22× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 229,059.5 | 24,828.5 | 9.23× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 229,412.8 | 24,804.7 | 9.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 229,892.3 | 24,842.5 | 9.25× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,998.8 | 24,915.8 | 9.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,199.8 | 1,100.1 | 9.27× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,982.7 | 860.8 | 9.27× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,066.5 | 222.7 | 9.28× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 232,593.8 | 25,007.7 | 9.30× faster |
| linspace: endpoint=False | 512 samples | 2,995.0 | 320.0 | 9.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.1 | 400.0 | 9.38× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,345.0 | 250.0 | 9.38× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,047.3 | 642.5 | 9.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 350.1 | 9.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 12,014.3 | 1,271.5 | 9.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 549.9 | 9.46× faster |
| tile | 3 elements | 1,738.5 | 182.3 | 9.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 1,100.1 | 9.54× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 30,176.5 | 3,151.5 | 9.58× faster |
| 3D vector squared distance | pre-existing rows | 707.3 | 73.6 | 9.61× faster |
| linspace: retstep=True | 512 samples | 3,180.0 | 330.0 | 9.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,599.8 | 1,099.9 | 9.64× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,976.5 | 205.0 | 9.64× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,860.8 | 399.2 | 9.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 439,836.3 | 45,378.2 | 9.69× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 463,800.0 | 47,780.0 | 9.71× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,145.5 | 118.0 | 9.71× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 30,532.0 | 3,134.2 | 9.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 240,911.5 | 24,729.0 | 9.74× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 243,114.7 | 24,943.0 | 9.75× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 12,000.0 | 1,228.5 | 9.77× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 243,102.5 | 24,885.0 | 9.77× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.0 | 118.3 | 9.79× faster |
| squared distance | 3 elements | 719.5 | 73.4 | 9.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 914.5 | 93.3 | 9.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 241,929.8 | 24,657.3 | 9.81× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 240.0 | 9.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,190.0 | 830.0 | 9.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,355.0 | 3,370.0 | 9.90× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 13,673.7 | 1,378.9 | 9.92× faster |
| 3D vector distance | pre-existing rows | 1,117.4 | 112.5 | 9.94× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,779.2 | 178.7 | 9.95× faster |
| 2D vector squared distance | pre-existing rows | 704.5 | 70.6 | 9.97× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,142.0 | 1,617.0 | 9.98× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,499.9 | 350.1 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,400.0 | 340.0 | 10.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 299.9 | 10.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 299.9 | 10.00× faster |
| argwhere | 3 elements | 1,406.9 | 140.6 | 10.01× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,459.0 | 643.0 | 10.05× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 402,065.5 | 40,007.5 | 10.05× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 401,818.3 | 39,958.7 | 10.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 403,329.0 | 40,034.0 | 10.07× faster |
| nansum | 1,024 elements, finite/NaN | 4,518.5 | 447.2 | 10.10× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,560.0 | 1,340.0 | 10.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.1 | 1,299.9 | 10.15× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,508.5 | 640.5 | 10.16× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 184,266.7 | 18,133.3 | 10.16× faster |
| distance | 3 elements | 1,131.9 | 111.3 | 10.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.1 | 1,000.0 | 10.20× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.1 | 600.0 | 10.25× faster |
| 2D vector distance | pre-existing rows | 1,125.9 | 109.6 | 10.27× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,619.0 | 738.1 | 10.32× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,099.9 | 300.1 | 10.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.1 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.1 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.1 | 300.1 | 10.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 300.0 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.9 | 300.0 | 10.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.1 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,099.9 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.1 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.1 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.1 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.1 | 299.9 | 10.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.1 | 299.9 | 10.34× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.1 | 299.9 | 10.34× faster |
| sum | 16,384 values, packed bool | 5,937.0 | 572.5 | 10.37× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 259,736.7 | 25,035.0 | 10.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 249.9 | 10.40× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,677.5 | 641.0 | 10.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 258,963.0 | 24,783.2 | 10.45× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,600.0 | 723.8 | 10.50× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,753.0 | 642.0 | 10.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,800.1 | 1,300.1 | 10.61× faster |
| linspace: endpoint=False | 8 samples | 2,550.0 | 240.0 | 10.62× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,055.8 | 475.2 | 10.64× faster |
| linspace: dtype=float64 | 512 samples | 3,460.0 | 325.0 | 10.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,199.9 | 300.1 | 10.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 300.1 | 10.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 299.9 | 10.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 299.9 | 10.67× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,343.0 | 219.5 | 10.67× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,349.2 | 5,180.7 | 10.68× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 8,445.4 | 781.8 | 10.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 300.1 | 10.83× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,981.8 | 273.3 | 10.91× faster |
| var | 1,024 elements | 5,825.2 | 531.7 | 10.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 1,200.0 | 11.00× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 441,017.7 | 40,028.5 | 11.02× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 442,174.7 | 40,089.2 | 11.03× faster |
| linspace: retstep=True | 8 samples | 2,760.0 | 250.0 | 11.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 31,433.4 | 2,833.3 | 11.09× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,938.5 | 442.5 | 11.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,091.3 | 97.7 | 11.16× faster |
| Arguments: unique equal nan | 8 elements | 4,761.0 | 425.5 | 11.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 1,200.0 | 11.25× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,819.5 | 250.0 | 11.28× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 270.0 | 11.30× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 412,185.5 | 36,463.3 | 11.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.1 | 11.33× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 30,966.7 | 2,733.4 | 11.33× faster |
| all | 3 elements | 1,109.0 | 97.2 | 11.41× faster |
| random.randint | 3 elements | 2,405.8 | 210.2 | 11.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,599.8 | 400.0 | 11.50× faster |
| linalg.norm | 3 elements | 807.8 | 70.0 | 11.54× faster |
| 3D vector length (norm) | pre-existing rows | 808.8 | 70.1 | 11.54× faster |
| std | 1,024 elements | 6,189.5 | 533.3 | 11.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,650.0 | 400.0 | 11.62× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 100,463.2 | 8,587.7 | 11.70× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 91,233.4 | 7,766.6 | 11.75× faster |
| 2D vector length (norm) | pre-existing rows | 811.0 | 68.6 | 11.82× faster |
| Arguments: size axis | 512 × 3, float64 | 1,420.0 | 120.0 | 11.83× faster |
| roll | 3 elements | 3,690.2 | 311.2 | 11.86× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 91,066.7 | 7,600.0 | 11.98× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 11,550.9 | 963.2 | 11.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 300.1 | 12.00× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,335.0 | 194.5 | 12.01× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 11,445.6 | 952.6 | 12.01× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,431.5 | 2,024.2 | 12.07× faster |
| mean | 3 elements | 1,651.3 | 136.2 | 12.12× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 11,094.7 | 912.3 | 12.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.2 | 500.0 | 12.20× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,894.3 | 236.5 | 12.24× faster |
| linspace: dtype=float64 | 8 samples | 2,960.0 | 240.0 | 12.33× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 11,975.4 | 966.7 | 12.39× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,680.0 | 700.0 | 12.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,099.9 | 249.9 | 12.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,099.9 | 249.9 | 12.40× faster |
| Arguments: size axis | 8 × 3, float64 | 1,382.5 | 110.5 | 12.51× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,105,180.0 | 247,840.0 | 12.53× faster |
| any | 1,024 elements | 1,658.8 | 132.0 | 12.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,299.9 | 500.0 | 12.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,299.9 | 499.9 | 12.60× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 13,614.0 | 1,077.2 | 12.64× faster |
| sum | 128 values, packed bool | 1,284.3 | 101.5 | 12.65× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,417.3 | 111.5 | 12.71× faster |
| unique: return counts | 8 elements | 4,890.0 | 380.0 | 12.87× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,380.0 | 260.0 | 13.00× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 33,416.7 | 2,566.7 | 13.02× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 11,801.8 | 905.3 | 13.04× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 12,103.5 | 921.0 | 13.14× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 254,200.0 | 19,300.0 | 13.17× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 253,560.0 | 19,240.0 | 13.18× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 254,160.0 | 19,260.0 | 13.20× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 329,827.5 | 24,844.5 | 13.28× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 254,380.0 | 19,140.0 | 13.29× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 13,749.1 | 1,026.3 | 13.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.1 | 500.1 | 13.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,699.9 | 499.9 | 13.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.2 | 499.9 | 13.40× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 13,473.7 | 1,003.5 | 13.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.2 | 449.9 | 13.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.1 | 500.1 | 13.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.1 | 499.9 | 13.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.1 | 499.9 | 13.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,099.9 | 300.1 | 13.66× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 21,941.5 | 1,605.5 | 13.67× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,901.7 | 24,761.0 | 13.69× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 10,532.5 | 768.7 | 13.70× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,910.2 | 211.7 | 13.74× faster |
| linspace | 3 elements | 2,632.7 | 190.9 | 13.79× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 30,158.3 | 2,183.3 | 13.81× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 12,412.3 | 891.2 | 13.93× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 30,424.5 | 2,177.5 | 13.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 300.1 | 13.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,299.9 | 449.9 | 14.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,269.8 | 161.0 | 14.10× faster |
| Arguments: unique options | 8 elements | 8,294.8 | 588.0 | 14.11× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 30,619.3 | 2,169.7 | 14.11× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 23,883.2 | 1,682.5 | 14.20× faster |
| normalize | 3 elements | 1,264.3 | 88.1 | 14.35× faster |
| Output reuse: var | 8 × 3, float64 | 5,524.0 | 384.5 | 14.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.1 | 499.9 | 14.40× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 26,847.0 | 1,863.5 | 14.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 499.9 | 14.50× faster |
| 3D vector normalization | pre-existing rows | 1,282.9 | 88.2 | 14.54× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 226,111.5 | 15,538.0 | 14.55× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 47,854.6 | 3,281.8 | 14.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,299.9 | 499.9 | 14.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,299.9 | 499.9 | 14.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.2 | 499.9 | 14.60× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,550.0 | 12,910.0 | 14.60× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 15,370.2 | 1,042.1 | 14.75× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,344.5 | 1,852.2 | 14.76× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,585.8 | 376.8 | 14.83× faster |
| 2D vector normalization | pre-existing rows | 1,284.1 | 85.2 | 15.07× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 15,584.2 | 1,033.3 | 15.08× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,275.0 | 1,275.0 | 15.12× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 373,455.0 | 24,649.7 | 15.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,099.9 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,099.9 | 400.0 | 15.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 16,014.0 | 1,045.6 | 15.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 400.0 | 15.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,199.9 | 400.0 | 15.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,262.5 | 1,237.5 | 15.57× faster |
| Output reuse: std | 8 × 3, float64 | 5,887.8 | 374.5 | 15.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,299.9 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.2 | 400.0 | 15.75× faster |
| Arguments: var correction | 8 × 3, float64 | 5,578.5 | 351.5 | 15.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 400.0 | 15.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 400.0 | 15.87× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 11,214.0 | 693.0 | 16.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,499.9 | 400.0 | 16.25× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 10,480.7 | 643.9 | 16.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,914.7 | 363.0 | 16.29× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,539.2 | 336.5 | 16.46× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,300.0 | 200.0 | 16.50× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 419,296.5 | 25,221.8 | 16.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,699.9 | 400.0 | 16.75× faster |
| unique: axis=0, return counts | 512 × 2 | 135,870.0 | 8,090.0 | 16.79× faster |
| Array protocol: contains | 3 int64 elements | 980.1 | 58.1 | 16.86× faster |
| Arguments: std correction | 8 × 3, float64 | 5,909.7 | 350.5 | 16.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,701.5 | 159.5 | 16.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.1 | 400.0 | 17.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.1 | 400.0 | 17.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.1 | 400.0 | 17.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.1 | 400.0 | 17.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.1 | 400.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 400.0 | 17.12× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 10,957.9 | 636.8 | 17.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,899.9 | 400.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.1 | 400.0 | 17.25× faster |
| nansum | 3 elements, finite/NaN | 2,387.8 | 138.2 | 17.27× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,419.0 | 716.0 | 17.34× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,433.3 | 3,233.3 | 17.45× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,309.3 | 647.0 | 17.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.1 | 400.0 | 17.50× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,863.3 | 335.0 | 17.50× faster |
| unique: axis=0, return index | 512 × 2 | 143,665.0 | 8,110.0 | 17.71× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,366.7 | 3,166.7 | 17.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 400.0 | 17.87× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,495.0 | 8,470.0 | 17.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.2 | 350.1 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,199.9 | 400.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.1 | 400.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 400.0 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.1 | 400.0 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.1 | 400.0 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 400.0 | 18.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 400.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,299.9 | 400.0 | 18.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,299.9 | 400.0 | 18.25× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,085.0 | 655.0 | 18.45× faster |
| coplanar: integer points | 576 elements | 18,970.0 | 1,028.0 | 18.45× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 13,643.9 | 731.6 | 18.65× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,268.7 | 603.8 | 18.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,590.0 | 400.0 | 18.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,699.9 | 349.9 | 19.15× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,916.8 | 199.5 | 19.63× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,324.3 | 2,023.2 | 19.93× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,105.8 | 1,345.5 | 20.15× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 17,910.2 | 881.5 | 20.32× faster |
| random.seed | seed value | 1,447.0 | 70.5 | 20.52× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,700.5 | 1,329.2 | 20.84× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,683.0 | 2,035.5 | 20.97× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,337.3 | 1,284.5 | 21.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 28,155.8 | 1,293.8 | 21.76× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,695.2 | 1,661.5 | 24.49× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,511.0 | 102.2 | 24.56× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,180.0 | 1,260.0 | 25.54× faster |
| var | 3 elements | 4,979.0 | 187.5 | 26.55× faster |
| outer | 1,024 elements | 35,756.0 | 1,345.5 | 26.57× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,462.7 | 384.5 | 27.21× faster |
| allclose | 3 elements | 9,524.0 | 340.7 | 27.95× faster |
| std | 3 elements | 5,300.2 | 188.0 | 28.19× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,466.0 | 330.0 | 28.68× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,580.0 | 1,240.0 | 28.69× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,432.8 | 328.5 | 28.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,660.0 | 3,360.0 | 30.55× faster |
| unique | 3 elements | 4,800.0 | 154.4 | 31.09× faster |
| unique: axis=0, return index | 8 × 2 | 14,315.0 | 460.0 | 31.12× faster |
| unique: axis=0, return counts | 8 × 2 | 16,190.0 | 510.0 | 31.75× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,481.0 | 549.7 | 31.80× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,349.5 | 290.0 | 32.24× faster |
| isclose | 3 elements | 8,417.0 | 258.5 | 32.56× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,110.0 | 600.0 | 33.52× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,279.7 | 239.5 | 34.57× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,289.7 | 239.7 | 34.58× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,920.5 | 892.5 | 35.77× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 66,543.7 | 1,715.2 | 38.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,685.2 | 687.0 | 40.30× faster |
| cross | 3 elements | 9,958.5 | 93.5 | 106.52× faster |
| 3D vector cross product | pre-existing rows | 9,969.5 | 93.4 | 106.75× faster |
| Array protocol: repr | 3 int64 elements | 11,214.5 | 88.8 | 126.25× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,175.5 | 175.5 | 126.36× faster |
| coplanar | 4 points | 12,736.0 | 89.0 | 143.10× faster |
| coplanar | 1,024 points | 790,507.8 | 1,168.2 | 676.66× faster |
| get vector math | Python setting | — | 52.0 | — |
| set vector math | Python setting | — | 46.5 | — |
| vector math | Python setting | — | 798.1 | — |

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

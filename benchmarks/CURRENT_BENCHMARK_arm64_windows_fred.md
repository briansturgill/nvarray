# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-22 06:18 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**8637 benchmark measurements** · **4317 NumPy comparisons**

nvarray faster than NumPy: **3950/4317**
Output reuse at or above 2.0× NumPy: **718/1070**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **3.87× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,866.7 | 62,933.3 | 12.93× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 2,425.0 | 15,112.5 | 6.23× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 711,466.7 | 3,153,733.3 | 4.43× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,100.0 | 9,190.9 | 4.38× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,180.7 | 3,210.2 | 2.72× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,183.0 | 3,193.0 | 2.70× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,193.5 | 3,220.8 | 2.70× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,194.7 | 3,208.0 | 2.69× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,210.5 | 3,227.7 | 2.67× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,208.0 | 3,181.5 | 2.63× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,100.0 | 50,933.3 | 2.53× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,166.7 | 51,000.0 | 2.53× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,500.0 | 51,100.0 | 2.49× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,533.3 | 51,100.0 | 2.49× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,633.3 | 51,066.7 | 2.47× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,666.7 | 51,100.0 | 2.47× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,700.0 | 51,133.3 | 2.47× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,700.0 | 51,133.3 | 2.47× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,766.7 | 51,200.0 | 2.47× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,966.7 | 51,300.0 | 2.45× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 89,266.7 | 214,533.3 | 2.40× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 681,900.0 | 1,618,966.7 | 2.37× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 350,600.0 | 784,066.7 | 2.24× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 748,800.0 | 1,667,033.3 | 2.23× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,123.8 | 6,809.5 | 2.18× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,138.1 | 6,809.5 | 2.17× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,309.5 | 6,809.5 | 2.06× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,338.1 | 6,852.4 | 2.05× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 669,533.3 | 1,358,266.6 | 2.03× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,371.4 | 6,809.5 | 2.02× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,644,266.7 | 3,303,033.3 | 2.01× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 85,766.7 | 171,900.0 | 2.00× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,409.5 | 6,823.8 | 2.00× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,423.8 | 6,800.0 | 1.99× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,766.6 | 116,400.0 | 1.98× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,466.7 | 6,833.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,800.0 | 115,866.7 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,966.7 | 116,500.0 | 1.94× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 60,233.4 | 116,866.7 | 1.94× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 60,966.7 | 116,833.3 | 1.92× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,221.2 | 25,307.8 | 1.91× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 60,866.7 | 116,366.7 | 1.91× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,561.9 | 6,795.2 | 1.91× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,595.2 | 6,814.3 | 1.90× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 61,333.3 | 116,033.3 | 1.89× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 61,666.7 | 115,966.7 | 1.88× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 62,300.0 | 116,666.7 | 1.87× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 63,133.3 | 116,533.3 | 1.85× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,257.1 | 14,928.6 | 1.81× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,257.1 | 14,928.6 | 1.81× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 24,000.0 | 43,200.0 | 1.80× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 1,725.0 | 3,054.2 | 1.77× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 23,900.0 | 41,800.0 | 1.75× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 1,708.3 | 2,987.5 | 1.75× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 23,866.7 | 41,733.3 | 1.75× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 1,737.5 | 3,025.0 | 1.74× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,685.7 | 15,085.7 | 1.74× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,685.7 | 15,057.1 | 1.73× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 339,066.7 | 585,100.0 | 1.73× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 1,741.7 | 2,995.8 | 1.72× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,757.1 | 15,042.9 | 1.72× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,771.4 | 15,057.1 | 1.72× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,800.0 | 15,071.4 | 1.71× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,828.6 | 15,042.9 | 1.70× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 80,900.0 | 136,166.7 | 1.68× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,942.9 | 15,028.6 | 1.68× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,985.7 | 15,028.6 | 1.67× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 9,262.5 | 15,150.0 | 1.64× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 92,300.0 | 148,233.3 | 1.61× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 9,687.5 | 15,175.0 | 1.57× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,500.0 | 62,866.7 | 1.55× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,733.3 | 63,100.0 | 1.55× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,366.7 | 63,200.0 | 1.53× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 79,866.7 | 120,833.3 | 1.51× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 92,133.3 | 139,366.7 | 1.51× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 79,533.4 | 119,766.6 | 1.51× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 42,466.6 | 63,700.0 | 1.50× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,628.1 | 2,442.1 | 1.50× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,651.1 | 12,969.4 | 1.50× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 42,066.6 | 62,600.0 | 1.49× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 79,600.0 | 117,333.3 | 1.47× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 80,100.0 | 117,833.3 | 1.47× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 2,423,866.7 | 3,496,033.3 | 1.44× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 79,533.3 | 114,533.3 | 1.44× slower |
| Temporary arrays: add **NumPy wins** | 35,937 × 3, float64, matrix/matrix | 33,132.5 | 47,388.5 | 1.43× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,054.5 | 12,863.6 | 1.42× slower |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,530.5 | 9,247.0 | 1.42× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,476.0 | 37,458.0 | 1.41× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,566,333.3 | 2,215,366.7 | 1.41× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,562.5 | 14,912.5 | 1.41× slower |
| logical and: int64 / float scalar first **NumPy wins** | 10,000 elements | 6,568.0 | 9,262.8 | 1.41× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,401.0 | 1,974.2 | 1.41× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,033.3 | 11,316.7 | 1.41× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,109.1 | 12,800.0 | 1.41× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,050.0 | 11,308.3 | 1.40× slower |
| logical and: int64 / float scalar **NumPy wins** | 10,000 elements | 6,624.3 | 9,287.5 | 1.40× slower |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,605.5 | 9,252.3 | 1.40× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,675.0 | 14,950.0 | 1.40× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,409.1 | 12,936.4 | 1.37× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 9,136.4 | 12,518.2 | 1.37× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,172.7 | 12,500.0 | 1.36× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 83,233.3 | 113,100.0 | 1.36× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,072.7 | 12,318.2 | 1.36× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 40,633.3 | 55,033.3 | 1.35× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,072.7 | 12,227.3 | 1.35× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,390.9 | 12,600.0 | 1.34× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 4,790.9 | 6,427.3 | 1.34× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 84,000.0 | 112,133.3 | 1.33× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 321,860.0 | 429,620.0 | 1.33× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 650.4 | 862.1 | 1.33× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,381.8 | 12,409.1 | 1.32× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 4,945.5 | 6,500.0 | 1.31× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 9,145.5 | 11,981.8 | 1.31× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,041.7 | 10,508.3 | 1.31× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 40,600.0 | 52,966.6 | 1.30× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,025.0 | 15,662.5 | 1.30× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,172.7 | 11,936.4 | 1.30× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,133.3 | 10,575.0 | 1.30× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,869.0 | 11,498.5 | 1.30× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,025.0 | 10,358.3 | 1.29× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,033.3 | 10,350.0 | 1.29× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,100.0 | 10,366.7 | 1.28× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,409.1 | 12,036.4 | 1.28× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,116.7 | 10,333.3 | 1.27× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,290.9 | 9,263.6 | 1.27× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 650.8 | 826.6 | 1.27× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,318.2 | 9,227.3 | 1.26× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,012.5 | 15,125.0 | 1.26× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 79,900.0 | 99,933.3 | 1.25× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,575.0 | 10,608.3 | 1.24× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,583.3 | 10,600.0 | 1.23× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,075.0 | 14,887.5 | 1.23× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,075.0 | 14,862.5 | 1.23× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,518.2 | 9,209.1 | 1.22× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 48,533.4 | 58,966.7 | 1.21× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,322.0 | 8,890.0 | 1.21× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 82,566.7 | 100,066.7 | 1.21× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,658.3 | 10,408.3 | 1.20× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,666.7 | 10,416.7 | 1.20× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 82,966.6 | 99,400.0 | 1.20× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 1,421,566.7 | 1,700,833.3 | 1.20× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,916.7 | 19,000.0 | 1.19× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 83,200.0 | 99,266.7 | 1.19× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,950.0 | 19,016.7 | 1.19× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,933.3 | 18,966.7 | 1.19× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,966.7 | 18,983.3 | 1.19× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,025.0 | 14,287.5 | 1.19× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,050.0 | 14,287.5 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,100.0 | 14,325.0 | 1.18× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 80,700.0 | 95,466.7 | 1.18× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 386,600.0 | 456,333.4 | 1.18× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,150.0 | 15,512.5 | 1.18× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 80,666.7 | 94,900.0 | 1.18× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,175.0 | 14,312.5 | 1.18× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 186,600.0 | 218,533.3 | 1.17× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 48,233.4 | 56,000.0 | 1.16× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 12,031.5 | 13,925.5 | 1.16× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,950.0 | 23,083.3 | 1.16× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,933.3 | 18,400.0 | 1.15× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,966.7 | 18,433.3 | 1.15× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,916.7 | 18,333.3 | 1.15× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,818.0 | 10,134.8 | 1.15× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,637.5 | 3,031.0 | 1.15× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,950.0 | 18,266.7 | 1.15× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 47,633.3 | 54,133.4 | 1.14× slower |
| argmin: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 190,266.6 | 215,933.3 | 1.13× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 20,516.7 | 23,133.3 | 1.13× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,212.5 | 14,887.5 | 1.13× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,966.7 | 22,483.3 | 1.13× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 41,233.3 | 46,100.0 | 1.12× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 372,833.3 | 416,600.0 | 1.12× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 89,100.0 | 99,500.0 | 1.12× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 85,966.7 | 95,933.4 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,266.7 | 101,733.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,033.4 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,033.3 | 101,400.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,466.6 | 102,933.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,166.7 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,533.3 | 102,933.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,366.7 | 101,566.7 | 1.11× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 6,387.5 | 7,100.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 91,300.0 | 101,466.7 | 1.11× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 38,300.0 | 42,533.3 | 1.11× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 20,283.3 | 22,500.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,800.0 | 102,866.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,266.7 | 102,233.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,766.7 | 101,666.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,833.3 | 101,633.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,766.7 | 101,500.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,733.3 | 102,533.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 92,133.3 | 101,766.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 93,066.6 | 102,766.7 | 1.10× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 86,666.7 | 95,600.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 93,266.6 | 102,833.3 | 1.10× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 4,097 × 64 | 321,066.7 | 353,933.4 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,266.7 | 34,466.7 | 1.10× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,883.3 | 21,916.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 93,133.3 | 102,600.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 92,533.3 | 101,933.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,066.7 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,100.0 | 34,233.3 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 92,700.0 | 101,933.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,200.0 | 34,300.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 92,400.0 | 101,533.3 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,957.2 | 13,128.6 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,971.4 | 13,142.9 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,266.7 | 34,300.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,971.4 | 13,128.6 | 1.10× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,971.4 | 13,128.6 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 92,766.7 | 101,666.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,400.0 | 34,366.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,142.9 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,366.7 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,128.6 | 1.09× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 3,501,666.7 | 3,825,833.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,400.0 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,433.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,466.7 | 34,333.3 | 1.09× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,300.0 | 38,500.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,333.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,333.3 | 1.09× slower |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 371.2 | 404.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,533.3 | 34,300.0 | 1.09× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 41,166.7 | 44,766.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 99,833.3 | 108,400.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,600.0 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,333.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,666.7 | 34,333.3 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,666.7 | 34,333.3 | 1.08× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 20,400.0 | 22,100.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 94,766.7 | 102,600.0 | 1.08× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 6,662.5 | 7,212.5 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,700.0 | 34,300.0 | 1.08× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,225.0 | 14,287.5 | 1.08× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,233.3 | 38,033.4 | 1.08× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,933.3 | 21,516.7 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,328.6 | 13,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,833.3 | 34,333.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 95,000.0 | 102,400.0 | 1.08× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,753.4 | 4,045.4 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,800.0 | 34,266.7 | 1.08× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 20,133.3 | 21,650.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 95,333.4 | 102,466.7 | 1.07× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,233.3 | 43,200.0 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 4,381.0 | 4,695.2 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,385.7 | 4,700.0 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,390.5 | 4,704.8 | 1.07× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 32,366.6 | 34,666.7 | 1.07× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,400.0 | 43,266.6 | 1.07× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 32,600.0 | 34,900.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 97,233.3 | 104,066.7 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,390.5 | 4,695.2 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,390.5 | 4,695.2 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,390.5 | 4,695.2 | 1.07× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 32,266.7 | 34,500.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,400.0 | 13,257.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,400.0 | 13,257.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,414.3 | 13,257.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,442.9 | 13,285.7 | 1.07× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,666.7 | 38,066.6 | 1.07× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 90,020.0 | 95,940.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,457.1 | 13,271.4 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,457.2 | 13,271.4 | 1.07× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,586.0 | 10,206.5 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,457.1 | 13,257.1 | 1.06× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,866.7 | 42,400.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 76.8 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.8 | 1.06× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,592.5 | 10,182.0 | 1.06× slower |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 386.5 | 410.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,485.7 | 13,242.9 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,257.1 | 1.06× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 41,300.0 | 43,800.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,528.6 | 13,271.4 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,542.9 | 13,271.4 | 1.06× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 35,600.0 | 37,600.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,528.6 | 13,228.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,528.6 | 13,228.6 | 1.06× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 91,000.0 | 95,920.0 | 1.05× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 32,700.0 | 34,466.7 | 1.05× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,518.1 | 5,806.2 | 1.05× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 40,533.3 | 42,633.3 | 1.05× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 174,100.0 | 183,033.3 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 98,333.3 | 103,300.0 | 1.05× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,509.0 | 5,787.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,614.3 | 13,242.9 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 98,366.7 | 103,166.7 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,642.9 | 13,257.1 | 1.05× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,737.5 | 14,400.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,685.7 | 13,271.4 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,700.0 | 13,271.4 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,728.6 | 13,300.0 | 1.04× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 40,533.3 | 42,333.3 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,685.7 | 13,242.9 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,790.7 | 7,079.5 | 1.04× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 41,333.3 | 43,066.6 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,700.0 | 13,228.6 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 98,600.0 | 102,633.3 | 1.04× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 46,033.3 | 47,900.0 | 1.04× slower |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 386.0 | 401.3 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,283.3 | 18,983.3 | 1.04× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,323.8 | 5,523.8 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,022.3 | 9,359.8 | 1.04× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 166,033.3 | 172,100.0 | 1.04× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,930.5 | 3,035.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.8 | 79.5 | 1.04× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,328.6 | 5,519.0 | 1.04× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,918.2 | 5,090.9 | 1.04× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,753.2 | 3,884.2 | 1.03× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,533.3 | 41,933.3 | 1.03× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 40,566.7 | 41,933.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.0 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 4,703.0 | 4,851.2 | 1.03× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 91,700.0 | 94,566.6 | 1.03× slower |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 386.5 | 398.5 | 1.03× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,466.7 | 19,033.3 | 1.03× slower |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 370.0 | 381.2 | 1.03× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,833.1 | 6,005.4 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,266.7 | 36,300.0 | 1.03× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 173,200.0 | 178,133.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,914.3 | 13,271.4 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,266.7 | 36,233.3 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,778.7 | 10,044.2 | 1.03× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,454.5 | 9,683.5 | 1.02× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 13,000.0 | 13,314.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,733.3 | 4,847.6 | 1.02× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 31,180.0 | 31,920.0 | 1.02× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 55,533.3 | 56,833.3 | 1.02× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 3,587,300.0 | 3,666,133.3 | 1.02× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 31,180.0 | 31,860.0 | 1.02× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,287.5 | 8,467.2 | 1.02× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 13,014.3 | 13,285.7 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,713.5 | 6,850.8 | 1.02× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 42,066.6 | 42,866.6 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,661.9 | 4,747.6 | 1.02× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,981.8 | 5,072.7 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 36,366.7 | 37,000.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,661.9 | 4,742.9 | 1.02× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 4,825.0 | 4,908.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,657.1 | 4,733.3 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 6,836.4 | 6,947.6 | 1.02× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 201,733.4 | 204,933.3 | 1.02× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,833.3 | 42,466.7 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 6,845.2 | 6,946.5 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,685.7 | 4,752.4 | 1.01× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,233.3 | 35,700.0 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,766.7 | 4,828.6 | 1.01× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 4,854.2 | 4,912.5 | 1.01× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,635,433.3 | 1,652,666.6 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 34,533.3 | 34,866.7 | 1.01× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 4,800.0 | 4,845.8 | 1.01× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 4,097 × 64 | 355,933.3 | 359,233.4 | 1.01× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,361.9 | 5,404.8 | 1.01× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 34,566.7 | 34,800.0 | 1.01× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,250.0 | 18,366.7 | 1.01× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,283.3 | 18,383.3 | 1.01× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,954.5 | 7,981.8 | 1.00× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 3,013.5 | 3,023.0 | 1.00× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 8,045.5 | 8,063.6 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,723.8 | 4,733.3 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,128.2 | 7,136.7 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,733.3 | 4,738.1 | 1.00× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,404.8 | 5,409.5 | 1.00× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,400.0 | 40,433.3 | 1.00× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,185.5 | 8,188.1 | 1.00× slower |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 379.7 | 379.5 | 1.00× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,466.7 | 40,433.3 | 1.00× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,850.0 | 4,845.8 | 1.00× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,423.8 | 5,419.1 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,738.1 | 4,733.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,738.1 | 4,733.3 | 1.00× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,945.5 | 7,936.4 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.2 | 51.1 | 1.00× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,200.0 | 35,100.0 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,833.3 | 4,819.1 | 1.00× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,600.0 | 40,466.7 | 1.00× faster |
| sinh | 1,024 elements | 4,920.0 | 4,898.8 | 1.00× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,088.2 | 10,043.3 | 1.00× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,270.0 | 7,224.5 | 1.01× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,733.3 | 40,466.7 | 1.01× faster |
| Array method: tolist | 3 elements | 100.3 | 99.7 | 1.01× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,861.9 | 4,823.8 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,785.7 | 4,747.6 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,780.9 | 4,742.9 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,022.2 | 6,966.3 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,148.7 | 5,104.2 | 1.01× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 30,266.7 | 30,000.0 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,322.0 | 4,283.8 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,442.5 | 4,401.5 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,478.8 | 4,435.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,137.2 | 6,076.3 | 1.01× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,002.0 | 4,946.0 | 1.01× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,476.2 | 5,409.5 | 1.01× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,165.5 | 7,078.0 | 1.01× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,036.4 | 7,936.4 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 51.8 | 51.1 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,800.0 | 4,733.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,909.5 | 4,838.1 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,800.0 | 4,728.6 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,499.9 | 6,400.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,890.5 | 4,814.3 | 1.02× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,109.1 | 7,981.8 | 1.02× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 934.8 | 917.8 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,189.7 | 3,131.2 | 1.02× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,145.5 | 7,990.9 | 1.02× faster |
| arcsin | 1,024 elements | 4,230.0 | 4,148.0 | 1.02× faster |
| arctan | 1,024 elements | 3,603.3 | 3,532.8 | 1.02× faster |
| log1p | 1,024 elements | 4,862.0 | 4,766.0 | 1.02× faster |
| log | 1,024 elements | 3,142.0 | 3,074.8 | 1.02× faster |
| arctan2 | 1,024 elements | 8,684.5 | 8,496.6 | 1.02× faster |
| log2 | 1,024 elements | 3,131.0 | 3,062.5 | 1.02× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 23,933.3 | 23,400.0 | 1.02× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 45,866.7 | 44,833.3 | 1.02× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,666.7 | 23,133.3 | 1.02× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 175,533.4 | 171,566.7 | 1.02× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 384,666.7 | 375,766.7 | 1.02× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 177,966.7 | 173,800.0 | 1.02× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 499,540.5 | 487,819.0 | 1.02× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 500,016.0 | 488,097.8 | 1.02× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,342.9 | 5,209.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 35,900.0 | 35,000.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,298.0 | 9,057.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.0 | 1.03× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,357.1 | 5,214.3 | 1.03× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,352.4 | 5,209.5 | 1.03× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,812.5 | 4,683.3 | 1.03× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,175.0 | 8,925.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,301.7 | 10,993.7 | 1.03× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 23,733.3 | 23,066.6 | 1.03× faster |
| Array method: reshape | 1,024 elements | 136.8 | 132.7 | 1.03× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 501,430.3 | 486,542.7 | 1.03× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,366.7 | 5,204.8 | 1.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,900.0 | 20,233.3 | 1.03× faster |
| expm1 | 1,024 elements | 2,985.7 | 2,889.2 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.1 | 8,900.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.0 | 1.03× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,534.5 | 4,379.2 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 201.9 | 194.9 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 45,333.3 | 43,733.4 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.2 | 78.3 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 7,899.9 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,484.0 | 4,317.8 | 1.04× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,031.5 | 10,619.0 | 1.04× faster |
| exp | 1,024 elements | 2,308.5 | 2,221.3 | 1.04× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,237.5 | 8,887.5 | 1.04× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,433.3 | 5,223.8 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,928.6 | 4,738.1 | 1.04× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,516.2 | 5,300.6 | 1.04× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,515.5 | 5,297.3 | 1.04× faster |
| Array method: transpose | 3 elements | 175.8 | 168.8 | 1.04× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,045.8 | 4,841.7 | 1.04× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,875.0 | 4,675.0 | 1.04× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,150.0 | 8,762.5 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,938.1 | 4,728.6 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 5,014.3 | 4,795.2 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.1 | 6,500.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 5,057.1 | 4,833.3 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,947.6 | 4,728.6 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,942.9 | 4,723.8 | 1.05× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,200.0 | 8,787.5 | 1.05× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,810.7 | 5,548.4 | 1.05× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,325.0 | 8,900.0 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 455.0 | 434.2 | 1.05× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,087.5 | 4,854.2 | 1.05× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 173.0 | 165.0 | 1.05× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,233.7 | 2,127.7 | 1.05× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,375.0 | 8,925.0 | 1.05× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 28,533.4 | 27,133.3 | 1.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,866.6 | 19,833.3 | 1.05× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,500.0 | 5,223.8 | 1.05× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,133.3 | 44,700.0 | 1.05× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,700.0 | 22,466.7 | 1.05× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,482.1 | 13,720.3 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,000.0 | 1.06× faster |
| sin | 1,024 elements | 4,120.7 | 3,897.2 | 1.06× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,367.5 | 6,962.3 | 1.06× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,100.0 | 8,597.0 | 1.06× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,383.5 | 6,975.0 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 849.9 | 1.06× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 4,064,766.7 | 3,834,466.6 | 1.06× faster |
| cos | 1,024 elements | 2,845.3 | 2,683.7 | 1.06× faster |
| tan | 1,024 elements | 3,714.3 | 3,500.3 | 1.06× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,664.0 | 7,209.0 | 1.06× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,716.7 | 22,300.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,600.0 | 19,366.7 | 1.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 21,333.3 | 20,033.3 | 1.06× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,534.9 | 8,011.8 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 21,733.3 | 20,366.7 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,800.0 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 21,066.7 | 19,700.0 | 1.07× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 530,550.8 | 496,129.5 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 7,900.1 | 1.07× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 45,466.7 | 42,500.0 | 1.07× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 710.7 | 664.3 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,740.0 | 2,560.0 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,114.0 | 5,709.5 | 1.07× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,816.7 | 4,491.7 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,472.5 | 6,959.5 | 1.07× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,487.0 | 6,973.0 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,607.5 | 7,081.5 | 1.07× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,933.3 | 38,100.0 | 1.07× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,233.3 | 42,033.3 | 1.08× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,200.0 | 41,966.7 | 1.08× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,890.9 | 6,390.9 | 1.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,733.3 | 19,200.0 | 1.08× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 187,433.3 | 173,333.3 | 1.08× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,351.7 | 4,009.5 | 1.09× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,419.0 | 5,904.5 | 1.09× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,879.2 | 4,487.5 | 1.09× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,293.8 | 2,107.7 | 1.09× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 435,478.7 | 400,033.5 | 1.09× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,355.8 | 203,844.5 | 1.09× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,350.5 | 9,478.5 | 1.09× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,066.6 | 44,000.0 | 1.09× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,018.2 | 6,418.2 | 1.09× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,708.8 | 2,473.7 | 1.10× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 1,274,033.3 | 1,163,066.6 | 1.10× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 41,200.0 | 37,600.0 | 1.10× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,343.5 | 9,422.0 | 1.10× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 387,500.0 | 352,733.3 | 1.10× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 21,533.3 | 19,600.0 | 1.10× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 24,033.3 | 21,850.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 92.5 | 84.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 91.5 | 83.0 | 1.10× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 40,633.3 | 36,800.0 | 1.10× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,932.0 | 3,554.0 | 1.11× faster |
| Array method: transpose | 1,024 elements | 170.8 | 154.2 | 1.11× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,100.0 | 6,409.1 | 1.11× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,224.4 | 7,420.9 | 1.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,936.4 | 6,254.5 | 1.11× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,735.1 | 2,464.9 | 1.11× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,324.6 | 2,093.8 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,346.2 | 2,110.8 | 1.11× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,936.5 | 3,540.0 | 1.11× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,233.3 | 36,166.7 | 1.11× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,585.9 | 5,006.8 | 1.12× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,223.3 | 92,504.8 | 1.12× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,276.5 | 7,414.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.8 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 39,333.4 | 35,166.7 | 1.12× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,645.8 | 204,205.2 | 1.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,241.3 | 92,202.7 | 1.12× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,524.3 | 7,605.8 | 1.12× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,050.0 | 4,504.2 | 1.12× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,353.0 | 92,149.2 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,363.3 | 44,869.5 | 1.12× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,433.4 | 40,433.3 | 1.12× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,500.0 | 40,466.7 | 1.12× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,172.7 | 6,363.6 | 1.13× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,070.8 | 4,495.8 | 1.13× faster |
| arccos | 1,024 elements | 4,578.6 | 4,059.3 | 1.13× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,307.7 | 2,044.6 | 1.13× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,125.0 | 8,075.0 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,100.0 | 6,281.8 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,166.0 | 48,712.3 | 1.13× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 340.0 | 300.0 | 1.13× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,306.2 | 2,030.8 | 1.14× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,674.3 | 3,234.0 | 1.14× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,827.0 | 2,487.5 | 1.14× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,300.0 | 41,600.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 136.7 | 1.14× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,016.0 | 3,516.5 | 1.14× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,325.0 | 8,162.5 | 1.14× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,340.0 | 2,044.6 | 1.14× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,034.0 | 3,520.5 | 1.15× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,717.3 | 3,237.3 | 1.15× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,897.9 | 2,518.7 | 1.15× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 277,520.0 | 240,920.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 207.8 | 180.3 | 1.15× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,640.0 | 2,290.0 | 1.15× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,233.3 | 34,866.7 | 1.15× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,914.6 | 2,522.9 | 1.16× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,916.7 | 2,522.9 | 1.16× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,922.9 | 2,520.8 | 1.16× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,872.7 | 5,927.3 | 1.16× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 438,193.7 | 377,008.7 | 1.16× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 203,660.0 | 174,960.0 | 1.16× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,856.2 | 2,450.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,532.5 | 9,891.7 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,600.0 | 8,225.0 | 1.17× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,715.0 | 3,180.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.1 | 7,100.1 | 1.17× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,518.5 | 3,005.0 | 1.17× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,968.8 | 2,527.1 | 1.17× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,233.3 | 7,000.9 | 1.18× faster |
| Array method: reshape | 3 elements | 136.5 | 115.9 | 1.18× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,889.6 | 2,452.1 | 1.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,100.1 | 1.18× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,750.0 | 8,237.5 | 1.18× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,857.7 | 1,569.1 | 1.18× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,989.6 | 2,525.0 | 1.18× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 440,620.5 | 371,563.0 | 1.19× faster |
| arange: integer step | 10,000 elements | 2,013.3 | 1,696.3 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,475.0 | 7,962.5 | 1.19× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,310.8 | 1,941.5 | 1.19× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,036.4 | 5,909.1 | 1.19× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,870.1 | 1,570.1 | 1.19× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,906.3 | 2,437.5 | 1.19× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,316.9 | 1,943.1 | 1.19× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,934.5 | 1,621.0 | 1.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 265,541.3 | 222,313.0 | 1.19× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,313.8 | 1,936.9 | 1.19× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,312.3 | 1,935.4 | 1.19× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,939.7 | 1,622.2 | 1.20× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 269,113.0 | 224,985.0 | 1.20× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 245,180.2 | 204,409.2 | 1.20× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,938.6 | 2,449.1 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 599.9 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,551.1 | 7,122.3 | 1.20× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,936.8 | 2,445.6 | 1.20× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,607.7 | 3,002.8 | 1.20× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,952.1 | 2,456.2 | 1.20× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,954.2 | 2,454.2 | 1.20× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,937.5 | 2,439.6 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,587.5 | 7,937.5 | 1.21× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,342.1 | 6,888.7 | 1.21× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,895.0 | 17,240.0 | 1.21× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,356.9 | 1,944.6 | 1.21× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,159.0 | 6,720.2 | 1.21× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,356.9 | 1,936.9 | 1.22× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,422.5 | 2,807.8 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 250,162.5 | 204,411.0 | 1.22× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,066.7 | 41,700.0 | 1.22× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 47,533.3 | 38,766.7 | 1.23× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 51,233.3 | 41,766.7 | 1.23× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,266.7 | 41,766.6 | 1.23× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,022.0 | 1,647.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 98.4 | 80.0 | 1.23× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 351.7 | 286.0 | 1.23× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,300.0 | 41,700.0 | 1.23× faster |
| Array method: ravel | 3 elements | 98.3 | 79.6 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,190.9 | 5,809.1 | 1.24× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,381.0 | 3,528.5 | 1.24× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,300.5 | 8,294.5 | 1.24× faster |
| minimum | 512 × 1, float64 | 441.7 | 354.8 | 1.25× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,290.9 | 5,845.5 | 1.25× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,281.8 | 5,836.4 | 1.25× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,236.4 | 5,790.9 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 399.9 | 1.25× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,854.6 | 1,471.1 | 1.26× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,676.0 | 3,705.5 | 1.26× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,295.0 | 4,190.0 | 1.26× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,683.0 | 3,695.5 | 1.27× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,268.5 | 5,735.8 | 1.27× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 858.2 | 676.7 | 1.27× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,866.0 | 1,469.1 | 1.27× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,871.1 | 1,472.2 | 1.27× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,873.2 | 1,471.1 | 1.27× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,238.5 | 1,758.0 | 1.27× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 417.7 | 327.8 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 249,868.8 | 195,796.7 | 1.28× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 308.0 | 241.2 | 1.28× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,848.5 | 1,447.4 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 100.2 | 78.5 | 1.28× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,547.5 | 2,771.7 | 1.28× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,900.0 | 8,514.0 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,812.7 | 4,537.2 | 1.28× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,855.7 | 1,448.5 | 1.28× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 306.0 | 238.8 | 1.28× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 54,866.7 | 42,800.0 | 1.28× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,858.8 | 1,448.5 | 1.28× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 286,772.5 | 223,344.0 | 1.28× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,860.8 | 1,447.4 | 1.29× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 252,402.0 | 196,305.5 | 1.29× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,192.5 | 39,812.7 | 1.29× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 256,420.0 | 199,400.0 | 1.29× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,918.5 | 8,479.0 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,419.7 | 5,758.0 | 1.29× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,869.1 | 1,448.5 | 1.29× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,868.0 | 1,447.4 | 1.29× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,664.3 | 2,062.7 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,402.5 | 5,723.2 | 1.29× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,429.7 | 39,733.7 | 1.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 294,172.5 | 227,264.2 | 1.29× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,620.0 | 1,250.0 | 1.30× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,840.0 | 21,480.0 | 1.30× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 423.0 | 326.3 | 1.30× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 255,234.0 | 196,775.3 | 1.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,400.0 | 41,933.3 | 1.30× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 299.5 | 230.5 | 1.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 92,600.0 | 70,933.3 | 1.31× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,405.5 | 2,607.5 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,173.5 | 39,154.0 | 1.31× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 340.0 | 260.0 | 1.31× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 387,080.0 | 295,580.0 | 1.31× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 284.7 | 217.2 | 1.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.1 | 6,700.1 | 1.31× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,220.6 | 19,189.3 | 1.31× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 28,420.0 | 21,620.0 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,337.8 | 1,015.5 | 1.32× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 281.2 | 213.3 | 1.32× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 172.5 | 130.3 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,905.8 | 35,405.8 | 1.32× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 311.0 | 234.5 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,385.3 | 1,044.5 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.1 | 1.33× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,906.7 | 1,431.5 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,171.0 | 19,621.5 | 1.33× faster |
| Arguments: empty dtype | 8 × 3, int64 | 171.0 | 128.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,486.3 | 3,355.7 | 1.34× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,817.3 | 4,346.2 | 1.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,627.3 | 6,445.5 | 1.34× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 16,975.8 | 12,677.9 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,822.5 | 4,346.0 | 1.34× faster |
| float64 | scalar 1,024 | 104.5 | 78.0 | 1.34× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 709,160.0 | 529,240.0 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,514.0 | 3,367.0 | 1.34× faster |
| arange: integer step float dtype | 10,000 elements | 3,400.5 | 2,535.7 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 728.3 | 543.0 | 1.34× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,162.5 | 4,587.5 | 1.34× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 898.7 | 668.8 | 1.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,966.7 | 63,133.3 | 1.35× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,931.0 | 1,434.8 | 1.35× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,654.5 | 6,427.3 | 1.35× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,650.7 | 169,801.5 | 1.35× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 84,766.7 | 62,933.3 | 1.35× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 85,133.3 | 63,166.7 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 66,366.7 | 49,233.3 | 1.35× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 84,933.3 | 62,933.3 | 1.35× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,225.0 | 4,612.5 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,629.0 | 7,873.2 | 1.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,800.1 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,547.0 | 3,358.7 | 1.35× faster |
| arange: bool | 1 elements | 183.0 | 135.0 | 1.36× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,800.0 | 6,490.9 | 1.36× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,700.0 | 3,466.7 | 1.36× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 230,116.5 | 169,626.5 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 57,300.0 | 42,166.7 | 1.36× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,827.3 | 6,481.8 | 1.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.1 | 6,750.0 | 1.36× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,839.0 | 4,283.0 | 1.36× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,400.0 | 4,675.0 | 1.37× faster |
| arange: integer step float dtype | 576 elements | 458.5 | 334.8 | 1.37× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 259.0 | 189.0 | 1.37× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 274.5 | 199.7 | 1.37× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,425.0 | 4,675.0 | 1.37× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 66,133.3 | 48,100.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| zeros | 1,024 elements | 231.0 | 167.9 | 1.38× faster |
| Arguments: ones dtype | 512 × 3, int64 | 860.0 | 625.0 | 1.38× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,567.8 | 6,225.0 | 1.38× faster |
| nvarray | 3 elements | 119.3 | 86.5 | 1.38× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 324.2 | 235.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 650.0 | 1.38× faster |
| arange: bool | 2 elements | 187.5 | 135.0 | 1.39× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,558.0 | 3,279.5 | 1.39× faster |
| arange: descending float | 10,000 elements | 3,472.7 | 2,497.3 | 1.39× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 2,086,566.6 | 1,500,333.3 | 1.39× faster |
| arange: fractional step | 10,000 elements | 3,476.0 | 2,495.8 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,426.2 | 147,438.5 | 1.39× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 66,900.0 | 48,000.0 | 1.39× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,933.3 | 3,533.3 | 1.40× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,133.3 | 45,900.0 | 1.40× faster |
| negative | 1,024 elements | 431.0 | 308.3 | 1.40× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,350.0 | 7,400.0 | 1.40× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 71,266.7 | 50,933.3 | 1.40× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,589.0 | 3,275.0 | 1.40× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 422.8 | 301.5 | 1.40× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 327.5 | 233.0 | 1.41× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 263.5 | 187.2 | 1.41× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,595.5 | 3,262.7 | 1.41× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 748,140.0 | 530,940.0 | 1.41× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 319.5 | 226.2 | 1.41× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,004.2 | 2,829.2 | 1.42× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 241.8 | 170.7 | 1.42× faster |
| empty | 3 elements | 120.1 | 84.8 | 1.42× faster |
| iterable | 1,024 elements | 108.5 | 76.5 | 1.42× faster |
| iterable | 3 elements | 109.2 | 77.0 | 1.42× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 220.0 | 155.0 | 1.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: empty dtype | 512 × 3, int64 | 200.0 | 140.0 | 1.43× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,572.0 | 5,992.6 | 1.43× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,029.2 | 2,812.5 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,400.0 | 6,554.6 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,418.2 | 6,563.6 | 1.43× faster |
| zeros | 3 elements | 119.8 | 83.5 | 1.44× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 314.8 | 219.3 | 1.44× faster |
| nvarray | 1,024 elements | 231.0 | 160.9 | 1.44× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,697.2 | 2,571.5 | 1.44× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,518.2 | 6,609.1 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,527.3 | 6,609.1 | 1.44× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,931.0 | 17,272.5 | 1.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 7,700.1 | 1.45× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,333.3 | 51,333.3 | 1.45× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,045.8 | 2,791.7 | 1.45× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 207.5 | 143.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,833.3 | 51,466.7 | 1.45× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,102.0 | 1,444.5 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,354.5 | 9,172.7 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,390.9 | 9,190.9 | 1.46× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,833.3 | 51,333.3 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 13,345.5 | 9,154.6 | 1.46× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,733.3 | 51,233.3 | 1.46× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,825.0 | 7,412.5 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,400.0 | 9,172.7 | 1.46× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,866.7 | 51,233.3 | 1.46× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,070.8 | 2,783.3 | 1.46× faster |
| Arguments: allclose atol | 512 × 3, float64 | 12,770.0 | 8,730.0 | 1.46× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 75,266.7 | 51,366.7 | 1.47× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,033.3 | 30,700.0 | 1.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,956.9 | 2,013.8 | 1.47× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,140.0 | 17,079.5 | 1.47× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,233.4 | 30,666.7 | 1.48× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,780.0 | 158,340.0 | 1.48× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 91,933.3 | 62,100.0 | 1.48× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 85,566.7 | 57,733.3 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,938.5 | 1,981.5 | 1.48× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,623,760.0 | 1,094,940.0 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,936.9 | 1,980.0 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,940.0 | 1,980.0 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,944.6 | 1,983.1 | 1.48× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 2,944.6 | 1,983.1 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,941.5 | 1,980.0 | 1.49× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 810,380.0 | 545,360.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,940.0 | 1,978.5 | 1.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,960.0 | 1,990.8 | 1.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,450.0 | 7,700.1 | 1.49× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,428.3 | 1,632.5 | 1.49× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,545.7 | 5,743.2 | 1.49× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 253,910.5 | 170,629.0 | 1.49× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.5 | 196.5 | 1.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,475.8 | 93,580.0 | 1.49× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,654.5 | 3,118.2 | 1.49× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 44,933.3 | 30,100.0 | 1.49× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,604.0 | 5,755.9 | 1.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,938.5 | 93,583.5 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 2,958.5 | 1,975.4 | 1.50× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,706.2 | 69,177.2 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,964.6 | 1,976.9 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| integer add | 1,024 elements, int64 | 478.8 | 319.1 | 1.50× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,681.8 | 3,118.2 | 1.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,566.7 | 5,038.1 | 1.50× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,670.0 | 68,794.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,561.9 | 5,014.3 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,571.4 | 5,019.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,557.1 | 5,009.5 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,566.7 | 5,014.3 | 1.51× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 87,400.0 | 57,900.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 77,566.7 | 51,366.7 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,581.0 | 5,019.0 | 1.51× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,800.0 | 7,150.0 | 1.51× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,809.1 | 3,181.8 | 1.51× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 78,400.0 | 51,800.0 | 1.51× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,254.5 | 2,810.5 | 1.51× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 726,500.0 | 479,366.7 | 1.52× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,762.5 | 7,087.5 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,972.7 | 6,554.5 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,018.5 | 1,983.1 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,012.3 | 1,978.5 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,009.2 | 1,973.8 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,981.8 | 6,545.5 | 1.52× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,015.4 | 1,976.9 | 1.53× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,854.5 | 3,181.8 | 1.53× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,389.0 | 8,762.5 | 1.53× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,059.7 | 1,348.0 | 1.53× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 78,733.3 | 51,500.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,600.0 | 37,000.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,909.5 | 5,166.7 | 1.53× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,918.2 | 7,781.8 | 1.53× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 11,125.0 | 7,262.5 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,044.6 | 1,986.2 | 1.53× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,554.2 | 2,970.8 | 1.53× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,970.5 | 1,284.8 | 1.53× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,234.0 | 8,626.5 | 1.53× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 12,705.0 | 8,280.0 | 1.53× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,945.5 | 7,781.8 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,300.0 | 36,666.7 | 1.54× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,163.6 | 6,618.2 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,366.7 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,237.5 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,266.7 | 36,633.3 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,266.7 | 36,633.3 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,036.9 | 1,976.9 | 1.54× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,072.7 | 7,854.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,036.9 | 1,975.4 | 1.54× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,725.0 | 6,975.0 | 1.54× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,598.0 | 1,039.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,262.5 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,700.0 | 36,866.7 | 1.54× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,154.5 | 6,600.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,262.5 | 12,512.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,464.6 | 950.8 | 1.54× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,118.2 | 7,863.6 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,287.5 | 12,512.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,287.5 | 12,512.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,914.3 | 5,133.3 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,666.6 | 36,733.3 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,575.0 | 12,687.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,325.0 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,500.0 | 12,637.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,733.3 | 36,766.7 | 1.54× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,009.1 | 7,781.8 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,063.1 | 1,984.6 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,700.0 | 36,733.3 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,700.0 | 36,733.3 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,487.5 | 12,625.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,866.7 | 36,833.3 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,766.7 | 36,766.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,852.4 | 5,085.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,562.5 | 12,662.5 | 1.54× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,073.2 | 1,341.8 | 1.55× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,347.0 | 2,812.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,800.0 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,575.0 | 12,650.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,575.0 | 12,650.0 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,154.5 | 7,854.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,562.5 | 12,637.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,866.7 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,041.5 | 1,964.6 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,575.0 | 12,637.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,800.0 | 36,666.7 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 57,033.3 | 36,800.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,587.5 | 12,637.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 57,000.0 | 36,766.7 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,995.2 | 5,157.1 | 1.55× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,925.0 | 6,400.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,966.7 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,625.0 | 12,650.0 | 1.55× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,615.0 | 5,552.1 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,900.0 | 36,666.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,650.0 | 12,662.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,966.7 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 7,961.9 | 5,128.6 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,600.0 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 57,133.3 | 36,800.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,847.6 | 5,052.4 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,650.0 | 12,650.0 | 1.55× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,420.8 | 2,845.8 | 1.55× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,609.5 | 1,679.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,625.0 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,625.0 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,625.0 | 12,625.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,052.3 | 1,963.1 | 1.55× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 404,420.0 | 260,060.0 | 1.56× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 322.5 | 207.2 | 1.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,614.5 | 1,680.0 | 1.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,900.0 | 1.56× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 269.0 | 172.7 | 1.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 7,800.1 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 57,466.7 | 36,866.7 | 1.56× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,775.3 | 2,420.7 | 1.56× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,812.5 | 6,287.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,909.5 | 5,066.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,895.2 | 5,057.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,060.0 | 1,960.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,895.2 | 5,052.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,047.6 | 5,142.9 | 1.56× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,990.7 | 10,218.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,914.3 | 5,057.1 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,909.5 | 5,052.4 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,957.1 | 5,081.0 | 1.57× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 315.0 | 201.0 | 1.57× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 23,625.0 | 15,075.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,750.0 | 12,600.0 | 1.57× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 23,637.5 | 15,075.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,800.0 | 12,625.0 | 1.57× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,335.0 | 5,311.6 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 57,800.0 | 36,833.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,812.5 | 12,625.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,775.0 | 12,600.0 | 1.57× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,512.5 | 2,875.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,028.6 | 5,114.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,787.5 | 12,600.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,812.5 | 12,612.5 | 1.57× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 396,720.0 | 252,540.0 | 1.57× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 23,625.0 | 15,037.5 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 57,700.0 | 36,700.0 | 1.57× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 10,000.0 | 6,350.0 | 1.57× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,168.5 | 8,988.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,976.2 | 5,052.4 | 1.58× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,100.0 | 6,387.5 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,976.2 | 5,042.9 | 1.58× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,636.8 | 1,664.9 | 1.58× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 300.0 | 189.0 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,914.8 | 16,316.7 | 1.59× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,222.0 | 17,693.5 | 1.60× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,245.0 | 1,403.7 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 799.9 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Arguments: full dtype | 512 × 3, int64 | 880.0 | 550.0 | 1.60× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,520.8 | 2,825.0 | 1.60× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 17,285.5 | 10,798.0 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,176.9 | 1,983.1 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,140.0 | 1,960.0 | 1.60× faster |
| integer floor divide | 3 elements, int64 | 248.1 | 154.8 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,195.2 | 5,114.3 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,263.6 | 5,154.5 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,176.9 | 1,981.5 | 1.60× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,220.4 | 5,125.7 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,104.8 | 5,052.4 | 1.60× faster |
| empty | 1,024 elements | 142.8 | 89.0 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,190.5 | 5,104.8 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,133.3 | 5,061.9 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,163.1 | 1,967.7 | 1.61× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,818.2 | 7,972.7 | 1.61× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,790.9 | 7,954.5 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,218.2 | 5,109.1 | 1.61× faster |
| integer operator.add | 1,024 elements, int64 | 490.9 | 305.1 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,166.2 | 1,967.7 | 1.61× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 280.0 | 174.0 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,136.4 | 5,054.5 | 1.61× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,891.7 | 3,037.5 | 1.61× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,933.2 | 1,200.4 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,167.7 | 1,966.2 | 1.61× faster |
| abs | 1,024 elements | 429.0 | 266.1 | 1.61× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,925.0 | 1,193.4 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,152.4 | 5,052.4 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,161.9 | 5,057.1 | 1.61× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,945.5 | 8,018.2 | 1.61× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,502.5 | 5,265.5 | 1.61× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,930.9 | 1,195.3 | 1.62× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,790.9 | 7,918.2 | 1.62× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,729.0 | 4,163.0 | 1.62× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,318.2 | 5,145.5 | 1.62× faster |
| frombuffer.writable | 3 elements | 168.0 | 103.8 | 1.62× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,063.5 | 4,361.0 | 1.62× faster |
| sqrt | 1,024 elements | 631.8 | 389.9 | 1.62× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,062.5 | 4,358.5 | 1.62× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,937.5 | 1,194.5 | 1.62× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,939.5 | 1,194.5 | 1.62× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,573.0 | 5,279.5 | 1.62× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,587.7 | 1,593.0 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,484.6 | 913.8 | 1.62× faster |
| sinh | 3 elements | 273.0 | 168.0 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 169.0 | 104.0 | 1.63× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,098.0 | 1,289.7 | 1.63× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,420.0 | 7,020.0 | 1.63× faster |
| arange: integer step | 576 elements | 426.0 | 261.7 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,535.4 | 943.1 | 1.63× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 196,240.0 | 120,520.0 | 1.63× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,650.9 | 1,622.8 | 1.63× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 201,000.0 | 123,040.0 | 1.63× faster |
| expm1 | 3 elements | 268.8 | 164.3 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 550.0 | 1.64× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 314,391.0 | 191,853.7 | 1.64× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 359.0 | 219.0 | 1.64× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 400.0 | 244.0 | 1.64× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 313.3 | 191.0 | 1.64× faster |
| absolute | 1,024 elements | 436.7 | 266.2 | 1.64× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,337.1 | 1,423.8 | 1.64× faster |
| logical and: int64 / float scalar first | 576 elements | 1,060.2 | 645.5 | 1.64× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,649.5 | 2,830.0 | 1.64× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,182.5 | 1,328.1 | 1.64× faster |
| logical and: int64 / float scalar | 576 elements | 1,059.2 | 643.7 | 1.65× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 97,966.7 | 59,533.3 | 1.65× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 24,525.0 | 14,887.5 | 1.65× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 491.0 | 298.0 | 1.65× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,895.5 | 2,967.5 | 1.65× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 576 elements | 1,076.0 | 651.8 | 1.65× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,975.0 | 1,196.1 | 1.65× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,473.3 | 1,497.8 | 1.65× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 24,500.0 | 14,812.5 | 1.65× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,676.5 | 2,824.5 | 1.66× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 576 elements | 1,071.3 | 647.0 | 1.66× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,609.1 | 4,590.9 | 1.66× faster |
| frombuffer | 3 elements | 167.0 | 100.7 | 1.66× faster |
| arcsinh | 3 elements | 278.3 | 167.7 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,437.5 | 4,462.5 | 1.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 61,500.0 | 36,900.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 664.5 | 398.4 | 1.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 264,940.0 | 158,860.0 | 1.67× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,181.8 | 7,900.0 | 1.67× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,681.8 | 4,600.0 | 1.67× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,181.8 | 7,890.9 | 1.67× faster |
| frombuffer | 1,024 elements | 167.5 | 100.3 | 1.67× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,231.6 | 1,335.1 | 1.67× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,133.4 | 25,800.0 | 1.67× faster |
| Column-major output: add | 16 × 8, float64, transposed | 362.5 | 216.8 | 1.67× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,337.5 | 1,396.9 | 1.67× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,332.8 | 1,393.7 | 1.67× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 47,133.3 | 28,133.3 | 1.68× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 253.5 | 151.2 | 1.68× faster |
| sin out **Below 2.0×** | 8 elements | 285.0 | 170.0 | 1.68× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,342.6 | 1,396.9 | 1.68× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,197.5 | 4,887.1 | 1.68× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,040.0 | 620.0 | 1.68× faster |
| arctan | 3 elements | 270.3 | 161.0 | 1.68× faster |
| arctan2 | 3 elements | 268.4 | 159.9 | 1.68× faster |
| arcsin | 3 elements | 269.5 | 160.5 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 254.0 | 151.2 | 1.68× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,259.7 | 4,916.1 | 1.68× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,427.3 | 7,990.9 | 1.68× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,335.5 | 1,389.1 | 1.68× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,409.1 | 7,963.6 | 1.68× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.7 | 173.0 | 1.69× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,351.6 | 1,393.8 | 1.69× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,568.0 | 1,521.7 | 1.69× faster |
| ones | 1,024 elements | 723.8 | 428.8 | 1.69× faster |
| log1p | 3 elements | 273.8 | 161.8 | 1.69× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.0 | 170.8 | 1.69× faster |
| exp | 3 elements | 262.3 | 154.5 | 1.70× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 299,920.0 | 176,660.0 | 1.70× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,736.4 | 4,554.5 | 1.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 62,866.7 | 37,000.0 | 1.70× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.8 | 172.7 | 1.70× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 63,866.7 | 37,533.3 | 1.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 63,300.0 | 37,200.0 | 1.70× faster |
| integer remainder | 3 elements, int64 | 250.1 | 146.5 | 1.71× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,467.7 | 860.0 | 1.71× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,800.0 | 4,563.6 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,600.1 | 1.71× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,598.8 | 5,026.1 | 1.71× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,687.7 | 1,570.2 | 1.71× faster |
| 2D vector component-wise division | pre-existing rows | 255.3 | 148.8 | 1.72× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,337.2 | 4,856.6 | 1.72× faster |
| arange: fractional step | 576 elements | 511.2 | 297.8 | 1.72× faster |
| arange: descending float | 576 elements | 511.2 | 297.7 | 1.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,662.5 | 4,462.5 | 1.72× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,821.0 | 2,223.5 | 1.72× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 7,225.0 | 4,200.0 | 1.72× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,687.7 | 1,561.4 | 1.72× faster |
| integer mod | 3 elements, int64 | 251.8 | 146.1 | 1.72× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,297.5 | 4,232.5 | 1.72× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,225.0 | 13,466.5 | 1.72× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,696.5 | 1,563.2 | 1.73× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 848.0 | 490.7 | 1.73× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 3,119.0 | 1,804.8 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,100.1 | 1.73× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,556.6 | 1,478.9 | 1.73× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.8 | 179.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,200.1 | 1.73× faster |
| integer maximum | 1,024 elements, int64 | 520.1 | 299.9 | 1.73× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,845.6 | 1,640.4 | 1.73× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,543.0 | 8,952.5 | 1.74× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,354.5 | 4,236.0 | 1.74× faster |
| log2 | 3 elements | 264.0 | 152.0 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,107.5 | 10,996.5 | 1.74× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,068.0 | 1,189.3 | 1.74× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 95,500.0 | 54,900.0 | 1.74× faster |
| Column-major output: square | 16 × 8, float64, transposed | 329.2 | 189.2 | 1.74× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 270.0 | 1.74× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 77,033.3 | 44,233.4 | 1.74× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,936.8 | 1,684.2 | 1.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,599.9 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,575.4 | 901.5 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 524.0 | 299.8 | 1.75× faster |
| integer operator.power | 3 elements, int64 | 261.4 | 149.4 | 1.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 258,720.0 | 147,920.0 | 1.75× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,510.0 | 6,580.0 | 1.75× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 95,466.7 | 54,566.7 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,285.2 | 734.5 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 94,733.4 | 54,033.3 | 1.75× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 336,180.0 | 191,600.0 | 1.75× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 707.0 | 402.3 | 1.76× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 279,680.0 | 159,080.0 | 1.76× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,033.4 | 54,033.4 | 1.76× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,870.2 | 1,631.6 | 1.76× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 397.8 | 226.0 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 122,453.7 | 69,565.2 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,052.7 | 1,166.0 | 1.76× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 95,133.3 | 53,966.7 | 1.76× faster |
| log10 | 3 elements | 275.2 | 156.0 | 1.76× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,877,600.0 | 1,063,240.0 | 1.77× faster |
| subtract | 1,024 elements | 491.2 | 277.9 | 1.77× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,042.0 | 1,720.0 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,387.5 | 4,175.0 | 1.77× faster |
| log | 3 elements | 263.7 | 149.0 | 1.77× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,809.5 | 11,179.5 | 1.77× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,789.5 | 11,167.0 | 1.77× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,317.0 | 743.0 | 1.77× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,560.0 | 880.0 | 1.77× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,084.8 | 2,865.8 | 1.77× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,062.5 | 2,287.5 | 1.78× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,938.6 | 1,654.4 | 1.78× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 339,526.3 | 191,069.5 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,667.7 | 938.5 | 1.78× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,975.5 | 6,176.3 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 685.9 | 385.9 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 624.8 | 351.5 | 1.78× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 202.8 | 114.0 | 1.78× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,064.8 | 1,160.0 | 1.78× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 398.0 | 223.5 | 1.78× faster |
| add | 1,024 elements | 496.5 | 278.8 | 1.78× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 50,800.0 | 28,500.0 | 1.78× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,087.5 | 2,287.5 | 1.79× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 76,100.0 | 42,566.7 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,549.2 | 866.2 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 976.2 | 545.3 | 1.79× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,087.5 | 2,283.3 | 1.79× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,666.7 | 23,266.6 | 1.79× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,401.5 | 5,247.8 | 1.79× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 506.3 | 282.5 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,550.0 | 4,212.5 | 1.79× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,040.0 | 580.0 | 1.79× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,016.7 | 2,237.5 | 1.80× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 712.5 | 396.1 | 1.80× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 286.5 | 159.3 | 1.80× faster |
| Array method: flatten | 3 elements | 164.1 | 91.2 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,500.1 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| size | 3 elements | 181.0 | 100.5 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,476.9 | 818.5 | 1.80× faster |
| size | 1,024 elements | 180.5 | 100.0 | 1.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 678.5 | 375.8 | 1.81× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,358.8 | 752.5 | 1.81× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,058.3 | 2,245.8 | 1.81× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,689.5 | 1,487.7 | 1.81× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,909.0 | 1,055.7 | 1.81× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,590.0 | 167,200.0 | 1.81× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,675.0 | 7,001.5 | 1.81× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,700.0 | 1,491.2 | 1.81× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 392.5 | 216.7 | 1.81× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 3,123.8 | 1,723.8 | 1.81× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,387.5 | 2,420.8 | 1.81× faster |
| multiply | 1,024 elements | 504.8 | 278.2 | 1.81× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 364.5 | 200.8 | 1.82× faster |
| Array method: astype | 3 elements | 202.4 | 111.2 | 1.82× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,639.8 | 1,999.5 | 1.82× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 288,400.0 | 158,340.0 | 1.82× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,154.2 | 2,279.2 | 1.82× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,536.4 | 7,963.6 | 1.83× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,080,700.0 | 592,040.0 | 1.83× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,833.3 | 2,645.8 | 1.83× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 41,966.7 | 22,966.7 | 1.83× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 76,266.7 | 41,733.3 | 1.83× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,490.9 | 7,918.2 | 1.83× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,924.5 | 2,689.0 | 1.83× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,219.6 | 1,211.7 | 1.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,750.0 | 7,500.1 | 1.83× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,527.3 | 7,918.2 | 1.83× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 313.7 | 171.0 | 1.83× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,536.4 | 7,918.2 | 1.84× faster |
| copysign | 1,024 elements | 724.5 | 394.5 | 1.84× faster |
| Array method: prod | 1,024 elements | 1,711.8 | 931.8 | 1.84× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,854.2 | 2,641.7 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,801.3 | 2,067.2 | 1.84× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,545.4 | 7,900.0 | 1.84× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,740.4 | 1,487.7 | 1.84× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,563.6 | 7,900.0 | 1.84× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,133.3 | 2,241.7 | 1.84× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 402.5 | 218.2 | 1.84× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,485.5 | 2,971.5 | 1.85× faster |
| isinf | 1,024 elements | 435.8 | 236.0 | 1.85× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,983.0 | 2,698.5 | 1.85× faster |
| square | 3 elements | 271.5 | 147.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 727.7 | 393.8 | 1.85× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,837.5 | 5,322.5 | 1.85× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 317.5 | 171.8 | 1.85× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,345.8 | 4,513.3 | 1.85× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,141.7 | 2,237.5 | 1.85× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 836.5 | 451.7 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 406.0 | 219.3 | 1.85× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,261.0 | 7,697.5 | 1.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 274,100.0 | 147,900.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 946.9 | 510.5 | 1.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 273,800.0 | 147,600.0 | 1.86× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,595.5 | 3,015.5 | 1.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 669.9 | 360.9 | 1.86× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,323.4 | 4,482.5 | 1.86× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,269.0 | 3,376.0 | 1.86× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,160.5 | 1,161.7 | 1.86× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,329.2 | 1,787.5 | 1.86× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,348.8 | 4,481.8 | 1.86× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 43,800.0 | 23,500.0 | 1.86× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,142.5 | 1,147.8 | 1.87× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 23,662.5 | 12,675.0 | 1.87× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,762.5 | 12,725.0 | 1.87× faster |
| sin | 3 elements | 237.4 | 127.1 | 1.87× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,379.2 | 1,808.3 | 1.87× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,248.2 | 4,948.5 | 1.87× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 714.8 | 382.3 | 1.87× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 23,737.5 | 12,687.5 | 1.87× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,437.5 | 2,370.8 | 1.87× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,537.5 | 2,958.5 | 1.87× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 319,855.3 | 170,745.3 | 1.87× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,533.3 | 25,366.7 | 1.87× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,161.7 | 1,153.5 | 1.87× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,143.0 | 2,210.5 | 1.87× faster |
| Array method: copy | 3 elements | 165.1 | 88.0 | 1.88× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,225.0 | 4,912.5 | 1.88× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,962.5 | 12,750.0 | 1.88× faster |
| isnan | 1,024 elements | 444.5 | 236.5 | 1.88× faster |
| squared length | 128 values, packed bool | 195.0 | 103.8 | 1.88× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 758.6 | 403.1 | 1.88× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,395.8 | 1,804.2 | 1.88× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,400.0 | 1,804.8 | 1.88× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.2 | 171.0 | 1.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 20,233.3 | 10,733.3 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,499.8 | 794.7 | 1.89× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 717.7 | 380.2 | 1.89× faster |
| arccos | 3 elements | 236.4 | 125.2 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,166.4 | 1,146.9 | 1.89× faster |
| full | 1,024 elements | 688.0 | 364.0 | 1.89× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 718.7 | 380.2 | 1.89× faster |
| cos | 3 elements | 231.1 | 122.3 | 1.89× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,159.0 | 1,141.4 | 1.89× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,287.5 | 1,737.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 397.5 | 210.0 | 1.89× faster |
| logical and | 3 elements | 254.4 | 134.2 | 1.89× faster |
| Array method: flatten | 1,024 elements | 342.6 | 180.7 | 1.90× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,337.5 | 4,925.0 | 1.90× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,437.5 | 1,812.5 | 1.90× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,162.5 | 1,139.8 | 1.90× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,165.6 | 1,141.4 | 1.90× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 719.3 | 379.0 | 1.90× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,015.0 | 1,060.7 | 1.90× faster |
| isfinite | 3 elements | 268.0 | 141.0 | 1.90× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,287.5 | 1,729.2 | 1.90× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,295.8 | 1,733.3 | 1.90× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 281,160.0 | 147,860.0 | 1.90× faster |
| empty like | 3 elements | 214.5 | 112.7 | 1.90× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,261.0 | 662.8 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 722.7 | 379.7 | 1.90× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 330.3 | 173.5 | 1.90× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,783,133.3 | 14,581,800.0 | 1.91× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,437.5 | 4,950.0 | 1.91× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 122,756.5 | 64,309.7 | 1.91× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 93,866.7 | 49,166.7 | 1.91× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,295.8 | 1,725.0 | 1.91× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,462.5 | 4,950.0 | 1.91× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 727.3 | 380.2 | 1.91× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 372.0 | 194.2 | 1.92× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,417.3 | 1,262.0 | 1.92× faster |
| tan | 3 elements | 234.6 | 122.5 | 1.92× faster |
| signbit | 3 elements | 262.3 | 136.7 | 1.92× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,562.2 | 2,899.8 | 1.92× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 933.7 | 486.7 | 1.92× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 527.0 | 274.5 | 1.92× faster |
| Column-major output: add | 16 × 8, int64, transposed | 354.0 | 184.3 | 1.92× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,500.0 | 3,900.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 123,546.5 | 64,152.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| where(condition): 1d | 8 elements | 270.0 | 140.0 | 1.93× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,583.1 | 4,450.4 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,399.9 | 1.93× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 766.0 | 396.9 | 1.93× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,190.9 | 6,309.1 | 1.93× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,390.5 | 1,752.4 | 1.93× faster |
| isinf | 3 elements | 268.3 | 138.5 | 1.94× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 4,643.9 | 2,396.5 | 1.94× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,932.5 | 996.3 | 1.94× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 4,677.2 | 2,410.5 | 1.94× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.2 | 186.5 | 1.94× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,218.8 | 1,142.2 | 1.94× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,327.3 | 6,345.5 | 1.94× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,220.7 | 1,143.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,299.9 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 728.9 | 375.0 | 1.94× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,217.2 | 1,140.6 | 1.94× faster |
| ndim | 1,024 elements | 151.7 | 78.0 | 1.95× faster |
| isscalar | 1,024 elements | 448.5 | 230.5 | 1.95× faster |
| isnan | 3 elements | 269.5 | 138.5 | 1.95× faster |
| Output reuse: degrees **Below 2.0×** | 8 × 3, float64 | 216.5 | 111.2 | 1.95× faster |
| array | 3 elements | 218.9 | 112.4 | 1.95× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,222.7 | 1,141.4 | 1.95× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,272.7 | 6,300.0 | 1.95× faster |
| operator.floordiv | 3 elements | 259.8 | 133.3 | 1.95× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,372.7 | 6,345.5 | 1.95× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,641.0 | 2,380.0 | 1.95× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 337.5 | 173.0 | 1.95× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,642.5 | 2,379.5 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,224.2 | 1,139.8 | 1.95× faster |
| hypot | 3 elements | 252.4 | 129.3 | 1.95× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 4,698.2 | 2,405.3 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 220.0 | 1.95× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,657.9 | 2,382.5 | 1.96× faster |
| ndim | 3 elements | 152.5 | 78.0 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 679.3 | 347.3 | 1.96× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,975.4 | 1,009.8 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 728.5 | 372.3 | 1.96× faster |
| degrees | 3 elements | 227.0 | 116.0 | 1.96× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,489.5 | 1,782.8 | 1.96× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,637.5 | 3,900.0 | 1.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 718.4 | 366.4 | 1.96× faster |
| rad2deg | 3 elements | 227.9 | 116.2 | 1.96× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,569.2 | 800.0 | 1.96× faster |
| divmod | 1,024 elements | 7,887.4 | 4,020.9 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 342.6 | 174.6 | 1.96× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,680.7 | 2,382.5 | 1.96× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,669.2 | 849.2 | 1.97× faster |
| divide | 1,024 elements | 500.7 | 254.6 | 1.97× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 339.3 | 172.5 | 1.97× faster |
| isscalar | 3 elements | 448.0 | 227.5 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,850.0 | 4,999.9 | 1.97× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 347.0 | 176.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 5,300.0 | 1.97× faster |
| nanmin | 1,024 elements, finite/NaN | 1,786.5 | 905.8 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,384.4 | 1,208.2 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,571.4 | 1,809.5 | 1.97× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,275.0 | 1,150.0 | 1.98× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 364.0 | 184.0 | 1.98× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 384.0 | 194.0 | 1.98× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,350.0 | 3,712.5 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 729.3 | 368.4 | 1.98× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,391.4 | 1,207.8 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,900.0 | 5,000.0 | 1.98× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,999.9 | 10,100.0 | 1.98× faster |
| Array method: copy | 1,024 elements | 353.9 | 178.6 | 1.98× faster |
| square | 1,024 elements | 460.0 | 232.0 | 1.98× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,035.5 | 1,026.5 | 1.98× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,908.3 | 2,475.0 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,387.1 | 1,203.1 | 1.98× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 754.0 | 380.0 | 1.98× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 10,200.0 | 1.99× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 352.0 | 177.0 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 728.9 | 366.4 | 1.99× faster |
| true divide | 1,024 elements | 506.2 | 254.5 | 1.99× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,393.8 | 1,203.1 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 245.8 | 123.5 | 1.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 692.2 | 347.7 | 1.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 695.3 | 349.2 | 1.99× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,390.6 | 1,199.6 | 1.99× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 345.0 | 173.0 | 1.99× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 385.0 | 193.0 | 1.99× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 344.8 | 172.8 | 2.00× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,396.9 | 1,200.8 | 2.00× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 273,840.0 | 137,140.0 | 2.00× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 274,240.0 | 137,340.0 | 2.00× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,992.2 | 996.9 | 2.00× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 366.2 | 183.3 | 2.00× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,628.3 | 814.5 | 2.00× faster |
| radians | 3 elements | 227.5 | 113.8 | 2.00× faster |
| Arguments: unravel index order | 8 coordinates, F order | 657.8 | 329.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,150.0 | 2.00× faster |
| deg2rad | 3 elements | 227.6 | 113.8 | 2.00× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,445.0 | 2,720.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 728.9 | 364.1 | 2.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,347.6 | 1,671.4 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,736.7 | 1,365.6 | 2.00× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,670.2 | 2,329.8 | 2.00× faster |
| nanmax | 1,024 elements, finite/NaN | 1,815.2 | 905.0 | 2.01× faster |
| arange: float stop | 10,000 elements | 3,430.0 | 1,709.2 | 2.01× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,550.0 | 2,266.7 | 2.01× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 276.6 | 2.01× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 342.2 | 170.3 | 2.01× faster |
| Output reuse: copysign | 512 × 3, float64 | 909.0 | 452.2 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 537.1 | 267.2 | 2.01× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 7,187.5 | 3,575.0 | 2.01× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,703.5 | 2,336.8 | 2.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 20,200.0 | 10,033.3 | 2.01× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 343.0 | 170.3 | 2.01× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 255.8 | 127.0 | 2.01× faster |
| fromiter | 3 elements | 384.8 | 191.0 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,755.5 | 1,367.2 | 2.02× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,210,840.0 | 600,460.0 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,287.5 | 1,134.4 | 2.02× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 237.0 | 117.5 | 2.02× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 259.3 | 128.5 | 2.02× faster |
| maximum | 1,024 elements | 502.7 | 248.9 | 2.02× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 585.3 | 289.5 | 2.02× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 346.8 | 171.5 | 2.02× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 364,412.3 | 180,233.3 | 2.02× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 774,700.0 | 382,966.7 | 2.02× faster |
| right shift | 1,024 elements | 532.7 | 263.3 | 2.02× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,314.3 | 1,638.1 | 2.02× faster |
| rint | 3 elements | 256.8 | 126.7 | 2.03× faster |
| minimum | 1,024 elements | 505.4 | 249.5 | 2.03× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 366.2 | 180.8 | 2.03× faster |
| copysign | 3 elements | 283.3 | 139.8 | 2.03× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 543.4 | 268.0 | 2.03× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,517.0 | 748.0 | 2.03× faster |
| integer negative | 3 elements, int64 | 227.8 | 112.3 | 2.03× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 548.4 | 270.3 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 714.1 | 351.6 | 2.03× faster |
| Column-major output: less | 16 × 8, float64, transposed | 349.5 | 172.0 | 2.03× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,337.5 | 1,150.0 | 2.03× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,438.1 | 1,690.5 | 2.03× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 723.0 | 355.5 | 2.03× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,429,620.0 | 1,194,380.0 | 2.03× faster |
| Output reuse: radians | 8 × 3, float64 | 216.3 | 106.2 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 535.9 | 263.3 | 2.04× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,225.5 | 4,530.0 | 2.04× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,526.0 | 748.0 | 2.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,600.0 | 3,725.0 | 2.04× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 257.8 | 126.3 | 2.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,581.0 | 1,752.4 | 2.04× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 353.0 | 172.5 | 2.05× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,113.7 | 2,498.4 | 2.05× faster |
| operator.divmod | 3 elements | 586.1 | 286.3 | 2.05× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,954.5 | 954.5 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 720.3 | 351.6 | 2.05× faster |
| bitwise not | 3 elements | 229.6 | 111.8 | 2.05× faster |
| Output reuse: floor divide | 8 × 3, float64 | 553.7 | 269.5 | 2.05× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,927.0 | 936.5 | 2.06× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,870.2 | 2,366.7 | 2.06× faster |
| invert | 3 elements | 229.8 | 111.6 | 2.06× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,641.7 | 2,254.2 | 2.06× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 779.0 | 378.2 | 2.06× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,305.0 | 4,516.5 | 2.06× faster |
| full like | 1,024 elements | 832.5 | 403.0 | 2.07× faster |
| fmax | 1,024 elements | 548.0 | 265.3 | 2.07× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 344.0 | 166.5 | 2.07× faster |
| bitwise invert | 3 elements | 231.1 | 111.8 | 2.07× faster |
| unravel index | 3 elements | 503.8 | 243.8 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 445.0 | 2.07× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,234,380.0 | 596,660.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 412.7 | 199.5 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,668.8 | 1,288.3 | 2.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 725.4 | 350.0 | 2.07× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 56,878.8 | 27,426.0 | 2.07× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,901.8 | 2,363.2 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 400.0 | 2.08× faster |
| left shift | 1,024 elements | 506.6 | 244.0 | 2.08× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 340.5 | 164.0 | 2.08× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 339.0 | 163.3 | 2.08× faster |
| pow | 3 elements | 268.4 | 129.2 | 2.08× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 560.7 | 269.8 | 2.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 689.1 | 331.2 | 2.08× faster |
| concatenate | 3 elements | 419.7 | 201.7 | 2.08× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 360.0 | 173.0 | 2.08× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 195,580.0 | 93,960.0 | 2.08× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 344.5 | 165.5 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 220.7 | 106.0 | 2.08× faster |
| Output reuse: signbit | 512 × 3, float64 | 350.0 | 168.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| power | 3 elements | 269.6 | 129.4 | 2.08× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 340.2 | 163.3 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 675.8 | 324.2 | 2.08× faster |
| trunc | 3 elements | 264.3 | 126.8 | 2.08× faster |
| fmin | 1,024 elements | 546.3 | 261.7 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 675.0 | 323.4 | 2.09× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 255.3 | 122.3 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,929.7 | 923.4 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 359.8 | 172.0 | 2.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 746.1 | 356.2 | 2.09× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 333.0 | 159.0 | 2.09× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,460.0 | 96,140.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 748.5 | 357.0 | 2.10× faster |
| result type | 3 elements | 143.7 | 68.5 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 718.0 | 342.2 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| result type | 1,024 elements | 143.8 | 68.5 | 2.10× faster |
| minimum | 3 elements | 253.2 | 120.4 | 2.10× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,433.3 | 1,628.6 | 2.11× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 333,680.0 | 158,260.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,991.0 | 943.7 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 671.1 | 318.0 | 2.11× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,910.3 | 7,063.5 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 262.5 | 124.3 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 725.8 | 343.7 | 2.11× faster |
| maximum | 3 elements | 253.4 | 120.0 | 2.11× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 364.8 | 172.5 | 2.11× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,687.0 | 7,417.8 | 2.11× faster |
| shape | 3 elements | 165.0 | 78.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,312.1 | 1,092.6 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 739.1 | 349.2 | 2.12× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,180.0 | 1,030.0 | 2.12× faster |
| shape | 1,024 elements | 166.3 | 78.5 | 2.12× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 346.5 | 163.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 721.9 | 340.6 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 301.5 | 142.3 | 2.12× faster |
| Output reuse: fmin | 512 × 3, float64 | 749.5 | 353.3 | 2.12× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,754.5 | 3,654.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 675.0 | 318.0 | 2.12× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,744.3 | 7,416.5 | 2.12× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,745.3 | 6,000.3 | 2.12× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 354.7 | 167.0 | 2.12× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,763.6 | 3,654.5 | 2.12× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 7,590.9 | 3,572.7 | 2.12× faster |
| mean: empty rows | 10,000 elements | 7,019.7 | 3,301.5 | 2.13× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,127.3 | 1,000.0 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,841.3 | 7,446.0 | 2.13× faster |
| arange: float dtype | 10,000 elements | 3,417.5 | 1,606.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| Arguments: fromiter count | 8 Python integers | 471.7 | 221.5 | 2.13× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 426,940.0 | 200,400.0 | 2.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 729.3 | 342.2 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,837.2 | 7,429.0 | 2.13× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 92,266.7 | 43,266.7 | 2.13× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 7,600.0 | 3,563.6 | 2.13× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,939.0 | 909.0 | 2.13× faster |
| operator.right shift | 1,024 elements | 541.6 | 253.9 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 150.0 | 2.13× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 548.4 | 257.0 | 2.13× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,040.0 | 2.13× faster |
| Arguments: interp period | 512 elements | 10,825.0 | 5,070.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 702.3 | 328.9 | 2.14× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,594.7 | 3,087.8 | 2.14× faster |
| fmin.different | 1,024 elements | 511.0 | 239.3 | 2.14× faster |
| around.decimals | 3 elements | 1,450.7 | 678.7 | 2.14× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 580.0 | 2.14× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 535.8 | 250.5 | 2.14× faster |
| integer maximum | 3 elements, int64 | 245.8 | 114.9 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,476.2 | 5,826.7 | 2.14× faster |
| integer minimum | 3 elements, int64 | 247.1 | 115.3 | 2.14× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,613.5 | 3,083.8 | 2.14× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,805.9 | 7,831.2 | 2.15× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,625.5 | 3,087.0 | 2.15× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,465.0 | 19,313.5 | 2.15× faster |
| ones like | 1,024 elements | 990.3 | 461.0 | 2.15× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 332.0 | 154.5 | 2.15× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,944.0 | 47,900.3 | 2.15× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,005,560.0 | 467,700.0 | 2.15× faster |
| logical xor | 3 elements | 248.3 | 115.5 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,444.5 | 1,136.7 | 2.15× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,579.0 | 734.0 | 2.15× faster |
| integer divmod | 3 elements, int64 | 577.3 | 268.3 | 2.15× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,650.5 | 3,091.0 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 515.0 | 239.3 | 2.15× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,600.5 | 19,317.5 | 2.15× faster |
| round.decimals | 3 elements | 1,467.7 | 681.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,299.9 | 2.15× faster |
| Array method: min | 1,024 elements | 498.3 | 231.3 | 2.15× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,814.5 | 47,635.5 | 2.16× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 350,760.0 | 162,400.0 | 2.16× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 392,133.3 | 181,400.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,919.5 | 886.7 | 2.16× faster |
| Array method: max | 1,024 elements | 498.7 | 230.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 682.0 | 314.5 | 2.17× faster |
| Output reuse: sign | 512 × 3, float64 | 948.7 | 437.2 | 2.17× faster |
| arange: float stop | 576 elements | 473.0 | 217.7 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 718.4 | 330.5 | 2.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,935.0 | 888.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.1 | 4,450.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,378.5 | 1,090.2 | 2.18× faster |
| trunc | 1,024 elements | 454.5 | 208.3 | 2.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 711.3 | 325.8 | 2.18× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,540.0 | 2,074.5 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 549.2 | 250.8 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,049.9 | 2.19× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 190,560.0 | 86,920.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,163.3 | 986.7 | 2.19× faster |
| Array protocol: unpickle | 3 int64 elements | 1,938.3 | 882.5 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 719.5 | 327.3 | 2.20× faster |
| bitwise xor | 1,024 elements | 475.1 | 216.1 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 680.5 | 309.4 | 2.20× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 394.5 | 179.3 | 2.20× faster |
| rint | 1,024 elements | 456.2 | 207.3 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,516.4 | 1,143.0 | 2.20× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,591.1 | 3,901.6 | 2.20× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 395.3 | 179.5 | 2.20× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 279,520.0 | 126,940.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 734.8 | 333.6 | 2.20× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,865.3 | 2,662.9 | 2.20× faster |
| empty like | 1,024 elements | 236.3 | 107.2 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 721.1 | 327.3 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,519.5 | 1,143.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,400.0 | 2.20× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 189,360.0 | 85,780.0 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 705.5 | 319.5 | 2.21× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 397,133.3 | 179,866.7 | 2.21× faster |
| isfinite | 1,024 elements | 430.0 | 194.7 | 2.21× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 480.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,523.4 | 1,142.2 | 2.21× faster |
| integer negative | 1,024 elements, int64 | 426.6 | 193.1 | 2.21× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,543.5 | 6,129.5 | 2.21× faster |
| integer subtract | 1,024 elements, int64 | 478.3 | 216.4 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 682.8 | 308.6 | 2.21× faster |
| operator.left shift | 1,024 elements | 520.4 | 235.2 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.3 | 1,142.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 857.5 | 387.3 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 782.0 | 352.7 | 2.22× faster |
| arange | 3 elements | 259.9 | 117.2 | 2.22× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,566.0 | 706.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,533.6 | 1,141.4 | 2.22× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,250.0 | 12,712.5 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 531.5 | 239.0 | 2.22× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,666.6 | 21,433.3 | 2.22× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,253.5 | 6,855.3 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,350.0 | 4,200.0 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 549.6 | 246.9 | 2.23× faster |
| bitwise or | 1,024 elements | 479.5 | 215.3 | 2.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,412.5 | 12,750.0 | 2.23× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 552.0 | 247.7 | 2.23× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,570.0 | 704.0 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 339.0 | 152.0 | 2.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,326.3 | 2,387.7 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,966.0 | 881.3 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 511.0 | 229.0 | 2.23× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 314.5 | 140.8 | 2.23× faster |
| sqrt | 3 elements | 226.1 | 101.1 | 2.24× faster |
| signbit | 1,024 elements | 409.7 | 183.2 | 2.24× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,973.5 | 1,329.7 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 704.3 | 314.8 | 2.24× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,500.0 | 21,233.3 | 2.24× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,755.0 | 9,723.0 | 2.24× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 119,848,300.0 | 53,540,450.0 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 245.3 | 2.24× faster |
| reshape | 1,024 elements | 451.7 | 201.8 | 2.24× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 21,779.5 | 9,726.0 | 2.24× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 568.2 | 253.7 | 2.24× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 551.2 | 246.1 | 2.24× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 157,034.2 | 70,055.0 | 2.24× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,307.5 | 46,068.5 | 2.24× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.2 | 867.2 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,200.0 | 4,100.0 | 2.24× faster |
| Arguments: eye dtype | 512 × 3, int64 | 920.0 | 410.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,220.7 | 989.1 | 2.25× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,570.5 | 46,093.5 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 249.2 | 2.25× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 192,440.0 | 85,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| integer positive | 3 elements, int64 | 228.6 | 101.5 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.2 | 351.6 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 793.7 | 352.0 | 2.26× faster |
| Output reuse: sqrt | 8 × 3, float64 | 198.5 | 87.7 | 2.26× faster |
| integer absolute | 3 elements, int64 | 239.7 | 105.9 | 2.26× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,514.2 | 1,109.4 | 2.27× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 326.3 | 143.7 | 2.27× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 380.7 | 167.8 | 2.27× faster |
| Output reuse: logical not | 8 × 3, float64 | 207.7 | 91.5 | 2.27× faster |
| integer abs | 3 elements, int64 | 240.6 | 105.9 | 2.27× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 300.0 | 132.0 | 2.27× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,976,300.0 | 869,080.0 | 2.27× faster |
| bincount | 3 elements | 275.8 | 121.3 | 2.27× faster |
| positive | 3 elements | 230.5 | 101.4 | 2.27× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,660.5 | 2,048.0 | 2.28× faster |
| sign | 3 elements | 235.8 | 103.6 | 2.28× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 716.0 | 314.5 | 2.28× faster |
| negative | 3 elements | 235.8 | 103.5 | 2.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 430.0 | 2.28× faster |
| arange | 1,024 elements | 458.8 | 201.2 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,125.0 | 1,370.3 | 2.28× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.3 | 239.1 | 2.28× faster |
| bitwise invert | 1,024 elements | 430.9 | 188.7 | 2.28× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,434.3 | 4,130.0 | 2.28× faster |
| fmax | 3 elements | 294.3 | 128.7 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 429.7 | 188.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 830.5 | 363.3 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.0 | 237.5 | 2.29× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 569.5 | 249.0 | 2.29× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,535.0 | 15,534.5 | 2.29× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,338.6 | 2,331.6 | 2.29× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,745.0 | 6,000.5 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 590.6 | 257.8 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 539.1 | 235.2 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 234.4 | 102.2 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.9 | 237.5 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 776.2 | 338.3 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.9 | 238.3 | 2.30× faster |
| abs | 3 elements | 234.9 | 102.3 | 2.30× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,669.0 | 15,529.5 | 2.30× faster |
| bitwise and | 1,024 elements | 494.3 | 215.2 | 2.30× faster |
| absolute | 3 elements | 234.9 | 102.2 | 2.30× faster |
| fmin | 3 elements | 295.2 | 128.5 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 843.0 | 366.8 | 2.30× faster |
| ceil | 1,024 elements | 421.8 | 183.5 | 2.30× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,226.2 | 44,897.5 | 2.30× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,035.0 | 450.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 488.8 | 212.5 | 2.30× faster |
| Output reuse: add | 512 × 3, float64 | 573.2 | 249.0 | 2.30× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,012.5 | 439.8 | 2.30× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,515.8 | 44,945.8 | 2.30× faster |
| floor divide | 3 elements | 270.1 | 117.2 | 2.30× faster |
| logical not | 3 elements | 230.8 | 100.2 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 523.0 | 227.0 | 2.30× faster |
| floor | 1,024 elements | 433.2 | 187.9 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,158.6 | 1,370.3 | 2.31× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 299.7 | 130.0 | 2.31× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,299.0 | 1,430.5 | 2.31× faster |
| fabs | 3 elements | 265.2 | 115.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: floor | 8 × 3, float64 | 204.3 | 88.5 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 488.2 | 211.5 | 2.31× faster |
| logical or | 3 elements | 253.6 | 109.8 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 842.6 | 364.8 | 2.31× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,245.5 | 3,136.4 | 2.31× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,036.0 | 3,478.5 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,718.4 | 1,175.8 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 722.7 | 312.5 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 594.9 | 257.0 | 2.31× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 656.0 | 283.2 | 2.32× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,666.5 | 1,583.0 | 2.32× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,967.0 | 6,889.8 | 2.32× faster |
| divide | 3 elements | 241.9 | 104.4 | 2.32× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 528.5 | 228.0 | 2.32× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,657.0 | 1,577.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 502.0 | 216.5 | 2.32× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,272.7 | 3,136.4 | 2.32× faster |
| transpose | 1 × 3 | 286.5 | 123.5 | 2.32× faster |
| transpose | 16 × 64 | 288.3 | 124.3 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,718.4 | 1,171.1 | 2.32× faster |
| bitwise not | 1,024 elements | 437.7 | 188.5 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 446.7 | 192.4 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 525.0 | 226.0 | 2.32× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,914.0 | 1,254.4 | 2.32× faster |
| invert | 1,024 elements | 438.4 | 188.6 | 2.32× faster |
| integer multiply | 1,024 elements, int64 | 773.8 | 332.9 | 2.32× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,068.0 | 3,470.5 | 2.32× faster |
| true divide | 3 elements | 242.7 | 104.4 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 540.6 | 232.4 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 607.0 | 260.9 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,986.7 | 853.9 | 2.33× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,887.7 | 1,240.4 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 234.7 | 100.8 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.8 | 1,169.5 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 233.6 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,730.1 | 1,170.7 | 2.33× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,491.7 | 48,646.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,723.4 | 1,166.4 | 2.33× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,942.0 | 831.5 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 837.9 | 358.6 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 236.7 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 832.8 | 356.2 | 2.34× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 594.1 | 253.9 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 534.4 | 228.1 | 2.34× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.7 | 154.0 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 790.6 | 337.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 505.5 | 215.8 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 789.5 | 336.7 | 2.34× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,209.1 | 3,072.7 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 846.9 | 360.9 | 2.35× faster |
| round.decimals | 1,024 elements | 2,111.7 | 899.8 | 2.35× faster |
| Output reuse: subtract | 512 × 3, float64 | 572.2 | 243.8 | 2.35× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,441.7 | 1,891.7 | 2.35× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,412.5 | 1,879.2 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 232.8 | 2.35× faster |
| around.decimals | 1,024 elements | 2,130.3 | 906.5 | 2.35× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,449.3 | 6,997.8 | 2.35× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,296.5 | 48,194.7 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 536.3 | 228.1 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 232.8 | 2.35× faster |
| ceil | 3 elements | 230.1 | 97.8 | 2.35× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,842,940.0 | 1,208,280.0 | 2.35× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,304.2 | 1,829.2 | 2.35× faster |
| integer absolute | 1,024 elements, int64 | 452.8 | 192.4 | 2.35× faster |
| bool | scalar 3 | 182.5 | 77.5 | 2.35× faster |
| Output reuse: rint | 8 × 3, float64 | 198.0 | 84.0 | 2.36× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,443.5 | 6,121.3 | 2.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 232.0 | 2.36× faster |
| Output reuse: negative | 8 × 3, float64 | 207.8 | 88.0 | 2.36× faster |
| count nonzero | 3 elements | 220.7 | 93.5 | 2.36× faster |
| Output reuse: sign | 8 × 3, float64 | 213.8 | 90.5 | 2.36× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,398.3 | 1,438.2 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,304.2 | 1,820.8 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 898.4 | 379.7 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,380.5 | 1,004.7 | 2.37× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.0 | 86.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 521.5 | 220.0 | 2.37× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,580.7 | 666.7 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,341.3 | 1,409.0 | 2.37× faster |
| Output reuse: multiply | 512 × 3, float64 | 573.0 | 241.5 | 2.37× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,603.0 | 674.5 | 2.38× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,601.0 | 673.5 | 2.38× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 412,209.3 | 173,398.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,368.0 | 996.1 | 2.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,625.0 | 6,570.0 | 2.38× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 535.3 | 225.0 | 2.38× faster |
| integer greater equal | 1,024 elements, int64 | 440.2 | 185.1 | 2.38× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 372,351.3 | 156,512.0 | 2.38× faster |
| Output reuse: ceil | 8 × 3, float64 | 203.5 | 85.5 | 2.38× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 688.0 | 288.7 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,726.2 | 724.2 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,300.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 745.3 | 312.5 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 602.0 | 252.3 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 725.0 | 303.9 | 2.39× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,354.5 | 3,081.8 | 2.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,714.5 | 7,841.5 | 2.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,737.5 | 7,843.5 | 2.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 6,580.0 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 556.2 | 232.8 | 2.39× faster |
| integer operator.invert | 3 elements, int64 | 240.6 | 100.7 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,481.3 | 5,223.7 | 2.39× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,981.5 | 2,084.0 | 2.39× faster |
| prod | 1,024 elements | 2,140.2 | 894.8 | 2.39× faster |
| Output reuse: isinf | 8 × 3, float64 | 208.3 | 87.0 | 2.39× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,931.7 | 807.0 | 2.39× faster |
| bool | scalar 1,024 | 183.3 | 76.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 689.8 | 287.9 | 2.40× faster |
| floor | 3 elements | 232.1 | 96.8 | 2.40× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,757.5 | 3,651.5 | 2.40× faster |
| integer operator.negative | 3 elements, int64 | 241.3 | 100.6 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 524.7 | 218.5 | 2.40× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,647.0 | 2,766.0 | 2.40× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 411,040.0 | 171,000.0 | 2.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,940.0 | 6,630.0 | 2.40× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 905,054.5 | 376,057.0 | 2.41× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,986.0 | 1,240.4 | 2.41× faster |
| integer operator.negative | 1,024 elements, int64 | 435.3 | 180.6 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,960.5 | 1,227.7 | 2.41× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,522.8 | 1,875.5 | 2.41× faster |
| concatenate | 1,024 elements | 909.2 | 377.0 | 2.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 701.2 | 290.6 | 2.41× faster |
| subtract | 3 elements | 248.3 | 102.9 | 2.41× faster |
| operator.xor | 1,024 elements | 497.4 | 206.1 | 2.41× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,052.0 | 2,086.0 | 2.42× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,927.2 | 795.7 | 2.42× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 497.0 | 205.0 | 2.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 209.7 | 86.5 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,799.9 | 2,800.0 | 2.43× faster |
| integer less equal | 1,024 elements, int64 | 447.2 | 183.9 | 2.43× faster |
| Output reuse: isfinite | 8 × 3, float64 | 208.0 | 85.5 | 2.43× faster |
| integer operator.subtract | 1,024 elements, int64 | 496.5 | 204.1 | 2.43× faster |
| Output reuse: abs | 8 × 3, float64 | 209.2 | 86.0 | 2.43× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 498.5 | 204.8 | 2.43× faster |
| add | 3 elements | 249.1 | 102.3 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 639.1 | 262.5 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,600.0 | 2.43× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,642.2 | 10,528.2 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 548.0 | 225.0 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.0 | 225.0 | 2.44× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,005.3 | 1,233.3 | 2.44× faster |
| integer equal | 1,024 elements, int64 | 454.0 | 186.2 | 2.44× faster |
| multiply | 3 elements | 248.9 | 102.0 | 2.44× faster |
| integer less | 1,024 elements, int64 | 448.8 | 183.8 | 2.44× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,407.5 | 1,395.5 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 641.0 | 262.5 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,013.5 | 1,641.7 | 2.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,576.5 | 1,872.0 | 2.44× faster |
| Arguments: tobytes order | 8 × 3, float64 | 243.2 | 99.5 | 2.44× faster |
| integer greater | 1,024 elements, int64 | 450.6 | 184.3 | 2.45× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,212.5 | 4,175.0 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.1 | 220.3 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.0 | 265.6 | 2.45× faster |
| integer equal | 3 elements, int64 | 247.2 | 101.0 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.4 | 227.7 | 2.45× faster |
| Output reuse: positive | 8 × 3, float64 | 207.5 | 84.5 | 2.46× faster |
| Output reuse: concatenate | 8 × 3, float64 | 522.0 | 212.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,600.0 | 2.46× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,840.4 | 1,156.1 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 647.3 | 263.3 | 2.46× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,093.0 | 2,478.3 | 2.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.0 | 740.0 | 2.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,841.5 | 2,780.0 | 2.46× faster |
| frombuffer.offset | 3 elements | 337.2 | 137.0 | 2.46× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,931.5 | 784.0 | 2.46× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,287.5 | 4,175.0 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.9 | 268.0 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 535.9 | 217.2 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 717.2 | 290.6 | 2.47× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 421,880.0 | 170,940.0 | 2.47× faster |
| frombuffer.offset | 1,024 elements | 338.7 | 137.2 | 2.47× faster |
| integer operator.positive | 1,024 elements, int64 | 441.5 | 178.7 | 2.47× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,684.7 | 3,919.5 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,846.1 | 1,151.6 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,400.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 603.1 | 243.4 | 2.48× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,350.0 | 11,841.5 | 2.48× faster |
| integer operator.multiply | 1,024 elements, int64 | 792.0 | 319.4 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.4 | 221.9 | 2.48× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,905.3 | 1,170.2 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 451.0 | 181.6 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 542.2 | 218.0 | 2.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| equal | 3 elements | 255.4 | 102.6 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.8 | 218.0 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,320.0 | 930.0 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,852.3 | 1,142.6 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 377.0 | 151.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.5 | 1,143.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 514.7 | 206.0 | 2.50× faster |
| operator.divmod | 1,024 elements | 1,959.4 | 784.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 999.9 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 453.1 | 181.3 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,235.2 | 3,292.5 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 381.5 | 152.5 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,855.5 | 1,141.4 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,849.6 | 1,139.1 | 2.50× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.7 | 96.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 514.3 | 205.5 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 543.0 | 216.8 | 2.50× faster |
| Array protocol: pickle | 3 int64 elements | 3,191.8 | 1,273.5 | 2.51× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 427,480.0 | 170,520.0 | 2.51× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 601.6 | 239.8 | 2.51× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.8 | 242.2 | 2.51× faster |
| fmin.different | 3 elements | 266.7 | 106.2 | 2.51× faster |
| remainder | 1,024 elements | 7,491.0 | 2,982.5 | 2.51× faster |
| reshape | 3 elements | 470.5 | 187.2 | 2.51× faster |
| integer not equal | 3 elements, int64 | 248.1 | 98.7 | 2.51× faster |
| mod | 1,024 elements | 7,492.9 | 2,978.9 | 2.52× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,562.0 | 11,744.5 | 2.52× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,433.0 | 966.5 | 2.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,645.5 | 3,036.4 | 2.52× faster |
| where | 1,024 elements | 1,108.4 | 440.0 | 2.52× faster |
| integer not equal | 1,024 elements, int64 | 466.2 | 184.9 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,962.1 | 1,174.2 | 2.52× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,037.5 | 2,789.0 | 2.52× faster |
| Output reuse: invert | 8 × 3, int64 | 201.3 | 79.8 | 2.52× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,350.0 | 4,100.0 | 2.52× faster |
| Arguments: array dtype | 512 × 3, int64 | 80,685.0 | 31,960.0 | 2.52× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,391.0 | 6,096.3 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.9 | 261.7 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 609.8 | 241.4 | 2.53× faster |
| integer greater equal | 3 elements, int64 | 252.2 | 99.8 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 748.0 | 296.1 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 239.5 | 2.53× faster |
| integer less equal | 3 elements, int64 | 249.3 | 98.6 | 2.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,350.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,975.4 | 1,175.0 | 2.53× faster |
| integer add | 3 elements, int64 | 248.2 | 97.9 | 2.53× faster |
| integer subtract | 3 elements, int64 | 245.6 | 96.9 | 2.53× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,105.8 | 6,741.9 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 261.7 | 2.54× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 813.0 | 320.2 | 2.54× faster |
| integer less | 3 elements, int64 | 248.3 | 97.8 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 238.5 | 93.9 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 212.5 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,753.1 | 689.8 | 2.54× faster |
| Arguments: bincount weights | 8 elements | 352.0 | 138.5 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,977.3 | 1,171.1 | 2.54× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,881.8 | 3,100.0 | 2.54× faster |
| integer multiply | 3 elements, int64 | 247.2 | 97.1 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| fliplr | 1,024 elements | 270.5 | 106.2 | 2.55× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,872.7 | 3,090.9 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 612.9 | 240.6 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 1,941.6 | 762.2 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 613.3 | 240.6 | 2.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 1,000.0 | 2.55× faster |
| normalize | 1,024 elements | 1,921.6 | 752.3 | 2.55× faster |
| not equal | 3 elements | 255.8 | 100.2 | 2.55× faster |
| greater equal | 3 elements | 258.4 | 101.1 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,350.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,899.5 | 743.3 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,994.5 | 1,171.5 | 2.56× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,487.5 | 4,100.0 | 2.56× faster |
| left shift | 3 elements | 246.2 | 96.2 | 2.56× faster |
| atleast 1d | 3 elements | 226.5 | 88.5 | 2.56× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,344.0 | 2,088.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,098.0 | 819.5 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,021.5 | 1,180.1 | 2.56× faster |
| bitwise and | 3 elements | 247.4 | 96.6 | 2.56× faster |
| integer greater | 3 elements, int64 | 252.3 | 98.5 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 238.7 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.8 | 240.6 | 2.56× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,278.7 | 1,668.2 | 2.56× faster |
| integer pow | 3 elements, int64 | 246.3 | 96.0 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 617.2 | 240.6 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,541.8 | 990.6 | 2.57× faster |
| less equal | 3 elements | 256.8 | 100.1 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 718.8 | 280.1 | 2.57× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,615.5 | 1,408.5 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 650.4 | 253.1 | 2.57× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,542.0 | 46,912.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 450.9 | 175.4 | 2.57× faster |
| less | 3 elements | 255.2 | 99.2 | 2.57× faster |
| integer power | 3 elements, int64 | 246.9 | 96.0 | 2.57× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,049.9 | 2.57× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,370.0 | 2,088.0 | 2.57× faster |
| Array method: min | 3 elements | 376.5 | 146.4 | 2.57× faster |
| greater | 3 elements | 257.2 | 100.0 | 2.57× faster |
| bitwise or | 3 elements | 248.5 | 96.6 | 2.57× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,971.9 | 1,154.4 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 613.7 | 238.3 | 2.58× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,860.0 | 1,110.0 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 241.8 | 93.8 | 2.58× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,151.2 | 40,025.5 | 2.58× faster |
| Array method: sum | 1,024 elements | 577.1 | 223.9 | 2.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,306.6 | 894.5 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 713.3 | 276.6 | 2.58× faster |
| bitwise xor | 3 elements | 248.5 | 96.4 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,728.9 | 670.3 | 2.58× faster |
| Arguments: eye dtype | 8 × 3, int64 | 736.8 | 285.5 | 2.58× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,326.5 | 1,676.2 | 2.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,244.5 | 39,999.3 | 2.58× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,123.7 | 4,696.3 | 2.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,424.2 | 107,070.5 | 2.58× faster |
| atleast 1d | 1,024 elements | 227.2 | 88.0 | 2.58× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,093.7 | 1,972.0 | 2.58× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,991.2 | 1,157.9 | 2.58× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,536.2 | 46,631.0 | 2.58× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,127,100.0 | 1,207,540.0 | 2.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 607.0 | 234.4 | 2.59× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,946.5 | 751.5 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.6 | 212.1 | 2.59× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.7 | 240.2 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 242.4 | 93.5 | 2.59× faster |
| right shift | 3 elements | 247.9 | 95.6 | 2.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,572.3 | 5,228.9 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 456.6 | 175.8 | 2.60× faster |
| fliplr | 3 elements | 276.7 | 106.5 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,440.5 | 1,323.3 | 2.60× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,900.0 | 3,036.4 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 666.8 | 256.3 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 214.8 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,800.0 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.7 | 209.4 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,999.9 | 2,300.0 | 2.61× faster |
| diag | 32 elements | 960.0 | 368.0 | 2.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,658.2 | 5,231.2 | 2.61× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,597.8 | 46,178.5 | 2.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,634.0 | 5,219.1 | 2.61× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 440.0 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 212.5 | 2.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 203.3 | 77.8 | 2.61× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,166.7 | 6,566.7 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,045.8 | 400.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.1 | 2,600.0 | 2.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,859.5 | 2,621.5 | 2.62× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 576.5 | 220.2 | 2.62× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,369.0 | 1,668.7 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,902.0 | 726.0 | 2.62× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,285.2 | 872.0 | 2.62× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,614.0 | 615.8 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 460.9 | 175.8 | 2.62× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 359,800.0 | 137,180.0 | 2.62× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,213,620.0 | 1,225,060.0 | 2.62× faster |
| Array method: max | 3 elements | 378.5 | 144.2 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 213.3 | 2.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.1 | 172.5 | 2.63× faster |
| integer operator.greater | 1,024 elements, int64 | 453.4 | 172.5 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,030.9 | 1,152.7 | 2.63× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,400.0 | 12,700.0 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,050.0 | 2,299.9 | 2.63× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,790.0 | 1,440.2 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 5,700.0 | 2.63× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,183.3 | 1,209.2 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 655.5 | 248.8 | 2.63× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,549.0 | 1,726.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 906.3 | 343.7 | 2.64× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,873.0 | 3,365.5 | 2.64× faster |
| integer floor divide | 1,024 elements, int64 | 1,408.5 | 534.2 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,014.8 | 1,143.0 | 2.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 552.3 | 209.4 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 252.3 | 95.6 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,618.8 | 1,749.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,023.8 | 1,144.9 | 2.64× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 271,600.0 | 102,733.3 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.9 | 209.4 | 2.65× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,583.7 | 107,148.0 | 2.65× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,469.8 | 932.5 | 2.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.1 | 3,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,028.5 | 1,143.0 | 2.65× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,177.5 | 1,198.7 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.3 | 211.7 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,022.3 | 1,139.8 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 210.9 | 2.65× faster |
| integer operator.equal | 1,024 elements, int64 | 456.2 | 172.0 | 2.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 209.4 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,402.3 | 1,282.0 | 2.65× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,462.0 | 927.0 | 2.66× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,719.7 | 45,438.3 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.6 | 210.2 | 2.66× faster |
| copy | 1,024 elements | 519.7 | 195.5 | 2.66× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,846,560.0 | 1,070,640.0 | 2.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,500.0 | 2.66× faster |
| integer operator.power | 1,024 elements, int64 | 1,326.0 | 498.3 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,060.5 | 398.5 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 557.4 | 209.4 | 2.66× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,936.0 | 727.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 5,650.0 | 2.66× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,370.5 | 10,275.0 | 2.66× faster |
| Array method: all | 1,024 elements | 1,149.4 | 431.3 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,854.5 | 5,944.5 | 2.67× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,736.5 | 1,400.2 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.1 | 192.2 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 5,600.0 | 2.67× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,310.7 | 1,988.5 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 654.0 | 244.5 | 2.67× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,470.8 | 1,670.8 | 2.68× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,899.0 | 5,940.0 | 2.68× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 7,021.5 | 2,622.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 5,600.0 | 2.68× faster |
| squeeze | 1 × 3 | 259.2 | 96.7 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 596.1 | 222.3 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,001.2 | 746.1 | 2.68× faster |
| integer remainder | 1,024 elements, int64 | 1,406.2 | 523.9 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 5,400.0 | 2.69× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,959.2 | 1,846.5 | 2.69× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,479.2 | 1,666.7 | 2.69× faster |
| 3D vector negation | pre-existing rows | 247.1 | 91.9 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 596.5 | 221.9 | 2.69× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 223,556.0 | 83,155.5 | 2.69× faster |
| diagonal | 1 × 3 | 482.7 | 179.5 | 2.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.7 | 195.1 | 2.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,650.0 | 2,100.0 | 2.69× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,133.3 | 6,366.6 | 2.69× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,597.7 | 3,193.8 | 2.69× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,933.0 | 718.0 | 2.69× faster |
| int64 | scalar 3 | 202.0 | 75.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,550.0 | 5,400.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,255.7 | 1,950.3 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| Output reuse: fmax | 8 × 3, float64 | 343.7 | 127.5 | 2.70× faster |
| int64 | scalar 1,024 | 202.3 | 75.0 | 2.70× faster |
| intp | scalar 3 | 202.3 | 75.0 | 2.70× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.6 | 191.4 | 2.70× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| nonzero | 3 elements | 383.5 | 142.0 | 2.70× faster |
| sign | 1,024 elements | 969.5 | 358.6 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,600.0 | 5,400.0 | 2.70× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 615.3 | 227.5 | 2.70× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,598.5 | 1,329.7 | 2.71× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,940.0 | 716.0 | 2.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,062.5 | 2,606.0 | 2.71× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,300.2 | 1,586.0 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.7 | 190.5 | 2.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 467.2 | 172.2 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,500.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,400.0 | 12,300.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,413.2 | 520.4 | 2.72× faster |
| atleast 2d | 3 elements | 403.5 | 148.5 | 2.72× faster |
| 2D vector negation | pre-existing rows | 247.1 | 90.8 | 2.72× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,458.3 | 1,637.5 | 2.72× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,496.3 | 1,650.8 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 606.6 | 222.7 | 2.72× faster |
| intp | scalar 1,024 | 203.0 | 74.5 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 659.0 | 241.8 | 2.73× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,912.8 | 701.8 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 121,164.3 | 44,395.5 | 2.73× faster |
| atleast 2d | 1,024 elements | 404.0 | 148.0 | 2.73× faster |
| Output reuse: fabs | 8 × 3, float64 | 229.5 | 84.0 | 2.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.0 | 188.3 | 2.73× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,512.5 | 1,650.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,500.0 | 5,300.0 | 2.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 2,100.0 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| diagonal | 32 × 32 | 492.8 | 179.7 | 2.74× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 293,020.5 | 106,888.8 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.0 | 188.2 | 2.74× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,609.5 | 1,678.2 | 2.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 517.7 | 188.4 | 2.75× faster |
| integer operator.less | 1,024 elements, int64 | 471.7 | 171.6 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 655.1 | 238.3 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 122,815.0 | 44,658.0 | 2.75× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 328,600.0 | 119,466.7 | 2.75× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,033.3 | 3,283.3 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,250.0 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.0 | 241.4 | 2.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,505.5 | 907.8 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 2,500.0 | 2.76× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,055.5 | 82,579.5 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,099.9 | 2.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 616.0 | 223.0 | 2.76× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,553.5 | 1,648.3 | 2.76× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 583.0 | 211.0 | 2.76× faster |
| mod | 3 elements | 272.2 | 98.5 | 2.76× faster |
| Output reuse: right shift | 512 × 3, int64 | 616.5 | 223.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,495.3 | 902.3 | 2.77× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 14,163.6 | 5,118.2 | 2.77× faster |
| remainder | 3 elements | 272.6 | 98.5 | 2.77× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,332,820.0 | 1,204,000.0 | 2.77× faster |
| matmul | 1,024 elements | 907.9 | 328.0 | 2.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 535.7 | 193.5 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,500.0 | 2.77× faster |
| operator.floordiv | 1,024 elements | 1,423.8 | 513.3 | 2.77× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 616.8 | 222.3 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.3 | 238.3 | 2.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 532.3 | 191.6 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 14,145.5 | 5,090.9 | 2.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 619.0 | 222.7 | 2.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,500.0 | 2.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,500.0 | 2.78× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 101,656.5 | 36,554.0 | 2.78× faster |
| Output reuse: fmin | 8 × 3, float64 | 342.5 | 123.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,243.0 | 2,599.5 | 2.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 538.2 | 193.2 | 2.79× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.2 | 182.5 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.9 | 216.4 | 2.79× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.9 | 182.4 | 2.79× faster |
| Output reuse: add | 8 × 3, float64 | 340.5 | 122.0 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 237.1 | 2.79× faster |
| allclose | 1,024 elements | 11,821.3 | 4,229.8 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,150.0 | 2,200.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 655.5 | 234.4 | 2.80× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,521.8 | 1,616.8 | 2.80× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,016.0 | 1,793.2 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 129,925.2 | 46,399.0 | 2.80× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,537.3 | 1,620.2 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 606.3 | 216.4 | 2.80× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,772.0 | 2,774.0 | 2.80× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,922.0 | 686.0 | 2.80× faster |
| eye | 2 × 2 | 725.5 | 258.7 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 236.7 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 662.1 | 235.9 | 2.81× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,517.3 | 79,267.5 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 387.1 | 137.9 | 2.81× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.2 | 172.1 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 235.9 | 2.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.4 | 191.0 | 2.81× faster |
| flip | 3 elements | 352.5 | 125.5 | 2.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,921.5 | 683.7 | 2.81× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,456.2 | 1,585.5 | 2.81× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,679.0 | 952.0 | 2.81× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 240,212.3 | 85,283.0 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.8 | 236.7 | 2.82× faster |
| flip | 1,024 elements | 353.2 | 125.3 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,993.5 | 1,061.2 | 2.82× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 129,693.5 | 45,974.0 | 2.82× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,600.7 | 1,276.0 | 2.82× faster |
| eye | 32 × 32 | 1,022.0 | 362.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,537.3 | 1,606.3 | 2.82× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 260,779.2 | 92,297.0 | 2.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| Output reuse: divide | 8 × 3, float64 | 333.5 | 118.0 | 2.83× faster |
| diag | 3 elements | 733.8 | 259.5 | 2.83× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 247,404.0 | 87,494.3 | 2.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 623.5 | 220.5 | 2.83× faster |
| Array method: prod | 3 elements | 459.8 | 162.5 | 2.83× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,064.7 | 46,314.0 | 2.83× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,016.7 | 3,183.3 | 2.83× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,666.7 | 95,466.7 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.1 | 235.9 | 2.84× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,341.0 | 1,530.5 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 256.7 | 90.5 | 2.84× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,191.2 | 3,944.5 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,274.5 | 1,859.0 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 383.6 | 135.2 | 2.84× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,252.8 | 1,498.2 | 2.84× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,518.2 | 45,956.5 | 2.84× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,949.0 | 46,096.5 | 2.84× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,341.0 | 1,528.0 | 2.84× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,006.0 | 706.0 | 2.84× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,600.0 | 48,400.0 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,500.0 | 2.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 540.2 | 189.9 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 382.4 | 134.4 | 2.85× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,938.3 | 1,735.0 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.5 | 235.2 | 2.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,008.7 | 1,758.3 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,443.0 | 1,909.7 | 2.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,419.5 | 497.9 | 2.85× faster |
| column stack | 3 elements | 1,266.8 | 443.7 | 2.85× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,754.8 | 1,314.8 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,009.2 | 1,402.7 | 2.86× faster |
| arange: float dtype | 576 elements | 457.5 | 160.0 | 2.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 684.8 | 239.5 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,300.0 | 2.86× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,048.7 | 45,808.2 | 2.86× faster |
| sort | 3 elements, non-monotonic | 591.2 | 206.5 | 2.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 685.2 | 239.1 | 2.87× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 530.5 | 185.0 | 2.87× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,456.5 | 856.5 | 2.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 683.6 | 238.3 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.1 | 2,300.0 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.1 | 2,300.0 | 2.87× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,457.7 | 856.3 | 2.87× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,524.5 | 1,227.5 | 2.87× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 676.2 | 235.5 | 2.87× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 825.7 | 287.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,094.7 | 1,772.0 | 2.88× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,800.0 | 5,495.0 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,401.7 | 1,877.3 | 2.88× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,285,760.0 | 1,141,780.0 | 2.88× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,969.6 | 1,378.3 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,407.7 | 1,877.3 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,352.7 | 816.0 | 2.88× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,162.0 | 35,773.2 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,093.8 | 725.8 | 2.88× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 396,900.0 | 137,580.0 | 2.88× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,260.0 | 1,130.0 | 2.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,054.5 | 2,444.0 | 2.89× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,981.0 | 1,725.0 | 2.89× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 271,994.8 | 94,189.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,120.7 | 1,079.2 | 2.89× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,416.0 | 1,527.0 | 2.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 414.6 | 143.3 | 2.89× faster |
| Output reuse: subtract | 8 × 3, float64 | 335.5 | 115.8 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,160.9 | 745.3 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,027.3 | 699.2 | 2.90× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 267,503.0 | 92,249.3 | 2.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,974.2 | 35,509.8 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,032.8 | 700.8 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,286.7 | 1,133.0 | 2.90× faster |
| Output reuse: remainder | 8 × 3, float64 | 559.3 | 192.8 | 2.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.5 | 184.4 | 2.90× faster |
| 3D vector subtraction | pre-existing rows | 260.9 | 89.8 | 2.90× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 268,556.3 | 92,412.0 | 2.91× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,962.0 | 675.0 | 2.91× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,851,860.0 | 637,080.0 | 2.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,257.8 | 1,464.5 | 2.91× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,010.3 | 691.3 | 2.91× faster |
| 3D vector component-wise division | pre-existing rows | 256.1 | 88.1 | 2.91× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,600.0 | 550.0 | 2.91× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,443.5 | 1,527.0 | 2.91× faster |
| integer power | 1,024 elements, int64 | 1,301.2 | 446.9 | 2.91× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,969.0 | 676.0 | 2.91× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,280.0 | 1,469.0 | 2.91× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,083.8 | 1,744.7 | 2.91× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 263,748.3 | 90,484.3 | 2.91× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,436,800.0 | 1,178,520.0 | 2.92× faster |
| count nonzero | 128 values, packed bool | 195.5 | 67.0 | 2.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,944.5 | 666.4 | 2.92× faster |
| integer pow | 1,024 elements, int64 | 1,306.5 | 447.2 | 2.92× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 620,040.0 | 212,220.0 | 2.92× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 770.0 | 2.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,114.2 | 1,745.7 | 2.93× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,246.8 | 3,494.8 | 2.93× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,968.4 | 1,012.3 | 2.93× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,943.9 | 1,003.5 | 2.93× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,926.0 | 997.3 | 2.93× faster |
| linalg.norm | 1,024 elements | 1,210.2 | 412.4 | 2.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,750.1 | 2,300.0 | 2.93× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,181.0 | 7,557.7 | 2.93× faster |
| Array method: astype | 1,024 elements | 630.3 | 214.6 | 2.94× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,416.5 | 59,724.2 | 2.94× faster |
| matmul | 3 elements | 464.2 | 158.0 | 2.94× faster |
| 2D vector addition | existing row, tuple as right operand | 416.9 | 141.9 | 2.94× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,372.0 | 1,487.7 | 2.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.8 | 88.7 | 2.94× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,492.5 | 1,528.0 | 2.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 338.3 | 115.0 | 2.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,348.2 | 1,478.0 | 2.94× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,793.0 | 3,667.2 | 2.94× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,875.3 | 59,409.5 | 2.94× faster |
| 3D vector addition | pre-existing rows | 261.5 | 88.8 | 2.95× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,287.2 | 775.7 | 2.95× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 271,465.2 | 92,012.7 | 2.95× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,154.8 | 92,215.3 | 2.95× faster |
| 2D vector subtraction | pre-existing rows | 261.2 | 88.4 | 2.96× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,294.1 | 4,151.6 | 2.96× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,449.5 | 1,838.3 | 2.96× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,608.3 | 1,554.2 | 2.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,992.2 | 1,683.3 | 2.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,240.6 | 1,092.2 | 2.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 785.0 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 547.7 | 184.4 | 2.97× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,612.5 | 1,550.0 | 2.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.3 | 87.4 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,300.0 | 2.98× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 442.3 | 148.5 | 2.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,230.5 | 1,754.5 | 2.98× faster |
| clip | 1,024 elements | 1,931.7 | 647.7 | 2.98× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,332.3 | 7,484.0 | 2.98× faster |
| 2D vector addition | pre-existing rows | 260.7 | 87.4 | 2.98× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,566.7 | 1,529.2 | 2.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 4,250.0 | 2.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,434.2 | 479.5 | 2.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.9 | 142.1 | 2.99× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,612.5 | 1,541.7 | 2.99× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 677.0 | 226.2 | 2.99× faster |
| integer divide | 3 elements, int64 | 513.5 | 171.6 | 2.99× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 275,929.0 | 92,136.8 | 2.99× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,023.8 | 1,009.5 | 3.00× faster |
| Output reuse: copysign | 8 × 3, float64 | 336.3 | 112.2 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 674.0 | 225.0 | 3.00× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,180.0 | 10,740.0 | 3.00× faster |
| Array method: any | 3 elements | 760.5 | 253.8 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,249.0 | 4,418.0 | 3.00× faster |
| squared distance | 1,024 elements | 1,340.5 | 447.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,599.9 | 1,200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,599.9 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,999.9 | 2,000.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,127.3 | 1,709.1 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 499.9 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 678.9 | 226.2 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,277.0 | 1,091.4 | 3.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 414.1 | 137.9 | 3.00× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,254.3 | 4,412.5 | 3.00× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,111.7 | 110,167.0 | 3.01× faster |
| 2D vector addition | existing row, tuple as left operand | 416.6 | 138.3 | 3.01× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 745.0 | 3.01× faster |
| operator.left shift | 3 elements | 258.9 | 85.9 | 3.01× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,036.5 | 16,930.7 | 3.01× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,657.0 | 110,272.5 | 3.02× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,606.5 | 1,526.5 | 3.02× faster |
| 2D vector subtraction | existing row, tuple as left operand | 421.9 | 139.7 | 3.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,694.5 | 561.0 | 3.02× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,501.3 | 3,474.2 | 3.02× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,348.0 | 2,428.5 | 3.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,095.5 | 1,683.8 | 3.03× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,138.3 | 9,296.8 | 3.03× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 37,333.3 | 12,333.3 | 3.03× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,750.0 | 908.3 | 3.03× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,660.0 | 10,780.0 | 3.03× faster |
| operator.right shift | 3 elements | 258.6 | 85.3 | 3.03× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 442.0 | 145.8 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,955.2 | 1,304.0 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,098.0 | 690.6 | 3.04× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.1 | 179.7 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 5,000.0 | 3.04× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 518,640.0 | 170,500.0 | 3.04× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,715.8 | 564.0 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,087.1 | 685.9 | 3.04× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 442.7 | 145.5 | 3.04× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 407.9 | 134.0 | 3.04× faster |
| copy | 3 elements | 330.5 | 108.5 | 3.05× faster |
| column stack | 1,024 elements | 2,268.7 | 744.8 | 3.05× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.4 | 86.8 | 3.05× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,707.0 | 560.3 | 3.05× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,164.9 | 710.5 | 3.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 443.1 | 145.3 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,095.3 | 686.7 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 4,850.0 | 3.05× faster |
| integer operator.bitwise or | 3 elements, int64 | 260.4 | 85.3 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.4 | 720.3 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| integer operator.equal | 3 elements, int64 | 261.6 | 85.6 | 3.06× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 271,100.0 | 88,700.0 | 3.06× faster |
| integer true divide | 3 elements, int64 | 523.4 | 171.2 | 3.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,035.5 | 8,499.3 | 3.06× faster |
| operator.xor | 3 elements | 260.7 | 85.0 | 3.07× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 282,015.8 | 91,862.3 | 3.07× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,203.5 | 717.5 | 3.07× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 245,689.5 | 79,983.7 | 3.07× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,091.2 | 680.8 | 3.07× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 548.4 | 178.5 | 3.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,450.0 | 4,050.0 | 3.07× faster |
| integer operator.not equal | 3 elements, int64 | 263.1 | 85.6 | 3.08× faster |
| integer operator.less equal | 3 elements, int64 | 262.9 | 85.5 | 3.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 640.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,187.1 | 709.8 | 3.08× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 227,634.2 | 73,867.5 | 3.08× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,212.3 | 6,234.4 | 3.08× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,006.0 | 1,299.8 | 3.08× faster |
| integer operator.subtract | 3 elements, int64 | 258.8 | 84.0 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,657.8 | 4,426.2 | 3.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,175.2 | 1,029.0 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,643.0 | 4,420.7 | 3.09× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 340,396.5 | 110,153.0 | 3.09× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 812.0 | 262.7 | 3.09× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,956.7 | 1,601.7 | 3.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 904.5 | 292.0 | 3.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.4 | 144.4 | 3.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,641.0 | 74,111.3 | 3.10× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,127.3 | 1,654.5 | 3.10× faster |
| 3D vector addition | existing row, tuple as right operand | 444.2 | 143.3 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,099.9 | 1,000.0 | 3.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 4,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| integer operator.less | 3 elements, int64 | 263.2 | 84.9 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 4,899.9 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,800.0 | 3.10× faster |
| integer operator.greater | 3 elements, int64 | 265.5 | 85.5 | 3.11× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,607.5 | 2,127.5 | 3.11× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,424.7 | 1,424.5 | 3.11× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,043.0 | 657.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 17,057.3 | 5,479.3 | 3.11× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 436.8 | 140.2 | 3.11× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,453.0 | 787.0 | 3.12× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,968.5 | 631.5 | 3.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| integer operator.add | 3 elements, int64 | 260.4 | 83.5 | 3.12× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 329,713.5 | 105,715.3 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,900.0 | 3.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,190.5 | 1,021.5 | 3.12× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,681.0 | 1,498.5 | 3.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,390.6 | 1,085.2 | 3.12× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,572.6 | 2,743.5 | 3.12× faster |
| integer operator.greater equal | 3 elements, int64 | 267.5 | 85.6 | 3.12× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 111,221.0 | 35,568.5 | 3.13× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 230,182.5 | 73,576.2 | 3.13× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,428.7 | 775.8 | 3.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 300.0 | 3.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 300.0 | 3.13× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,423.6 | 6,197.9 | 3.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 712.5 | 227.3 | 3.13× faster |
| integer operator.multiply | 3 elements, int64 | 260.5 | 83.1 | 3.13× faster |
| logical and | 1,024 elements | 1,023.7 | 326.4 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,804.2 | 60,191.0 | 3.14× faster |
| random.rand | 1,024 elements | 3,847.7 | 1,226.5 | 3.14× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 713.3 | 227.3 | 3.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,914.8 | 4,433.6 | 3.14× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 334,887.0 | 106,698.8 | 3.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,069.0 | 106,080.5 | 3.14× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,652.8 | 526.0 | 3.14× faster |
| floor divide | 1,024 elements | 7,485.1 | 2,381.4 | 3.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 413.5 | 131.5 | 3.14× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,195.0 | 60,185.5 | 3.14× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 606.0 | 192.7 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,350.0 | 1,700.0 | 3.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 340.0 | 3.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.2 | 141.7 | 3.15× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,394.3 | 60,111.7 | 3.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,994.1 | 632.8 | 3.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,236.5 | 106,323.5 | 3.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,505.3 | 477.0 | 3.16× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 289,326.0 | 91,682.3 | 3.16× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,750.0 | 870.8 | 3.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 4,050.0 | 3.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,507.5 | 59,913.5 | 3.16× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,193.7 | 692.8 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,850.0 | 899.9 | 3.17× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 338,305.5 | 106,793.5 | 3.17× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,437.0 | 1,400.2 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 4,700.0 | 3.17× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 291,814.5 | 91,993.5 | 3.17× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,843.7 | 4,674.8 | 3.18× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 823.3 | 259.2 | 3.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.6 | 140.9 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.6 | 136.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 249,126.0 | 78,058.5 | 3.19× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 104,248.3 | 32,655.5 | 3.19× faster |
| less equal | 1,024 elements | 593.9 | 185.9 | 3.19× faster |
| equal | 1,024 elements | 595.6 | 186.5 | 3.19× faster |
| 3D vector addition | existing row, tuple as left operand | 447.9 | 140.1 | 3.20× faster |
| not equal | 1,024 elements | 593.1 | 185.4 | 3.20× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,945.0 | 608.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 250,068.2 | 78,102.3 | 3.20× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,634.7 | 6,437.5 | 3.21× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,826.2 | 1,193.0 | 3.21× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,090.0 | 2,210.0 | 3.21× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 112,359.2 | 35,017.2 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 171.9 | 3.21× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 193,080.0 | 60,140.0 | 3.21× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,114.0 | 657.9 | 3.21× faster |
| random.rand | 3 elements | 429.0 | 133.5 | 3.21× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,095.7 | 1,584.6 | 3.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,540.0 | 31,880.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 9,535.3 | 2,958.7 | 3.22× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,103.8 | 962.5 | 3.22× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,495,680.0 | 1,083,920.0 | 3.23× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 340,782.0 | 105,611.0 | 3.23× faster |
| array equiv | 3 elements | 1,082.0 | 335.0 | 3.23× faster |
| greater | 1,024 elements | 599.1 | 185.5 | 3.23× faster |
| diff | 3 elements | 1,302.0 | 403.0 | 3.23× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,476.9 | 456.9 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,192.2 | 678.1 | 3.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 730.0 | 3.23× faster |
| greater equal | 1,024 elements | 600.4 | 185.5 | 3.24× faster |
| linalg.det | 32 × 32 | 6,312.9 | 1,949.8 | 3.24× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,284.7 | 34,368.3 | 3.24× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,943.0 | 600.0 | 3.24× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,595.2 | 34,458.0 | 3.24× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 103,200.0 | 31,840.0 | 3.24× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.1 | 3,300.0 | 3.24× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 642.3 | 198.0 | 3.24× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,249.5 | 34,581.0 | 3.25× faster |
| trace | 32 × 32 | 730.0 | 224.7 | 3.25× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,225.8 | 377.3 | 3.25× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,943.0 | 598.0 | 3.25× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,720.0 | 1,143.5 | 3.25× faster |
| operator.matmul | 1,024 elements | 940.5 | 289.0 | 3.25× faster |
| determinant | 32 × 32 | 6,310.4 | 1,938.4 | 3.26× faster |
| array equal | 3 elements | 910.7 | 279.7 | 3.26× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,837.5 | 81,329.7 | 3.26× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,741.8 | 1,149.0 | 3.26× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,981.0 | 608.0 | 3.26× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,090.3 | 1,869.0 | 3.26× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,108.3 | 953.5 | 3.26× faster |
| less | 1,024 elements | 598.3 | 183.5 | 3.26× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,989.0 | 610.0 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,360.0 | 3.26× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,851.0 | 34,234.0 | 3.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 560.0 | 3.27× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,961.0 | 600.0 | 3.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,750.0 | 3,900.0 | 3.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 437.0 | 133.5 | 3.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 3,850.0 | 3.27× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 70,266.7 | 21,466.6 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,072.3 | 632.8 | 3.27× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,975.0 | 603.0 | 3.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.0 | 167.2 | 3.28× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,608.2 | 102,640.2 | 3.28× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 332,771.8 | 101,461.0 | 3.28× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,808.0 | 31,648.5 | 3.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,900.0 | 3.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,900.0 | 3.28× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,658.2 | 34,318.7 | 3.28× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 96,475.0 | 29,381.5 | 3.28× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,642.7 | 33,982.5 | 3.29× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,380.0 | 10,760.0 | 3.29× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,079.5 | 936.3 | 3.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,550.0 | 3.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 3,950.0 | 3.29× faster |
| isclose | 1,024 elements | 10,620.2 | 3,225.8 | 3.29× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,360.0 | 10,740.0 | 3.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 267,089.0 | 81,017.0 | 3.30× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 268,766.5 | 81,524.7 | 3.30× faster |
| rollaxis | 1 × 3 | 511.0 | 155.0 | 3.30× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,721.5 | 80,879.5 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 673.0 | 203.9 | 3.30× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,007.0 | 608.0 | 3.30× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,733.3 | 525.0 | 3.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.8 | 166.8 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 442.6 | 133.8 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 550.0 | 3.31× faster |
| repeat | 1,024 elements | 1,731.5 | 523.2 | 3.31× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 334,049.8 | 100,939.7 | 3.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 351.0 | 106.0 | 3.31× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.1 | 3,199.9 | 3.31× faster |
| Arguments: searchsorted right | 8 elements | 627.7 | 189.5 | 3.31× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,465.0 | 101,242.5 | 3.31× faster |
| vstack | 1,024 elements | 1,892.0 | 571.0 | 3.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 335,425.2 | 101,060.5 | 3.32× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,131.6 | 642.1 | 3.32× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,049.2 | 918.5 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,650.0 | 1,700.0 | 3.32× faster |
| rollaxis | 16 × 64 | 513.5 | 154.5 | 3.32× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,109.7 | 333.7 | 3.33× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,834.8 | 1,153.0 | 3.33× faster |
| count nonzero | 1,024 elements | 582.2 | 175.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,012.9 | 604.7 | 3.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 334,186.8 | 100,389.5 | 3.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,307.8 | 693.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,999.9 | 600.0 | 3.33× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,399,500.0 | 419,860.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 150.0 | 3.33× faster |
| Output reuse: maximum | 8 × 3, float64 | 346.0 | 103.7 | 3.33× faster |
| count nonzero | 16,384 values, packed bool | 777.5 | 232.8 | 3.34× faster |
| logical or | 1,024 elements | 1,028.1 | 307.4 | 3.34× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 661.3 | 197.7 | 3.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,991.4 | 594.5 | 3.35× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 126,633.3 | 37,800.0 | 3.35× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 338,701.2 | 101,089.7 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,998.0 | 596.1 | 3.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,325.4 | 693.7 | 3.35× faster |
| diff | 1,024 elements | 1,590.0 | 474.3 | 3.35× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,162.5 | 7,200.0 | 3.36× faster |
| random.uniform | 1,024 elements | 4,652.5 | 1,385.5 | 3.36× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 137,700.0 | 41,000.0 | 3.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,900.0 | 3.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 3,899.9 | 3.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,044.6 | 906.2 | 3.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 338,924.5 | 100,806.7 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,647.8 | 80,725.8 | 3.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.6 | 197.7 | 3.37× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,002,771.0 | 297,698.3 | 3.37× faster |
| logical xor | 1,024 elements | 918.1 | 272.5 | 3.37× faster |
| trace | 1 × 3 | 708.5 | 210.2 | 3.37× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,436.7 | 1,612.8 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 695.3 | 206.3 | 3.37× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 337,137.7 | 99,948.2 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 370.0 | 3.38× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.0 | 550.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,323.6 | 1,277.9 | 3.38× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,512.5 | 7,237.5 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,300.0 | 3.39× faster |
| Arguments: unique equal nan | 512 elements | 7,705.0 | 2,270.0 | 3.39× faster |
| ravel multi index | 3 elements | 632.5 | 186.2 | 3.40× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,354.5 | 19,825.5 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,925.4 | 566.4 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,350.0 | 4,220.0 | 3.40× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 37,333.3 | 10,966.7 | 3.40× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,625.0 | 7,225.0 | 3.41× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,163,700.0 | 1,220,940.0 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 706.6 | 207.0 | 3.41× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 622.3 | 182.0 | 3.42× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 376,795.5 | 110,210.0 | 3.42× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,920.2 | 561.3 | 3.42× faster |
| identity | 32 × 32 | 1,343.5 | 392.5 | 3.42× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,800.0 | 5,200.0 | 3.42× faster |
| positive | 1,024 elements | 643.7 | 188.0 | 3.42× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,162.5 | 7,050.0 | 3.43× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 600.0 | 175.0 | 3.43× faster |
| Output reuse: logical not | 512 × 3, float64 | 791.2 | 230.8 | 3.43× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,126.5 | 1,494.9 | 3.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 276,451.3 | 80,596.5 | 3.43× faster |
| broadcast arrays | 3 elements | 852.5 | 248.5 | 3.43× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,150.0 | 1,500.0 | 3.43× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,451.7 | 422.8 | 3.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,900.0 | 3.44× faster |
| Output reuse: positive | 512 × 3, float64 | 745.2 | 216.8 | 3.44× faster |
| integer operator.matmul | 3 elements, int64 | 474.2 | 137.9 | 3.44× faster |
| squared length | 16,384 values, packed bool | 777.3 | 225.7 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,590.7 | 1,038.5 | 3.46× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,612.0 | 10,005.0 | 3.46× faster |
| dot | 1,024 elements | 831.8 | 240.3 | 3.46× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,987.5 | 7,212.5 | 3.46× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 611.7 | 176.6 | 3.46× faster |
| all | 1,024 elements | 1,574.9 | 454.2 | 3.47× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,000.0 | 1,441.7 | 3.47× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,219.6 | 351.5 | 3.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,932.7 | 1,133.0 | 3.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,025.0 | 581.6 | 3.48× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 179.7 | 51.6 | 3.48× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 185.2 | 53.1 | 3.49× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,342,580.0 | 959,040.0 | 3.49× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,126,900.0 | 610,060.0 | 3.49× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 244,240.0 | 70,040.0 | 3.49× faster |
| broadcast arrays | 1,024 elements | 854.5 | 244.2 | 3.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 200.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.9 | 156.2 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,021.1 | 577.3 | 3.50× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,019.0 | 861.9 | 3.50× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 5,666.7 | 3.51× faster |
| inner | 1,024 elements | 966.7 | 275.5 | 3.51× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 603.1 | 171.9 | 3.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 255.0 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,181.2 | 906.2 | 3.51× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 617.6 | 175.8 | 3.51× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,001.5 | 569.5 | 3.51× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,698.0 | 766.4 | 3.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 639.1 | 181.2 | 3.53× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,306.0 | 1,221.0 | 3.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,096.9 | 594.5 | 3.53× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,129.6 | 6,839.4 | 3.53× faster |
| Output reuse: mean | 512 × 3, float64 | 5,277.5 | 1,495.7 | 3.53× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,975.0 | 7,075.0 | 3.53× faster |
| vecdot | 3 elements | 465.3 | 131.7 | 3.53× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 25,262.5 | 7,150.0 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,205.0 | 3.54× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,905.3 | 821.1 | 3.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,976.6 | 558.6 | 3.54× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,346.0 | 1,227.5 | 3.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 644.5 | 182.0 | 3.54× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 192,300.0 | 54,300.0 | 3.54× faster |
| coplanar: integer points | 10,000 elements | 66,344.5 | 18,721.7 | 3.54× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 69,633.3 | 19,633.3 | 3.55× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,831.6 | 796.5 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 899.9 | 3.56× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.3 | 232.0 | 3.56× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,921.1 | 821.1 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 646.9 | 181.6 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,397.7 | 672.7 | 3.56× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,208.0 | 899.2 | 3.57× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,800.0 | 6,950.0 | 3.57× faster |
| Arguments: full dtype | 8 × 3, int64 | 623.0 | 174.5 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,033.6 | 569.1 | 3.57× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,914.8 | 535.3 | 3.58× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,872.8 | 1,082.3 | 3.58× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,545.3 | 6,854.2 | 3.58× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,316.7 | 2,600.0 | 3.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,833.3 | 5,533.3 | 3.58× faster |
| logical not | 1,024 elements | 685.9 | 191.3 | 3.59× faster |
| Output reuse: equal | 8 × 3, float64 | 350.5 | 97.8 | 3.59× faster |
| Arguments: take clip | 8 × 3, float64 | 691.0 | 192.5 | 3.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 350.0 | 97.5 | 3.59× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,403,740.0 | 948,020.0 | 3.59× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,006.7 | 558.8 | 3.59× faster |
| Output reuse: less | 8 × 3, float64 | 348.5 | 97.0 | 3.59× faster |
| ix | 1,024 elements | 1,489.5 | 414.4 | 3.59× faster |
| Array protocol: iter | 3 int64 elements | 389.7 | 108.3 | 3.60× faster |
| Output reuse: less equal | 8 × 3, float64 | 348.3 | 96.8 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 649.6 | 180.5 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 749.9 | 3.60× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,766.5 | 1,045.0 | 3.60× faster |
| interp.unordered | 3 elements | 645.5 | 179.0 | 3.61× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,855.5 | 514.5 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 659.4 | 182.8 | 3.61× faster |
| array equiv | 1,024 elements | 1,517.0 | 420.2 | 3.61× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,861.0 | 515.0 | 3.61× faster |
| vstack | 3 elements | 1,343.5 | 371.7 | 3.61× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,886.5 | 1,075.3 | 3.61× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,784.5 | 1,046.5 | 3.62× faster |
| Output reuse: not equal | 8 × 3, float64 | 349.0 | 96.5 | 3.62× faster |
| divmod | 3 elements | 599.3 | 165.6 | 3.62× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,738.2 | 1,032.5 | 3.62× faster |
| Output reuse: prod | 512 × 3, float64 | 3,788.5 | 1,046.2 | 3.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,760.3 | 62,011.8 | 3.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,365.4 | 376.6 | 3.63× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,110.2 | 582.0 | 3.63× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,831.6 | 780.7 | 3.63× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,202.3 | 331.3 | 3.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,002.7 | 2,480.5 | 3.63× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,922.5 | 1,356.0 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,053.5 | 565.6 | 3.63× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,449.3 | 61,815.3 | 3.63× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,802.5 | 1,047.0 | 3.63× faster |
| flatnonzero | 3 elements | 722.7 | 198.8 | 3.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,502.0 | 686.7 | 3.64× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 387,319.3 | 106,300.2 | 3.64× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,800.0 | 3,512.5 | 3.64× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,360.2 | 922.0 | 3.64× faster |
| identity | 2 × 2 | 1,050.2 | 288.0 | 3.65× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 243,160.0 | 66,660.0 | 3.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.5 | 149.2 | 3.65× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,866.7 | 3.65× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.1 | 2,900.0 | 3.66× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,314.8 | 906.7 | 3.66× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,473.8 | 403.1 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 611.3 | 167.2 | 3.66× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 233,020.0 | 63,720.0 | 3.66× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,578.0 | 978.2 | 3.66× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,972.5 | 539.3 | 3.66× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,830.0 | 1,047.0 | 3.66× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,333.3 | 2,550.0 | 3.66× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,523.5 | 962.0 | 3.66× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,725.0 | 470.8 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,082.8 | 2,478.9 | 3.66× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,814.2 | 2,678.3 | 3.66× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,519.9 | 687.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,299.9 | 900.0 | 3.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 189.1 | 51.6 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,832.8 | 1,045.3 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,303.1 | 900.8 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,057.0 | 560.9 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,824.2 | 1,042.2 | 3.67× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 232,940.0 | 63,480.0 | 3.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 643.7 | 175.4 | 3.67× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,247.8 | 3,335.5 | 3.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 542.2 | 147.7 | 3.67× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,181.3 | 866.0 | 3.67× faster |
| integer operator.true divide | 3 elements, int64 | 535.6 | 145.7 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 611.7 | 166.4 | 3.68× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,259.7 | 3,335.0 | 3.68× faster |
| squared length | 128 values, stepped bool | 242.7 | 66.0 | 3.68× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,083.7 | 55,740.5 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 615.6 | 167.2 | 3.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,837.9 | 1,042.2 | 3.68× faster |
| Output reuse: greater | 8 × 3, float64 | 350.0 | 95.0 | 3.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 544.9 | 147.7 | 3.69× faster |
| array equal | 1,024 elements | 1,338.0 | 362.5 | 3.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,098.8 | 568.4 | 3.69× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,144.3 | 55,003.5 | 3.69× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,554.7 | 55,322.8 | 3.70× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,009.0 | 1,354.5 | 3.70× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 185.2 | 50.0 | 3.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.7 | 180.5 | 3.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,299.9 | 1,700.0 | 3.71× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,920.2 | 8,343.2 | 3.71× faster |
| ix | 3 elements | 1,490.8 | 402.0 | 3.71× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 724.5 | 195.2 | 3.71× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,578.2 | 964.0 | 3.71× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,176.3 | 855.3 | 3.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 548.4 | 147.7 | 3.71× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,657.0 | 446.0 | 3.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.0 | 148.4 | 3.72× faster |
| distance | 1,024 elements | 1,814.4 | 487.8 | 3.72× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,184.7 | 856.0 | 3.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 614.1 | 164.8 | 3.73× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 192.2 | 51.6 | 3.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,318.7 | 889.8 | 3.73× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,106.2 | 296.2 | 3.73× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,969.2 | 527.2 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,087.1 | 558.6 | 3.74× faster |
| Output reuse: round | 512 × 3, float64 | 815.7 | 218.3 | 3.74× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,730.2 | 998.0 | 3.74× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 660.9 | 176.6 | 3.74× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,179.0 | 1,650.0 | 3.74× faster |
| squared length | 1,024 elements | 861.5 | 230.0 | 3.74× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,528.2 | 408.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,598.4 | 692.2 | 3.75× faster |
| full like | 3 elements | 643.2 | 171.2 | 3.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,099.6 | 558.6 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,359.8 | 893.8 | 3.76× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,747.4 | 729.8 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,555.0 | 1,475.0 | 3.77× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,179.2 | 843.5 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,828.1 | 1,280.7 | 3.77× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,652.0 | 438.0 | 3.77× faster |
| cross | 1,024 × 3 | 16,917.0 | 4,480.3 | 3.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,580.0 | 947.5 | 3.78× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,659.0 | 439.0 | 3.78× faster |
| where | 3 elements | 490.3 | 129.7 | 3.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,274.8 | 55,315.5 | 3.78× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 741,718.5 | 196,021.0 | 3.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.8 | 176.6 | 3.79× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,852.6 | 1,280.7 | 3.79× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,200.0 | 1,900.0 | 3.79× faster |
| interp | 3 elements | 645.2 | 170.0 | 3.80× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,589,840.0 | 1,208,780.0 | 3.80× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,721.5 | 979.3 | 3.80× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,199.7 | 841.8 | 3.80× faster |
| Arguments: full like dtype | 8 × 3, int64 | 785.0 | 206.5 | 3.80× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,781.2 | 993.5 | 3.81× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,729.5 | 979.5 | 3.81× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 137,466.7 | 36,066.7 | 3.81× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,694.0 | 444.0 | 3.82× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,983.8 | 29,342.2 | 3.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,424.2 | 896.9 | 3.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 4,480.0 | 3.82× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 5,000.0 | 1,308.3 | 3.82× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,250.3 | 1,110.3 | 3.83× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,070.0 | 800.0 | 3.84× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,566.7 | 927.8 | 3.84× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,619.3 | 680.7 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,522.3 | 2,472.7 | 3.85× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,656.5 | 54,676.0 | 3.85× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,277.2 | 331.5 | 3.85× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,747.0 | 972.5 | 3.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,750.0 | 3.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,461.0 | 379.0 | 3.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 267,780.0 | 69,460.0 | 3.86× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,535.0 | 28,920.7 | 3.86× faster |
| Array protocol: iter | 1,024 int64 elements | 19,280.0 | 4,998.3 | 3.86× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,775.0 | 978.0 | 3.86× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,798.2 | 724.6 | 3.86× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,708.0 | 960.0 | 3.86× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,200.0 | 1,862.5 | 3.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,312.9 | 856.3 | 3.87× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,658.0 | 5,079.2 | 3.87× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,330,420.0 | 602,040.0 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,493,220.0 | 901,280.0 | 3.88× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,249.5 | 837.5 | 3.88× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,902.0 | 490.0 | 3.88× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,173.8 | 816.5 | 3.89× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 238,454.0 | 61,342.2 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 683.6 | 175.8 | 3.89× faster |
| stack | 1,024 elements | 1,845.0 | 474.3 | 3.89× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,927.0 | 495.0 | 3.89× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,139.5 | 292.3 | 3.90× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,911.0 | 490.0 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,687.0 | 1,458.0 | 3.90× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 530.5 | 136.0 | 3.90× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,928.0 | 494.0 | 3.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 706.8 | 181.0 | 3.90× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 195.3 | 50.0 | 3.91× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,289.1 | 585.9 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 686.7 | 175.8 | 3.91× faster |
| full | 3 elements | 504.0 | 129.0 | 3.91× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,650.0 | 1,700.0 | 3.91× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,288.0 | 840.0 | 3.91× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,922.0 | 491.0 | 3.91× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,937.3 | 750.2 | 3.92× faster |
| logical and: int64 / int scalar first | 576 elements | 1,125.0 | 287.3 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 76,011.0 | 19,399.5 | 3.92× faster |
| argmax | 1,024 elements | 1,203.8 | 307.0 | 3.92× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 682,533.3 | 173,966.7 | 3.92× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,932.0 | 492.0 | 3.93× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 272,100.0 | 69,233.3 | 3.93× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,189.3 | 811.3 | 3.93× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 788.2 | 200.5 | 3.93× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,939.0 | 493.0 | 3.93× faster |
| Arguments: full like shape | 8 × 3, float64 | 790.0 | 200.8 | 3.94× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,968.0 | 500.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,880.7 | 731.6 | 3.94× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,083.2 | 783.0 | 3.94× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,233.3 | 4,366.7 | 3.95× faster |
| logical and: int64 / int scalar | 576 elements | 1,131.0 | 286.5 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 694.1 | 175.8 | 3.95× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,968.0 | 498.0 | 3.95× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,953.0 | 494.0 | 3.95× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,503.7 | 1,645.0 | 3.95× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 747.7 | 189.0 | 3.96× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 751.8 | 190.0 | 3.96× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,554,560.0 | 898,000.0 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,749.6 | 694.5 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,722.3 | 2,455.1 | 3.96× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,949.0 | 491.0 | 3.97× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,089.0 | 774.7 | 3.99× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,968.0 | 493.0 | 3.99× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,511.5 | 2,633.0 | 3.99× faster |
| Arguments: ones like shape | 8 × 3, float64 | 798.8 | 200.0 | 3.99× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,981.0 | 496.0 | 3.99× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,989.0 | 498.0 | 3.99× faster |
| in-place bitwise xor | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 390.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 399.9 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,792.0 | 696.0 | 4.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 683.6 | 170.3 | 4.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,192.8 | 795.0 | 4.02× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 258,880.0 | 64,460.0 | 4.02× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,516.5 | 9,825.0 | 4.02× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,161.5 | 288.7 | 4.02× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,330.0 | 827.7 | 4.02× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,940.4 | 729.8 | 4.03× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,336.5 | 827.5 | 4.03× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,801.5 | 694.0 | 4.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.4 | 767.6 | 4.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,106.6 | 768.8 | 4.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,358.2 | 828.9 | 4.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,231.6 | 303.9 | 4.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,322.7 | 573.0 | 4.05× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,497.3 | 8,968.0 | 4.07× faster |
| around | 1,024 elements | 882.8 | 216.7 | 4.07× faster |
| Array protocol: repr | 1,024 int64 elements | 15,845.0 | 3,888.2 | 4.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,327.7 | 571.1 | 4.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 691.0 | 169.5 | 4.08× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 8,200.0 | 4.08× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,433.3 | 8,200.0 | 4.08× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,949,720.0 | 477,960.0 | 4.08× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,103.5 | 10,071.3 | 4.08× faster |
| interp.unordered | 1,024 elements | 42,419.7 | 10,382.7 | 4.09× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 4,200.0 | 4.09× faster |
| searchsorted | 3 elements | 621.5 | 152.0 | 4.09× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,961,140.0 | 478,600.0 | 4.10× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,183.0 | 14,675.7 | 4.10× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 203,102.2 | 49,460.0 | 4.11× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 463.0 | 112.5 | 4.12× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,000.0 | 2,183.3 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 749.9 | 4.13× faster |
| Output reuse: argmax | 8 × 3, float64 | 605.0 | 146.2 | 4.14× faster |
| repeat | 3 elements | 597.5 | 144.2 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 645.5 | 155.8 | 4.14× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,095.0 | 745.8 | 4.15× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,575.0 | 5,912.5 | 4.16× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,587.5 | 5,912.5 | 4.16× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,387.5 | 5,862.5 | 4.16× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 447.3 | 107.5 | 4.16× faster |
| degrees | 1,024 elements | 1,215.7 | 292.2 | 4.16× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,021.7 | 49,024.0 | 4.16× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 724.5 | 174.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,412.5 | 5,850.0 | 4.17× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,895.2 | 1,890.5 | 4.18× faster |
| rad2deg | 1,024 elements | 1,220.0 | 292.1 | 4.18× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,942.9 | 1,900.0 | 4.18× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,360.5 | 42,880.0 | 4.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,264.1 | 780.1 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,270.7 | 781.3 | 4.19× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,257.5 | 42,796.5 | 4.19× faster |
| Array method: mean | 1,024 elements | 1,593.2 | 380.3 | 4.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,373.4 | 566.4 | 4.19× faster |
| Output reuse: argmin | 8 × 3, float64 | 614.0 | 146.5 | 4.19× faster |
| operator.matmul | 3 elements | 495.7 | 118.3 | 4.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,739.2 | 890.5 | 4.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,000.0 | 4.20× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 451.5 | 107.5 | 4.20× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,033.3 | 2,150.0 | 4.20× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,661.4 | 633.3 | 4.20× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,680.3 | 42,730.5 | 4.20× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,014.5 | 42,558.3 | 4.21× faster |
| cumsum | 1,024 elements | 4,263.0 | 1,013.0 | 4.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 400.5 | 95.0 | 4.22× faster |
| vecdot | 1,024 elements | 914.5 | 216.7 | 4.22× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,104.7 | 735.7 | 4.22× faster |
| Arguments: index range | 8 × 3, float64 | 1,222.0 | 289.5 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,513.5 | 832.0 | 4.22× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 345,753.3 | 81,770.8 | 4.23× faster |
| meshgrid | two 32-element vectors | 6,973.3 | 1,648.0 | 4.23× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,758.7 | 886.8 | 4.24× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,219.2 | 758.7 | 4.24× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,783.5 | 890.7 | 4.25× faster |
| Arguments: ones dtype | 8 × 3, int64 | 607.5 | 143.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| hypot | 1,024 elements | 3,043.6 | 715.8 | 4.25× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,905.5 | 448.0 | 4.25× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,522.8 | 11,878.0 | 4.25× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,754.8 | 880.8 | 4.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,371.1 | 790.6 | 4.26× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,088.5 | 724.2 | 4.26× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,668.0 | 391.0 | 4.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,384.0 | 792.6 | 4.27× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,515.5 | 5,504.0 | 4.27× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 397.5 | 93.0 | 4.27× faster |
| integer true divide | 1,024 elements, int64 | 1,688.7 | 395.0 | 4.27× faster |
| take | 3 elements | 605.5 | 141.5 | 4.28× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,038.1 | 709.5 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,533.5 | 825.0 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,405.1 | 794.1 | 4.29× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,711.0 | 398.0 | 4.30× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,219.0 | 980.2 | 4.30× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,033.3 | 704.8 | 4.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,744.5 | 869.9 | 4.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,747.7 | 870.3 | 4.31× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,612.7 | 374.5 | 4.31× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,200.5 | 973.2 | 4.32× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,097.0 | 717.2 | 4.32× faster |
| Array protocol: contains | 1,024 int64 elements | 1,132.0 | 262.0 | 4.32× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,701.0 | 393.0 | 4.33× faster |
| integer divide | 1,024 elements, int64 | 1,695.9 | 391.4 | 4.33× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 400.8 | 92.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,911.5 | 440.8 | 4.34× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,080.0 | 4.34× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,201.0 | 737.0 | 4.34× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,956.0 | 450.0 | 4.35× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,181.8 | 731.5 | 4.35× faster |
| Output reuse: right shift | 8 × 3, int64 | 396.0 | 91.0 | 4.35× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,712.7 | 393.5 | 4.35× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,709.7 | 391.8 | 4.36× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,450.0 | 790.0 | 4.37× faster |
| ptp | 1,024 elements | 1,632.3 | 373.3 | 4.37× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 401.3 | 91.8 | 4.37× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,697.0 | 388.0 | 4.37× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 370.0 | 4.38× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,934,820.0 | 897,940.0 | 4.38× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,222.5 | 23,514.5 | 4.39× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,154.5 | 1,172.7 | 4.40× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,745.8 | 851.3 | 4.40× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,234.2 | 961.8 | 4.40× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,965.0 | 446.0 | 4.41× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,127.3 | 1,163.6 | 4.41× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,777.2 | 857.0 | 4.41× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,734.5 | 393.5 | 4.41× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,758.3 | 625.0 | 4.41× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,231,740.0 | 505,380.0 | 4.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,502.3 | 566.4 | 4.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,480.5 | 46,033.5 | 4.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,618.0 | 592.2 | 4.42× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,096.0 | 699.5 | 4.43× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 72,323.0 | 16,339.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,559.3 | 803.5 | 4.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 699.2 | 157.8 | 4.43× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 281,580.0 | 63,540.0 | 4.43× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,589.0 | 1,035.5 | 4.43× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,473.8 | 332.3 | 4.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,627.0 | 592.2 | 4.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,385.5 | 537.5 | 4.44× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,744.0 | 392.5 | 4.44× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,038,380.0 | 233,680.0 | 4.44× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,256.5 | 957.3 | 4.45× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,741.7 | 391.7 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 313.8 | 70.5 | 4.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 400.8 | 90.0 | 4.45× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,556.8 | 23,025.3 | 4.45× faster |
| broadcast shapes | 1,024 elements | 841.8 | 188.7 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,641.0 | 592.2 | 4.46× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,640.5 | 1,040.2 | 4.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,510.2 | 561.3 | 4.47× faster |
| round | 1,024 elements | 838.9 | 187.5 | 4.47× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,790.5 | 22,977.0 | 4.47× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,745.0 | 390.0 | 4.47× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,402.5 | 9,913.3 | 4.48× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,340.0 | 1,190.0 | 4.49× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,284.5 | 8,308.5 | 4.49× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,054.3 | 22,935.5 | 4.49× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,573.2 | 794.7 | 4.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,580.5 | 796.0 | 4.50× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,020.5 | 17,344.0 | 4.50× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,421.3 | 45,220.3 | 4.50× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 226,933.4 | 50,433.3 | 4.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,699.0 | 377.5 | 4.50× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,890.7 | 22,852.3 | 4.50× faster |
| Array method: sum | 3 elements | 375.5 | 83.3 | 4.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,582.8 | 794.5 | 4.51× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,762.5 | 612.5 | 4.51× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,479.7 | 328.0 | 4.51× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 103,275.5 | 22,881.3 | 4.51× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,512.9 | 556.6 | 4.51× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,512.0 | 9,848.5 | 4.52× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,040.8 | 45,098.3 | 4.52× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,558.6 | 564.1 | 4.54× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 269,383.2 | 59,326.7 | 4.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,341.5 | 295.2 | 4.54× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,381.2 | 303.9 | 4.54× faster |
| broadcast shapes | 3 elements | 853.5 | 187.7 | 4.55× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 18,141.0 | 3,989.0 | 4.55× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,734,120.0 | 820,780.0 | 4.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,763.5 | 2,800.0 | 4.56× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,729.2 | 379.2 | 4.56× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,763.0 | 605.7 | 4.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,780.0 | 390.0 | 4.56× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,173.5 | 693.0 | 4.58× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 970,360.0 | 211,700.0 | 4.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,480.0 | 1,195.0 | 4.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,168.0 | 690.8 | 4.59× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 281,966.7 | 61,433.3 | 4.59× faster |
| sum | 1,024 elements | 1,092.2 | 237.9 | 4.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,165.3 | 689.5 | 4.59× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,044,660.0 | 227,500.0 | 4.59× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,678.5 | 365.0 | 4.60× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,533.3 | 14,900.0 | 4.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,512.5 | 4,237.5 | 4.60× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,692.0 | 367.0 | 4.61× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,096.0 | 671.0 | 4.61× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 567,800.0 | 122,966.7 | 4.62× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,541.5 | 8,772.0 | 4.62× faster |
| hstack | 1,024 elements | 1,527.7 | 330.4 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,219.1 | 263.3 | 4.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,650.0 | 4,237.5 | 4.64× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,043.9 | 1,084.2 | 4.65× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,509,420.0 | 323,840.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,167.7 | 678.5 | 4.67× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,711.8 | 365.3 | 4.69× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,094.7 | 1,086.0 | 4.69× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,234.0 | 262.9 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,230.5 | 262.1 | 4.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| around | 3 elements | 652.0 | 138.8 | 4.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,617.2 | 556.6 | 4.70× faster |
| moveaxis | 1 × 3 | 1,699.8 | 360.7 | 4.71× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 294.5 | 62.5 | 4.71× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 294.5 | 62.5 | 4.71× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 137,300.0 | 29,100.0 | 4.72× faster |
| argsort | 3 elements, non-monotonic | 762.2 | 161.5 | 4.72× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,218.6 | 257.7 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 951.6 | 200.8 | 4.74× faster |
| ravel multi index | 1,024 elements | 3,675.5 | 775.5 | 4.74× faster |
| moveaxis | 16 × 64 | 1,705.2 | 359.8 | 4.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,238.3 | 471.9 | 4.74× faster |
| indices | 32 × 32 | 2,290.0 | 482.8 | 4.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,422.7 | 720.3 | 4.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 290.6 | 60.9 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 957.0 | 200.4 | 4.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 1,470.0 | 4.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,497.8 | 730.7 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,494.5 | 728.0 | 4.80× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,242.0 | 2,129.5 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,343.0 | 278.9 | 4.82× faster |
| Array method: any | 1,024 elements | 1,242.0 | 257.5 | 4.82× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,887.5 | 4,950.0 | 4.83× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,659.0 | 343.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| stack | 3 elements | 1,359.9 | 281.2 | 4.84× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,108.8 | 642.5 | 4.84× faster |
| argmax | 3 elements | 668.5 | 138.0 | 4.84× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,862.5 | 4,925.0 | 4.85× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,476.9 | 304.6 | 4.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,190.0 | 6,415.0 | 4.86× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,530.8 | 520.2 | 4.86× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,675.0 | 4,862.5 | 4.87× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,687.5 | 4,862.5 | 4.87× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 862,460.0 | 176,980.0 | 4.87× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,935.0 | 5,730.0 | 4.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 823.8 | 168.8 | 4.88× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,633.3 | 11,600.0 | 4.88× faster |
| argmin | 3 elements | 687.7 | 140.7 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,368.7 | 280.1 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 450.0 | 4.89× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 11,600.0 | 4.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,546.2 | 519.5 | 4.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 450.0 | 4.91× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,894.8 | 20,929.7 | 4.92× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 482,500.0 | 98,140.0 | 4.92× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,440.5 | 20,809.8 | 4.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 833.6 | 168.7 | 4.94× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,543.0 | 38,129.7 | 4.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,243.0 | 250.0 | 4.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,575.0 | 6,350.0 | 4.97× faster |
| inner | 3 elements | 529.8 | 106.5 | 4.97× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,949.1 | 994.7 | 4.98× faster |
| broadcast to | 3 elements | 1,504.5 | 302.2 | 4.98× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,439.2 | 288.5 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,262.9 | 252.7 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 100.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,949.1 | 987.7 | 5.01× faster |
| broadcast to | 1,024 elements | 1,503.8 | 300.0 | 5.01× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,925.0 | 384.0 | 5.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,525.8 | 703.1 | 5.01× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,060,300.0 | 211,380.0 | 5.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,433.6 | 683.6 | 5.02× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,019.0 | 40,012.5 | 5.02× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 3,533.3 | 5.03× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 4,957.9 | 986.0 | 5.03× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,832.2 | 37,701.3 | 5.04× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,431.5 | 284.0 | 5.04× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,698.8 | 40,213.5 | 5.04× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,280.0 | 40,105.0 | 5.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,220.0 | 5,000.0 | 5.04× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,570.0 | 5,655.0 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,230.0 | 4,990.0 | 5.06× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,290.5 | 1,243.0 | 5.06× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 232,461.0 | 45,924.5 | 5.06× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,763.7 | 40,024.8 | 5.07× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,957.0 | 386.0 | 5.07× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,875.4 | 961.4 | 5.07× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,326.5 | 1,247.0 | 5.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,332.2 | 262.5 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,895.0 | 570.0 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| array | 1,024 elements | 20,989.5 | 4,128.1 | 5.08× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 165,113.0 | 32,427.5 | 5.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 863.3 | 169.5 | 5.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 863.7 | 169.5 | 5.09× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,973.0 | 387.0 | 5.10× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 233,110.8 | 45,669.0 | 5.10× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,955.0 | 383.0 | 5.10× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,516.8 | 688.3 | 5.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 401.2 | 78.3 | 5.13× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,567.8 | 695.3 | 5.13× faster |
| zeros like | 1,024 elements | 870.2 | 169.6 | 5.13× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,513.3 | 45,689.2 | 5.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 234,214.7 | 45,595.8 | 5.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,862.9 | 557.0 | 5.14× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 175.0 | 5.14× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,565.2 | 39,577.0 | 5.14× faster |
| amax | 1,024 elements | 965.7 | 187.7 | 5.14× faster |
| fromiter | 1,024 elements | 13,591.5 | 2,636.5 | 5.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,636.3 | 39,255.8 | 5.16× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,589.5 | 39,238.7 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 201,940.5 | 38,980.3 | 5.18× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 17,503.7 | 3,374.5 | 5.19× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,823.5 | 38,651.8 | 5.20× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 202,982.7 | 39,042.5 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,599.9 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,805.0 | 4,960.0 | 5.20× faster |
| nonzero | 1,024 elements | 2,955.0 | 567.7 | 5.20× faster |
| amin | 1,024 elements | 973.3 | 186.9 | 5.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,177.8 | 36,293.0 | 5.21× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,733.3 | 3,400.0 | 5.22× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,810.5 | 921.1 | 5.22× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 293,400.0 | 56,133.3 | 5.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,595.0 | 1,070.0 | 5.23× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,603.7 | 36,066.3 | 5.23× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,887.8 | 36,297.2 | 5.23× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,507.0 | 1,243.5 | 5.23× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,974.5 | 36,091.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,870.0 | 4,940.0 | 5.24× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,908.8 | 936.8 | 5.24× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 202,221.7 | 38,539.8 | 5.25× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,066.7 | 12,966.6 | 5.25× faster |
| zeros like: dtype=bool | 8 elements | 735.0 | 140.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,884.2 | 929.8 | 5.25× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 289,766.7 | 55,100.0 | 5.26× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,300.0 | 1,766.7 | 5.26× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,300.0 | 1,766.7 | 5.26× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,833.3 | 3,766.7 | 5.27× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,833.3 | 3,766.7 | 5.27× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 287,940.0 | 54,680.0 | 5.27× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,948.5 | 1,318.0 | 5.27× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 456,400.0 | 86,540.0 | 5.27× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,923.0 | 364.5 | 5.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,369.1 | 1,017.2 | 5.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,560.0 | 5,030.0 | 5.28× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,430,860.0 | 839,080.0 | 5.28× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,347.3 | 1,012.5 | 5.28× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,930.0 | 365.0 | 5.29× faster |
| zeros like: dtype=int | 512 elements | 900.0 | 170.0 | 5.29× faster |
| Output reuse: stack | 8 × 3, float64 | 1,553.2 | 293.2 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 458,440.0 | 86,492.7 | 5.30× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,938.6 | 931.6 | 5.30× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,849.1 | 914.0 | 5.31× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,206.0 | 1,165.2 | 5.33× faster |
| flatnonzero | 1,024 elements | 3,322.3 | 623.5 | 5.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,564.7 | 293.5 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,838.6 | 907.0 | 5.33× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 6,866.7 | 5.33× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 6,866.6 | 5.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 246,744.0 | 46,249.5 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 839.1 | 157.0 | 5.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,815.0 | 5,010.0 | 5.35× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 310.0 | 5.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,560.5 | 664.1 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,705.9 | 2,555.5 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,721.9 | 2,556.3 | 5.37× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,689.0 | 1,241.0 | 5.39× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,089.3 | 573.0 | 5.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,083.3 | 571.5 | 5.40× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 286,160.0 | 53,040.0 | 5.40× faster |
| take | 1,024 elements | 2,480.7 | 459.3 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,915.0 | 4,980.0 | 5.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,012.5 | 557.0 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,830.1 | 2,555.5 | 5.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,823.8 | 2,554.3 | 5.41× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,856.5 | 342.7 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,132,180.0 | 208,260.0 | 5.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,077.5 | 565.5 | 5.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,084.7 | 566.2 | 5.45× faster |
| dot | 3 elements | 389.5 | 71.5 | 5.45× faster |
| argwhere | 1,024 elements | 4,026.5 | 738.8 | 5.45× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 287,333.3 | 52,666.6 | 5.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,745.3 | 2,514.8 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,165.0 | 4,970.0 | 5.47× faster |
| split | 1,024 elements | 4,239.7 | 775.2 | 5.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 864.8 | 157.8 | 5.48× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,140.0 | 1,850.0 | 5.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,731.0 | 1,228.0 | 5.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,243.5 | 1,139.0 | 5.48× faster |
| interp | 1,024 elements | 4,792.5 | 874.2 | 5.48× faster |
| Output reuse: amax | 8 × 3, float64 | 1,224.8 | 223.2 | 5.49× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,605.3 | 40,148.7 | 5.49× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 308,466.6 | 56,133.3 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector dot product | pre-existing rows | 392.7 | 71.4 | 5.50× faster |
| 2D vector dot product | pre-existing rows | 387.2 | 70.3 | 5.50× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,865.3 | 1,792.3 | 5.50× faster |
| round | 3 elements | 602.6 | 109.4 | 5.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 430.0 | 5.51× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 279,233.4 | 50,633.3 | 5.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,113.7 | 564.1 | 5.52× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,702.7 | 39,914.5 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,934.4 | 2,515.6 | 5.54× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,557.2 | 39,787.2 | 5.54× faster |
| expand dims | 3 elements | 1,047.0 | 188.8 | 5.55× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,148,060.0 | 206,440.0 | 5.56× faster |
| Output reuse: var | 512 × 3, float64 | 13,277.3 | 2,386.0 | 5.56× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 220,898.3 | 39,673.0 | 5.57× faster |
| expand dims | 1,024 elements | 1,038.5 | 186.5 | 5.57× faster |
| array split | 1,024 elements | 3,843.7 | 689.8 | 5.57× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,345.0 | 600.0 | 5.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 330.0 | 5.58× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,786.0 | 857.9 | 5.58× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,484.5 | 33,700.0 | 5.59× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,343,340.0 | 955,000.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,321.5 | 2,557.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 249.9 | 5.60× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,485.0 | 33,644.3 | 5.60× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 491,280.0 | 87,680.0 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,310.2 | 2,553.9 | 5.60× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,268.0 | 1,117.7 | 5.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,338.3 | 2,556.3 | 5.61× faster |
| Output reuse: amin | 8 × 3, float64 | 1,220.0 | 217.5 | 5.61× faster |
| fabs | 1,024 elements | 1,554.5 | 277.0 | 5.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,368.0 | 2,559.0 | 5.61× faster |
| split | 3 elements | 3,672.7 | 653.8 | 5.62× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,791.2 | 852.6 | 5.62× faster |
| array split | 3 elements | 3,259.5 | 580.0 | 5.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,179.7 | 565.2 | 5.63× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,108.4 | 1,974.1 | 5.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,797.5 | 497.0 | 5.63× faster |
| Output reuse: std | 512 × 3, float64 | 13,869.0 | 2,453.3 | 5.65× faster |
| unique: return index | 512 elements | 13,255.0 | 2,340.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,699.9 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: stack | 512 × 3, float64 | 4,400.5 | 775.7 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,240.6 | 2,510.2 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,007.0 | 177.3 | 5.68× faster |
| meshgrid | two 3-element vectors | 6,350.5 | 1,116.5 | 5.69× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,458.7 | 783.8 | 5.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,299.0 | 579.8 | 5.69× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,610.0 | 87,009.0 | 5.70× faster |
| Array method: mean | 3 elements | 1,366.0 | 239.7 | 5.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 575.0 | 5.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,333.6 | 584.4 | 5.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,275.5 | 1,097.8 | 5.72× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,409.5 | 421.3 | 5.72× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,176.8 | 1,077.8 | 5.73× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 441.4 | 76.6 | 5.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,730.0 | 300.0 | 5.77× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,975.3 | 1,207.0 | 5.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,499.3 | 604.0 | 5.79× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 443.7 | 76.6 | 5.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 444.5 | 76.6 | 5.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,604.3 | 2,513.7 | 5.81× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 4,991.7 | 858.3 | 5.82× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 445.3 | 76.6 | 5.82× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,200.0 | 1,237.5 | 5.82× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 774.0 | 133.0 | 5.82× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,270.0 | 390.0 | 5.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,936.7 | 1,019.5 | 5.82× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,000.0 | 858.3 | 5.83× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,271,140.0 | 560,160.0 | 5.84× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 31,054.5 | 5,314.5 | 5.84× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,777,440.0 | 646,100.0 | 5.85× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 140.0 | 5.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 300.0 | 5.87× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 999,600.0 | 170,380.0 | 5.87× faster |
| ones like | 3 elements | 771.0 | 131.3 | 5.87× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 440.6 | 75.0 | 5.87× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 440.6 | 75.0 | 5.87× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,400.0 | 2,280.0 | 5.88× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,200.0 | 1,225.0 | 5.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 360.0 | 5.89× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 31,237.0 | 5,303.5 | 5.89× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 553,528.3 | 93,943.5 | 5.89× faster |
| ones | 3 elements | 522.9 | 88.7 | 5.90× faster |
| mean: empty rows | 576 elements | 3,983.0 | 674.3 | 5.91× faster |
| Arguments: var correction | 512 × 3, float64 | 13,440.0 | 2,270.0 | 5.92× faster |
| argmin | 1,024 elements | 1,199.2 | 202.3 | 5.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,516.8 | 593.0 | 5.93× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,707.3 | 287.5 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 900.0 | 5.94× faster |
| nansum | 1,024 elements, finite/NaN | 4,486.7 | 754.7 | 5.94× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,335.0 | 2,747.0 | 5.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,400.0 | 2,250.0 | 5.96× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,314.5 | 2,739.0 | 5.96× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,140.0 | 1,700.0 | 5.96× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 100,070.5 | 16,773.8 | 5.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,227.0 | 205.5 | 5.97× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 547,500.0 | 91,460.0 | 5.99× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,702.5 | 284.3 | 5.99× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,985.0 | 2,330.0 | 6.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,861.8 | 1,642.0 | 6.01× faster |
| Arguments: std correction | 512 × 3, float64 | 13,960.0 | 2,320.0 | 6.02× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,931,860.0 | 487,140.0 | 6.02× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,910.0 | 2,310.0 | 6.02× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 443.3 | 73.5 | 6.03× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,772,500.0 | 956,980.0 | 6.03× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,241.0 | 29,685.5 | 6.04× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,537.5 | 2,407.5 | 6.04× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,053.0 | 174.0 | 6.05× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,090.7 | 29,733.2 | 6.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 175.0 | 6.06× faster |
| searchsorted | 1,024 elements | 9,810.2 | 1,619.2 | 6.06× faster |
| random.randint | 1,024 elements | 7,953.0 | 1,311.0 | 6.07× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,740.7 | 29,599.5 | 6.07× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,705.0 | 610.0 | 6.07× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,185.3 | 29,661.5 | 6.07× faster |
| diagflat | 32 elements | 2,577.2 | 424.3 | 6.07× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 445.0 | 73.3 | 6.08× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,282.0 | 3,007.2 | 6.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.0 | 370.0 | 6.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 360.0 | 6.08× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,068,360.0 | 504,180.0 | 6.09× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 501,652.0 | 82,080.8 | 6.11× faster |
| deg2rad | 1,024 elements | 1,211.0 | 197.6 | 6.13× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 43,949.0 | 7,167.2 | 6.13× faster |
| Arguments: interp period | 8 elements | 5,664.0 | 923.5 | 6.13× faster |
| radians | 1,024 elements | 1,213.4 | 197.7 | 6.14× faster |
| random.uniform | 3 elements | 1,114.2 | 181.5 | 6.14× faster |
| isneginf | 1,024 elements | 1,313.7 | 213.5 | 6.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 340.0 | 6.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 410.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 250.0 | 6.20× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,120.8 | 985.5 | 6.21× faster |
| bincount | 1,024 elements | 1,551.5 | 249.0 | 6.23× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,462,440.0 | 555,080.0 | 6.24× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,897.5 | 1,105.5 | 6.24× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,330,880.0 | 533,760.0 | 6.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,184.4 | 510.2 | 6.24× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,900,660.0 | 464,100.0 | 6.25× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,882,340.0 | 459,280.0 | 6.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.6 | 549.2 | 6.30× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,846.8 | 927.8 | 6.30× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,270.7 | 29,982.7 | 6.31× faster |
| mean | 1,024 elements | 1,829.5 | 289.5 | 6.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,845.0 | 29,817.7 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,361.3 | 29,738.8 | 6.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,085.5 | 171.0 | 6.35× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,740.5 | 29,890.0 | 6.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,651.5 | 29,688.3 | 6.35× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,690.0 | 580.0 | 6.36× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 784,860.0 | 123,220.0 | 6.37× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,575.0 | 29,599.2 | 6.37× faster |
| cumsum | 3 elements | 906.0 | 142.0 | 6.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,431.2 | 224.2 | 6.38× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,765.5 | 29,717.3 | 6.39× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,061,200.0 | 166,060.0 | 6.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,013.5 | 29,546.7 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 1,087,600.0 | 169,160.0 | 6.43× faster |
| linspace: dtype=bool | 512 samples | 3,730.0 | 580.0 | 6.43× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,753.5 | 1,046.5 | 6.45× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,082,020.0 | 167,480.0 | 6.46× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 350,733.3 | 54,166.7 | 6.48× faster |
| linspace: dtype=int64 | 512 samples | 4,085.0 | 630.0 | 6.48× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,903.0 | 909.5 | 6.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,770.0 | 580.0 | 6.50× faster |
| Arguments: take clip | 512 × 3, float64 | 3,715.0 | 570.0 | 6.52× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,580.0 | 2,390.0 | 6.52× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,832.8 | 27,538.5 | 6.53× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,954.5 | 1,063.6 | 6.54× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 4,845.0 | 740.0 | 6.55× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,197.0 | 5,516.5 | 6.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 700.0 | 6.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 700.0 | 6.57× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 370.3 | 56.3 | 6.58× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 371.1 | 56.3 | 6.60× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,228.5 | 5,474.0 | 6.62× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 9,227.7 | 1,393.2 | 6.62× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,919.5 | 2,853.5 | 6.63× faster |
| Output reuse: round | 8 × 3, float64 | 580.5 | 87.5 | 6.63× faster |
| Output reuse: radians | 512 × 3, float64 | 1,607.0 | 241.7 | 6.65× faster |
| isneginf | 3 elements | 892.0 | 134.0 | 6.66× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,438,860.0 | 366,240.0 | 6.66× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 282,300.0 | 42,366.7 | 6.66× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,592.3 | 26,945.5 | 6.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 330.0 | 6.67× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,896.0 | 2,833.0 | 6.67× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 163,342.5 | 24,465.8 | 6.68× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,091,840.0 | 163,060.0 | 6.70× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 378.1 | 56.3 | 6.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,210.0 | 1,220.0 | 6.73× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,066,700.0 | 158,180.0 | 6.74× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,199.2 | 473.4 | 6.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,453.0 | 1,987.8 | 6.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,581.2 | 527.3 | 6.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,434.5 | 799.0 | 6.80× faster |
| any | 3 elements | 1,160.0 | 170.5 | 6.80× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,370.0 | 1,230.0 | 6.80× faster |
| outer | 3 elements | 1,208.7 | 177.5 | 6.81× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,000,620.0 | 732,900.0 | 6.82× faster |
| squared length | 3 elements | 423.7 | 62.1 | 6.82× faster |
| 3D vector squared length | pre-existing rows | 422.7 | 61.9 | 6.82× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,836.4 | 1,000.0 | 6.84× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,450.5 | 793.5 | 6.87× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 437,543.0 | 63,644.0 | 6.87× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,694.0 | 1,118.0 | 6.88× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,782.8 | 258.8 | 6.89× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,200.7 | 174.3 | 6.89× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,294.0 | 187.7 | 6.89× faster |
| interp.periodic | 3 elements | 5,579.0 | 808.5 | 6.90× faster |
| hstack | 3 elements | 971.0 | 140.4 | 6.91× faster |
| clip | 3 elements | 1,175.0 | 169.6 | 6.93× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,987,560.0 | 719,660.0 | 6.93× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,464.5 | 932.0 | 6.94× faster |
| 2D vector squared length | pre-existing rows | 421.2 | 60.6 | 6.95× faster |
| prod | 3 elements | 892.7 | 128.3 | 6.96× faster |
| tile | 1,024 elements | 2,204.3 | 316.0 | 6.98× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,425.0 | 776.0 | 6.99× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,445.2 | 778.2 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,199.9 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,199.9 | 600.0 | 7.00× faster |
| unique: return index | 8 elements | 2,730.0 | 390.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 300.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 200,897.8 | 28,488.7 | 7.05× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,401.0 | 28,547.8 | 7.05× faster |
| Output reuse: logical and | 8 × 3, float64 | 862.7 | 122.3 | 7.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 385.0 | 7.06× faster |
| Output reuse: sum | 8 × 3, float64 | 1,164.0 | 164.8 | 7.07× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,588.0 | 28,512.2 | 7.07× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,683.5 | 945.0 | 7.07× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 1,700.0 | 7.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 450.0 | 7.11× faster |
| zeros like | 3 elements | 679.8 | 95.4 | 7.13× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,576,020.0 | 360,400.0 | 7.15× faster |
| var | 1,024 elements | 5,614.0 | 784.5 | 7.16× faster |
| Output reuse: prod | 8 × 3, float64 | 1,113.5 | 155.5 | 7.16× faster |
| diagflat | 3 elements | 2,265.5 | 316.3 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 556.5 | 77.3 | 7.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,063.0 | 147.2 | 7.22× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 242,733.4 | 33,566.7 | 7.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,577.0 | 355.5 | 7.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| ptp | 3 elements | 1,401.5 | 193.3 | 7.25× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,704.0 | 234.5 | 7.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,562.1 | 489.1 | 7.28× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| cumprod | 3 elements | 820.5 | 112.5 | 7.29× faster |
| Arguments: index memoryview | 8 × 3, float64 | 911.5 | 125.0 | 7.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,083.0 | 148.5 | 7.29× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,125.0 | 1,250.0 | 7.30× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 885.5 | 120.7 | 7.33× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 471,175.2 | 64,196.5 | 7.34× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,842.3 | 6,625.8 | 7.37× faster |
| std | 1,024 elements | 6,004.5 | 810.2 | 7.41× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 632,120.3 | 85,205.5 | 7.42× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,311.0 | 176.5 | 7.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,600.0 | 350.0 | 7.43× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,370.4 | 1,798.1 | 7.44× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,763.5 | 3,980.0 | 7.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,012.5 | 1,200.0 | 7.51× faster |
| indices | 2 × 2 | 1,530.3 | 203.3 | 7.53× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,093.0 | 145.0 | 7.54× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,308.3 | 173.0 | 7.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,299.9 | 700.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,570,220.0 | 999,740.0 | 7.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,198.3 | 158.0 | 7.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,135.0 | 2,775.0 | 7.62× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,510.0 | 850.5 | 7.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 438,590.7 | 56,985.0 | 7.70× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,654.0 | 862.5 | 7.71× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,161.3 | 23,217.5 | 7.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 8,244,960.0 | 1,063,280.0 | 7.75× faster |
| linspace: dtype=int64 | 8 samples | 3,180.0 | 410.0 | 7.76× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 330.0 | 7.76× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 309,974.7 | 39,932.0 | 7.76× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 276,777.5 | 35,631.2 | 7.77× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,763.2 | 23,015.5 | 7.81× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 709,550.5 | 90,762.8 | 7.82× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 223,257.8 | 28,478.3 | 7.84× faster |
| Output reuse: logical xor | 8 × 3, float64 | 847.5 | 108.0 | 7.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 254,680.0 | 32,360.0 | 7.87× faster |
| isposinf | 1,024 elements | 1,659.0 | 210.8 | 7.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.87× faster |
| Output reuse: logical or | 8 × 3, float64 | 866.5 | 109.5 | 7.91× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,288.0 | 289.0 | 7.92× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 370.0 | 7.95× faster |
| Array method: all | 3 elements | 643.0 | 80.6 | 7.98× faster |
| Output reuse: any | 8 × 3, float64 | 1,143.3 | 143.3 | 7.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 504,400.0 | 62,820.0 | 8.03× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,500.0 | 8.03× faster |
| Arguments: unique options | 512 elements | 20,820.0 | 2,570.0 | 8.10× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 262,800.0 | 32,420.0 | 8.11× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 262,380.0 | 32,340.0 | 8.11× faster |
| isposinf | 3 elements | 1,076.5 | 132.5 | 8.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 266,260.0 | 32,600.0 | 8.17× faster |
| Output reuse: all | 8 × 3, float64 | 1,151.0 | 140.7 | 8.18× faster |
| linspace: retstep=True | 512 samples | 3,035.0 | 370.0 | 8.20× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 437,259.3 | 53,287.3 | 8.21× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 836,980.0 | 101,995.0 | 8.21× faster |
| amax | 3 elements | 843.0 | 102.7 | 8.21× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,754.0 | 335.2 | 8.21× faster |
| amin | 3 elements | 842.1 | 102.4 | 8.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,333.4 | 4,633.3 | 8.27× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,232.3 | 268.0 | 8.33× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 340.0 | 8.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 160.0 | 8.37× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 461,300.0 | 54,860.0 | 8.41× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,005.0 | 119.5 | 8.41× faster |
| Output reuse: take | 8 × 3, float64 | 992.7 | 118.0 | 8.41× faster |
| sum | 128 values, packed bool | 1,251.7 | 148.7 | 8.42× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 359,789.8 | 42,710.5 | 8.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,786.5 | 21,191.7 | 8.44× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,156.5 | 8,649.5 | 8.46× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 350.0 | 8.49× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 363,916.5 | 42,853.5 | 8.49× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,497.3 | 20,976.2 | 8.51× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,877.0 | 20,982.5 | 8.53× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,892.5 | 4,441.5 | 8.53× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 263,200.0 | 30,833.3 | 8.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,105.8 | 20,987.3 | 8.58× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,650.8 | 20,853.3 | 8.61× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,338.5 | 9,074.0 | 8.63× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 550.0 | 8.64× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 140.0 | 8.64× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,361.0 | 4,662.5 | 8.66× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,892.8 | 20,658.7 | 8.66× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,633.5 | 188.5 | 8.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,190.0 | 1,520.0 | 8.68× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 180,436.0 | 20,668.3 | 8.73× faster |
| squared distance | 3 elements | 659.0 | 75.3 | 8.75× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,846.3 | 210.5 | 8.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,660.5 | 188.3 | 8.82× faster |
| roll | 1,024 elements | 3,857.5 | 436.5 | 8.84× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,658.6 | 187.5 | 8.85× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,500.0 | 4,566.7 | 8.87× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,069.0 | 120.3 | 8.89× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,846.3 | 207.5 | 8.90× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 51,839.5 | 5,798.0 | 8.94× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,594.2 | 178.0 | 8.96× faster |
| squared length | 16,384 values, stepped bool | 5,076.0 | 564.7 | 8.99× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 512,042.5 | 56,745.2 | 9.02× faster |
| linspace | 1,024 elements | 3,159.0 | 350.0 | 9.03× faster |
| 3D vector squared distance | pre-existing rows | 678.9 | 75.1 | 9.04× faster |
| sum | 3 elements | 869.6 | 96.1 | 9.05× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,444,660.0 | 158,920.0 | 9.09× faster |
| distance | 3 elements | 1,065.6 | 117.0 | 9.11× faster |
| Output reuse: take | 512 × 3, float64 | 3,405.2 | 373.5 | 9.12× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,679.2 | 1,170.8 | 9.12× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 360.0 | 9.14× faster |
| linspace: retstep=True | 8 samples | 2,560.0 | 280.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 240.0 | 9.17× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 240.0 | 9.17× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 260.0 | 9.19× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 684,906.7 | 74,462.8 | 9.20× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,282.5 | 139.3 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 200.0 | 9.25× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 30,645.0 | 3,306.5 | 9.27× faster |
| 3D vector distance | pre-existing rows | 1,076.4 | 116.0 | 9.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,549.9 | 700.0 | 9.36× faster |
| 2D vector distance | pre-existing rows | 1,065.8 | 113.8 | 9.36× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 297,966.7 | 31,800.0 | 9.37× faster |
| 2D vector squared distance | pre-existing rows | 674.4 | 71.9 | 9.38× faster |
| any | 1,024 elements | 1,639.2 | 173.5 | 9.45× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 502,979.7 | 53,172.5 | 9.46× faster |
| Output reuse: clip | 8 × 3, float64 | 1,219.0 | 128.0 | 9.52× faster |
| Output reuse: any | 512 × 3, float64 | 4,266.7 | 448.0 | 9.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,061.2 | 216.0 | 9.54× faster |
| random.randint | 3 elements | 2,337.3 | 244.2 | 9.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 500.0 | 9.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 500.0 | 9.60× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,725.8 | 179.5 | 9.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,790.0 | 1,300.0 | 9.84× faster |
| 3D vector length (norm) | pre-existing rows | 767.9 | 78.0 | 9.85× faster |
| linalg.norm | 3 elements | 771.1 | 78.3 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.1 | 700.0 | 9.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 809.7 | 81.5 | 9.94× faster |
| all | 3 elements | 1,047.8 | 104.9 | 9.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,999.9 | 700.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,999.9 | 700.0 | 10.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 330.0 | 10.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,669.5 | 166.5 | 10.03× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,663.7 | 165.6 | 10.04× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,660.8 | 165.0 | 10.07× faster |
| 2D vector length (norm) | pre-existing rows | 775.3 | 76.3 | 10.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,220.0 | 10.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,732.2 | 169.5 | 10.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,515.0 | 1,220.0 | 10.26× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 8,838.0 | 861.5 | 10.26× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 330,021.5 | 32,156.0 | 10.26× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 252,900.0 | 24,633.3 | 10.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 332,010.8 | 32,334.2 | 10.27× faster |
| Output reuse: all | 512 × 3, float64 | 4,586.2 | 440.8 | 10.41× faster |
| determinant | 3 × 3 | 1,413.6 | 135.8 | 10.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,692.8 | 162.5 | 10.42× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 577,100.0 | 54,840.0 | 10.52× faster |
| linalg.det | 3 × 3 | 1,438.2 | 135.9 | 10.58× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,043.0 | 192.8 | 10.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 260.0 | 10.69× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,331.3 | 124.0 | 10.74× faster |
| mean | 3 elements | 1,601.0 | 148.2 | 10.80× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,500.5 | 138.2 | 10.85× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,040.0 | 1,200.0 | 10.87× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,282,900.0 | 117,800.0 | 10.89× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,891.5 | 448.7 | 10.90× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 140.0 | 10.93× faster |
| outer | 1,024 elements | 24,997.3 | 2,280.5 | 10.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 431,270.0 | 39,197.0 | 11.00× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,121.0 | 1,099.8 | 11.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 300.0 | 11.17× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 129,740.0 | 11,600.0 | 11.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,199.9 | 550.0 | 11.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,915.0 | 700.0 | 11.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| tile | 3 elements | 1,665.5 | 146.7 | 11.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,284.8 | 200.8 | 11.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,298.4 | 200.8 | 11.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 300.0 | 11.50× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,010.8 | 949.3 | 11.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,234,940.0 | 275,480.0 | 11.74× faster |
| argwhere | 3 elements | 1,339.6 | 113.4 | 11.81× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,957,100.0 | 164,340.0 | 11.91× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 15,373.5 | 1,290.0 | 11.92× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,997.5 | 167.0 | 11.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,991.8 | 166.0 | 12.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 1,110.0 | 12.09× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,209,240.0 | 347,200.0 | 12.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,136.7 | 173.4 | 12.32× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,835.3 | 230.0 | 12.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,785.7 | 144.0 | 12.40× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 406,482.5 | 32,743.0 | 12.41× faster |
| normalize | 3 elements | 1,193.2 | 95.7 | 12.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 403,796.0 | 32,296.2 | 12.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,690.0 | 2,110.0 | 12.65× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,650.0 | 2,100.0 | 12.69× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,905.0 | 150.0 | 12.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,932.4 | 151.6 | 12.75× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,241.4 | 175.4 | 12.78× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,024.2 | 80.0 | 12.80× faster |
| 3D vector normalization | pre-existing rows | 1,230.3 | 96.0 | 12.82× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,730.0 | 910.0 | 12.89× faster |
| Output reuse: mean | 8 × 3, float64 | 2,154.0 | 165.8 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 106,076.3 | 8,093.7 | 13.11× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,025.0 | 2,060.0 | 13.12× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 9,017.5 | 686.7 | 13.13× faster |
| 2D vector normalization | pre-existing rows | 1,226.9 | 93.4 | 13.14× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 206,982.2 | 15,702.2 | 13.18× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,449,080.0 | 261,360.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,599.9 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| unique: return counts | 8 elements | 4,755.0 | 360.0 | 13.21× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,869,400.0 | 519,780.0 | 13.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,105.0 | 2,050.0 | 13.22× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,790.2 | 211.0 | 13.22× faster |
| nanmin | 3 elements, finite/NaN | 1,640.3 | 123.3 | 13.31× faster |
| roll | 3 elements | 3,554.2 | 265.0 | 13.41× faster |
| nanmax | 3 elements, finite/NaN | 1,631.5 | 121.0 | 13.48× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 9,391.8 | 693.5 | 13.54× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,171,220.0 | 233,720.0 | 13.57× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,450.0 | 400.0 | 13.62× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,499.9 | 400.0 | 13.75× faster |
| linspace | 3 elements | 2,412.2 | 174.5 | 13.83× faster |
| Output reuse: var | 8 × 3, float64 | 5,141.7 | 371.8 | 13.83× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,218,920.0 | 160,220.0 | 13.85× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 21,346.2 | 1,539.0 | 13.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,250,880.0 | 159,620.0 | 14.10× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 299,050.3 | 20,957.7 | 14.27× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,455.0 | 590.0 | 14.33× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,580,320.0 | 318,680.0 | 14.37× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,764,800.0 | 329,040.0 | 14.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,984,700.0 | 550,980.0 | 14.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,418.4 | 164.8 | 14.67× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,076.0 | 3,737.2 | 14.74× faster |
| Array protocol: contains | 3 int64 elements | 878.9 | 59.5 | 14.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 399.9 | 15.00× faster |
| random.seed | seed value | 1,441.2 | 96.0 | 15.01× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,976,480.0 | 329,600.0 | 15.10× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,862,840.0 | 320,380.0 | 15.18× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,630.0 | 1,950.0 | 15.19× faster |
| Output reuse: std | 8 × 3, float64 | 5,425.7 | 355.5 | 15.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,162.5 | 466.5 | 15.35× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 400.0 | 15.50× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,584,560.0 | 166,100.0 | 15.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,860.0 | 1,595.0 | 15.59× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,621.5 | 168.0 | 15.60× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 1,910.0 | 15.87× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,015.0 | 1,570.0 | 15.93× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,255.0 | 455.0 | 15.95× faster |
| coplanar: integer points | 576 elements | 18,388.3 | 1,144.3 | 16.07× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 26,483.2 | 1,641.5 | 16.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 350.0 | 16.43× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,575.0 | 1,540.0 | 16.61× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,700.0 | 1,540.0 | 16.69× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,295.0 | 1,970.0 | 16.90× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,561.7 | 150.0 | 17.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,999.9 | 350.0 | 17.14× faster |
| Arguments: unique equal nan | 8 elements | 4,636.3 | 268.0 | 17.30× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,585.0 | 1,920.0 | 17.49× faster |
| Arguments: unique options | 8 elements | 8,046.5 | 459.3 | 17.52× faster |
| nansum | 3 elements, finite/NaN | 2,283.7 | 128.5 | 17.77× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 26,840.3 | 1,481.7 | 18.11× faster |
| Arguments: var correction | 8 × 3, float64 | 5,236.2 | 285.2 | 18.36× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,898.8 | 208.0 | 18.74× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,342.7 | 282.5 | 18.91× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,935.8 | 197.0 | 19.98× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,447.3 | 118.5 | 20.65× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 35,516.0 | 1,698.5 | 20.91× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 1,009,000.0 | 48,100.0 | 20.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,219.0 | 246.8 | 21.15× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,890.8 | 371.5 | 21.24× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,469.2 | 1,943.2 | 21.34× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,969.0 | 1,962.8 | 21.38× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,405.0 | 860.0 | 21.40× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,904.7 | 364.2 | 21.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,557.3 | 256.0 | 21.71× faster |
| sum | 16,384 values, packed bool | 5,956.8 | 274.0 | 21.74× faster |
| Arguments: std correction | 8 × 3, float64 | 5,559.8 | 254.2 | 21.87× faster |
| unique: return counts | 512 elements | 7,235.0 | 330.0 | 21.92× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,379.2 | 1,903.0 | 22.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,500.0 | 245.2 | 22.43× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,118.5 | 804.0 | 22.54× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 43,313.5 | 1,915.3 | 22.62× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 38,542.0 | 1,689.5 | 22.81× faster |
| unique | 3 elements | 3,900.0 | 168.0 | 23.22× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,763.5 | 1,802.8 | 23.72× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,055.5 | 445.0 | 24.84× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,144.0 | 918.3 | 26.29× faster |
| unique | 1,024 elements | 12,359.0 | 415.4 | 29.75× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,148.0 | 306.3 | 29.87× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,184.7 | 298.5 | 30.77× faster |
| isclose | 3 elements | 7,887.8 | 251.8 | 31.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,901.5 | 530.0 | 31.89× faster |
| std | 3 elements | 5,080.3 | 158.7 | 32.00× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,828.2 | 265.5 | 33.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,165.0 | 5,340.0 | 35.05× faster |
| unique: axis=0, return index | 8 × 2 | 14,075.0 | 400.0 | 35.19× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,495.0 | 540.0 | 36.10× faster |
| unique: axis=0, return counts | 512 × 2 | 135,660.0 | 3,685.0 | 36.81× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,145.0 | 3,970.0 | 38.83× faster |
| var | 3 elements | 5,373.0 | 135.2 | 39.73× faster |
| unique: axis=0, return index | 512 × 2 | 145,525.0 | 3,630.0 | 40.09× faster |
| unique: axis=0, return counts | 8 × 2 | 15,885.0 | 390.0 | 40.73× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 65,728.5 | 1,519.5 | 43.26× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,052.0 | 218.8 | 45.95× faster |
| allclose | 3 elements | 9,294.3 | 189.0 | 49.18× faster |
| 3D vector cross product | pre-existing rows | 9,756.5 | 99.4 | 98.19× faster |
| cross | 3 elements | 9,862.5 | 99.1 | 99.53× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,382.3 | 192.7 | 110.93× faster |
| Array protocol: repr | 3 int64 elements | 11,193.5 | 91.1 | 122.86× faster |
| coplanar | 4 points | 12,319.5 | 66.5 | 185.26× faster |
| coplanar | 1,024 points | 734,973.8 | 989.5 | 742.77× faster |
| get vector math | Python setting | — | 54.7 | — |
| set vector math | Python setting | — | 52.9 | — |
| vector math | Python setting | — | 859.1 | — |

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
